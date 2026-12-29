from pathlib import Path
v=Path('vectors.mem').read_text().splitlines()
assert len(v)==1024 and all(len(x)==288 for x in v)
for f,a,b in [('src',0,160),('ref',160,288)]:
    Path(f+'.mem').write_text(''.join(x[a:b]+'\n' for x in v))
