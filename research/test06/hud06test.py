from run import *
import json
variant=sys.argv[2];restore('race');L.retro_set_controller_port_device(0,513)
b=Path('upload/OutRunners_Fullscreen_TEST04.gs0').read_bytes();assert L.retro_debug_gst(C.create_string_buffer(b),len(b))
def put(a,v,n=1):
 for i,x in enumerate(v.to_bytes(n,'big')):ram[(a+i)^1]=x
def get(a):return ram[a^1]
syms={}
for l in Path(f'work/test{variant}/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
put(0x827f,0);put(0x827a,0);put(0xc802,syms['hint'],4);put(0xc808,syms['table_a'] if get(0x81f1) else syms['table_b'],4);put(0x81f5,0)
L.retro_debug_resume_loop();L.retro_debug_vram.restype=C.c_void_p
logs=[]
for i in range(24):
 run(24,[0,6 if i%4<2 else 7]);run(12,[0,10,6 if i%4<2 else 7]);run(24,[0,6 if i%4<2 else 7])
 if get(0x827f)==2:
  v=C.string_at(L.retro_debug_vram(),65536)
  words=[int.from_bytes(v[a:a+2],'little',signed=True) for y in list(range(88,112))+list(range(200,224))for a in [0xb800+y*4,0xb802+y*4]]
  logs.append([i,min(words),max(words),sum(x!=0 for x in words), [[j,x] for j,x in enumerate(words) if x]])
  if i<4:save(f'test06/hud_{variant}_{i}')
print(logs);Path(f'work/test06/hud_{variant}.json').write_text(json.dumps(logs))
if variant=='06':assert all(all(j==49 for j,v in x[4]) for x in logs)
