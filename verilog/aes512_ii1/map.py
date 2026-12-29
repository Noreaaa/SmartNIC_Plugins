import re, pathlib, sys
n=int(sys.argv[1])
assert 0<=n<=100
p=next(pathlib.Path('.').glob('*ROM*.v'))
def mapping(m):
    style='distributed' if int(m[2])<n else 'block'
    return f'(* rom_style = "{style}" *) '+m[1]
s,count=re.subn(r'^(?:\(\* rom_style .*?\*\) )?(reg \[DataWidth-1:0\] rom(\d+)\[)',mapping,p.read_text(),flags=re.M)
assert count==100
p.write_text(s)
