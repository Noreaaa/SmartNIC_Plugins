from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
import random
rng=random.Random(7030)
with open('vectors.mem','w') as f:
    for i in range(1024):
        k=rng.randbytes(16)
        b=rng.randbytes(64)
        enc=Cipher(algorithms.AES(k),modes.ECB()).encryptor()
        print((b+k+enc.update(b)+enc.finalize()).hex(),file=f)
