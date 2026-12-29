# SPDX-License-Identifier: Apache-2.0
"""Generate deterministic frame vectors and check each RTL top under stalls."""
from pathlib import Path
import os
import random
import struct
import subprocess
import shutil
import tempfile
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes

ROOT = Path(__file__).resolve().parents[1]
RNG = random.Random(503)
KEY = bytes(range(16))


def frame(payload, proto=17, src=0x0a000001, pad=0):
    transport = 20 if proto == 6 else 8
    length = 20 + transport + payload
    meta = bytearray(RNG.randbytes(28))
    meta[3:5] = (0xc000 | (14 + length + pad)).to_bytes(2, 'little')
    ip = struct.pack('!BBHHHBBHII', 0x45, 0, length, 0, 0, 64, proto, 0, src, 0x0a000002)
    return bytes(meta) + RNG.randbytes(12) + b'\x08\x00' + ip + RNG.randbytes(length-20+pad)


def encapsulate(p):
    if (int.from_bytes(p[3:5], 'little') & 0x3fff) > 16333:
        return p
    if len(p)<62 or p[40:43]!=b'\x08\x00\x45' or p[51] not in (6,17):
        return p
    meta = bytearray(p[:28])
    meta[3:5] = (int.from_bytes(meta[3:5], 'little')+50).to_bytes(2,'little')
    eth = bytes.fromhex('112233445566aabbccddeeff0800')
    src = bytes.fromhex('c0000201') if p[54:58]==bytes.fromhex('0a000001') else p[54:58]
    udp = struct.pack('!HHHH',12345,4789,len(p)-12,0)
    vx = bytes.fromhex('0800000012345600')
    ip = bytearray(struct.pack('!BBHHHBBH',0x45,0,len(p)+8,0,0,64,17,0)
                   + src + bytes.fromhex('c0000202'))
    total = sum(struct.unpack('!10H',ip))
    while total >> 16:
        total = (total & 65535) + (total >> 16)
    ip[10:12] = (65535-total).to_bytes(2,'big')
    return bytes(meta)+eth+ip+udp+vx+p[28:]


def markers(p):
    if len(p)<82 or p[51]!=6:
        return p
    q = bytearray(p)
    for off, order in [(3,'little'),(44,'big')]:
        q[off:off+2] = (int.from_bytes(p[off:off+2],order)+50).to_bytes(2,order)
    tags = bytes.fromhex('600d600d600d600ddeadbeefdeadbeef')
    return bytes(q[:82])+p[28:54]+bytes.fromhex('c0000201c0000202')+tags+p[82:]


def transform(p, base, legacy):
    end = min(len(p),42+int.from_bytes(p[44:46],'big'))
    if end<=70:
        return p
    if legacy:
        enc = Cipher(algorithms.AES(KEY),modes.ECB()).encryptor()
        blocks = b''.join((base+8+i).to_bytes(16,'little') for i in range((end-64+15)//16))
        stream = enc.update(blocks)+enc.finalize()
        body = bytes(a^b for a,b in zip(p[70:end],stream[6:]))
    else:
        enc = Cipher(algorithms.AES(KEY),modes.CTR(base.to_bytes(16,'big'))).encryptor()
        body = enc.update(p[64:end])+enc.finalize()
        body = body[6:]
    return p[:70]+body+p[end:]


def secure_tunnel(packet, base):
    outer = encapsulate(packet)
    if outer == packet:
        return packet
    cipher = Cipher(algorithms.AES(KEY), modes.CTR(base.to_bytes(16, 'big')))
    enc = cipher.encryptor()
    return outer[:78] + enc.update(packet[28:]) + enc.finalize()


def vectors(path, packets):
    count = 0
    with path.open('w') as f:
        for p in packets:
            for offset in range(0,len(p),64):
                chunk = p[offset:offset+64]
                last = int(offset+64>=len(p))
                mask = (1<<len(chunk))-1
                f.write(f"{last}{mask:016x}{chunk.ljust(64,bytes(1))[::-1].hex()}\n")
                count += 1
    return count


def run(top, inputs, outputs, layout=0):
    with tempfile.TemporaryDirectory() as tmp:
        d = Path(tmp)
        ni = vectors(d/'in.hex',inputs)
        no = vectors(d/'out.hex',outputs)
        flags = ['-DLAYOUT='+str(layout), '-DVX' if top=='pkt_fwd' else '-DDUT='+top]
        iv = ['iverilog','-g2005','-Wall','-s','tb','-o','test'] + flags
        rtl = ROOT / ('vxlan_parser' if top=='pkt_fwd' else 'encryption_decryption')
        sources = sorted(rtl.glob('*.v'))
        if top in ('vxlan_ctr_tx', 'loopback'):
            iv.append('-DLOOPBACK' if top == 'loopback' else '-DCOMBINED')
            sources.extend([ROOT/'vxlan_parser/pkt_fwd.v', ROOT/'vxlan_ctr_tx.v'])
        if top in ('vxlan_ctr_rx', 'loopback'):
            if top == 'vxlan_ctr_rx':
                iv.append('-DRX')
            sources.append(ROOT/'vxlan_ctr_rx.v')
        subprocess.run(iv + sources + [ROOT/'sim/tb.v'],cwd=d,check=True)
        cmd = ['vvp','test',f'+in={ni}',f'+out={no}']
        if os.getenv('TRACE'):
            cmd.append('+trace')
        r = subprocess.run(cmd,cwd=d,capture_output=True,text=True,check=True,timeout=90)
        if os.getenv('TRACE'):
            shutil.copyfile(d/'trace.vcd',ROOT/f'{top}_{layout}.vcd')
        print(top,layout,len(inputs),'packets',r.stdout.strip(),flush=True)
        if 'PASS beats=' not in r.stdout or 'FAIL' in r.stdout:
            raise SystemExit(1)


if __name__ == '__main__':
    packets = [frame(n) for n in range(65)] + [frame(n) for n in (121,122,123,512,1472)]
    packets += [frame(35,pad=11), bytes(32), bytes(64)]
    tunnel = packets + [frame(13,6),frame(32,1),frame(19,src=0x0a000401)]
    run('pkt_fwd',tunnel,list(map(encapsulate,tunnel)))
    tcp = [frame(n,6) for n in range(65)] + [frame(1450,6),frame(38),bytes(32)]
    run('pkt_fwd',tcp,list(map(markers,tcp)),1)
    combined = tunnel + tcp + [frame(1458), frame(100,1), frame(20), frame(0)]
    combined += [frame(8900), frame(16291), frame(16292), frame(0,6)]
    wire_frames = [secure_tunnel(p,i*4096) for i,p in enumerate(combined)]
    run('vxlan_ctr_tx', combined, wire_frames)
    # Independently generated ciphertext plus nonmatching tunnel headers.
    misses = []
    for offset in (40, 42, 44, 48, 51, 64, 66, 70, 74, 77):
        packet = bytearray(wire_frames[0])
        packet[offset] ^= 1
        misses.append(bytes(packet))
    run('vxlan_ctr_rx', wire_frames + misses, combined + misses)
    run('loopback', combined, combined)
    for mode in (0,1):
        encrypted = [transform(p,i*4096,mode) for i,p in enumerate(packets)]
        run('ctr_unified_send',packets,encrypted,mode)
        run('ctr_unified_rec',encrypted,packets,mode)
