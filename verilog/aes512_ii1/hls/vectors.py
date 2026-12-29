from cryptography.hazmat.primitives.ciphers import Cipher,algorithms,modes
from pathlib import Path
import random
rng=random.Random(503)
rows=[("00112233445566778899aabbccddeeff",bytes(range(16)).hex(),"69c4e0d86a7b0430d8cdb78070b4c55a")]
for i in range(255):
    b,k=rng.randbytes(16),rng.randbytes(16)
    enc=Cipher(algorithms.AES(k),modes.ECB()).encryptor()
    rows.append((b.hex(),k.hex(),(enc.update(b)+enc.finalize()).hex()))
Path('vectors.h').write_text('static const char inputs[256][3][35]={\n'+''.join('{"0x%s","0x%s","0x%s"},\n'%row for row in rows)+'};\n')
Path('vectors.mem').write_text(''.join(''.join(row)+'\n' for row in rows))
