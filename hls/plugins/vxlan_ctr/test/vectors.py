"""Reference frames. Offsets and packing are independent of the C++ implementation."""
import struct, random
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes

def meta(n):
    return b'abc'+n.to_bytes(2,'little')+bytes(range(23))

def outer(n):
    ip = struct.pack('!BBHHHBBHII',69,0,n+36,0,0,64,17,0,0xc0000201,0xc0000202)
    s = sum(struct.unpack('!10H',ip))
    while s>>16:
        s = (s&65535)+(s>>16)
    ip = ip[:10]+struct.pack('!H',65535-s)+ip[12:]
    return (bytes.fromhex('aabbccddeeff1122334455660800')+ip+
            struct.pack('!HHHH',49152,4789,n+16,0)+bytes.fromhex('0800000012345600'))

rng=random.Random(1234)
seq=0
with open('test/frames.txt','w') as f:
    for n in [54,63,64,65,114,128,1514,9000,16333]+list(range(55,119)):
        p=bytearray(rng.randbytes(n))
        p[12:15]=bytes.fromhex('080045')
        p[23]=6
        p[16:18]=(n-14).to_bytes(2,'big')
        ctr=bytes.fromhex('0102030405060708')+seq.to_bytes(6,'big')+bytes(2)
        enc=Cipher(algorithms.AES(bytes(range(16))),modes.CTR(ctr)).encryptor()
        wire=meta(n+50)+outer(n)+enc.update(bytes(p))+enc.finalize()
        print('both',(meta(n)+p).hex(),wire.hex(),file=f)
        seq+=1
        p[23]=17
        print('pass',(meta(n)+p).hex(),'-',file=f)
        if n==54:
            for off in (28,38,42,51,52,64,66,70,74):
                bad=bytearray(wire)
                bad[off]^=1
                print('rx',bad.hex(),'-',file=f)
    for n in (0,14,33,36,37,53):
        print('pass',(meta(n)+bytes(n)).hex(),'-',file=f)
