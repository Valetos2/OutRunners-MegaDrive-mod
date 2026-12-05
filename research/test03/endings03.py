from run import *
import json
variant=sys.argv[2];car=int(sys.argv[3]);loss=int(sys.argv[4])
L.retro_set_controller_port_device(0,1)
restore('originalrace' if variant=='original' else 'race')
def put(a,v,n=1):
 for i,x in enumerate(v.to_bytes(n,'big')):ram[(a+i)^1]=x
def get(a,n=1):return int.from_bytes(bytes(ram[(a+i)^1]for i in range(n)),'big')
if variant!='original':
 syms={}
 for l in Path('work/mod.lst').read_text().splitlines():
  p=l.split()
  if len(p)>1 and p[1] in ['hint','table_a','table_b']:
   try:syms[p[1]]=int(p[0],16)
   except:pass
 put(0xc802,syms['hint'],4);put(0xc808,syms['table_a'] if get(0x81f1) else syms['table_b'],4)
put(0x8152,car)
assert L.retro_debug_call(0xab28,0x8980)==0x34e
L.retro_debug_resume_loop()
run(30)
# Enter the native post-braking transition, which creates the parked car.
put(0x8152,car);put(0x8980,0x153c,4);put(0x8a00,0x1774,4) if False else None
put(0x815c,0,2);put(0x81f6,0x46|loss);put(0x81f7,0);put(0x81f5,0)
# Remove rival for isolated P1 car-animation comparison.
put(0x8a00,0,4);put(0x8a40,0,4)

L.retro_debug_resume_loop()
out=Path(f'work/endings/{variant}_{car}_{loss}');out.mkdir(parents=True,exist_ok=True)
log=[]
for i in range(1000):
 run(1)
 actors=[[a,get(a,4),get(a+4,2),get(a+12,2),get(a+0x1c,4),get(a+0x20,4),get(a+0x24,2),get(a+0x26,2),get(a+0x28,2),get(a+0x2a,2)] for a in range(0x8980,0x9d40,0x40) if a==0x89c0 or 0x5b08e<=get(a,4)<0x5dc3e]
 log.append([i,get(0x8980,4),get(0x8984,2),get(0x898c,2),get(0x81f6),get(0x89e0,4),actors])
 if i in (0,60,120,180,240,360,480,600,800,999):save(str(out.relative_to('work')/str(i)))
 if get(0x81f6)&8:break
(out/'log.json').write_text(json.dumps(log));print(variant,car,loss,log[-1][:6])
