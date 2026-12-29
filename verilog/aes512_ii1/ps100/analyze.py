import csv,sys
from pathlib import Path
lines=Path(sys.argv[1] if len(sys.argv)>1 else 'hardware.log').read_text(encoding='utf-8-sig',errors='replace').splitlines()
lines=lines[next(i for i,s in enumerate(lines) if s.startswith('ms,ps_ticks')):]
data=[{k:int(v) for k,v in row.items()} for row in csv.DictReader(lines) if row['ms'].isdigit()]
with open('capture.csv','w',newline='') as out:
    w=csv.DictWriter(out,fieldnames=data[0].keys())
    w.writeheader()
    w.writerows(data)
print(len(data),data[0],data[-1])
dt=data[-1]['ms']-data[0]['ms']
for k in ('ps_ticks','shadow_ticks'):
    cycles=sum((b[k]-a[k])%(2**32) for a,b in zip(data,data[1:]))
    print(k,cycles,cycles/dt/1000,'MHz')
print('completed during sampling',data[-1]['finished']-data[0]['finished'])
print('counter maxima', {k:max(r[k] for r in data) for k in ('resets','rise125','failed','mismatch','starts','shadow_loss')})
print('during quiet window',data[3]['finished']-data[2]['finished'],'runs',data[3]['shadow_loss']-data[2]['shadow_loss'],'shadow losses')
print("shadow losses during sampling",data[-1]["shadow_loss"]-data[0]["shadow_loss"])
