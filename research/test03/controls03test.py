from run import *
def get(a,n=1):return int.from_bytes(bytes(ram[(a+i)^1]for i in range(n)),'big')
def put(a,v,n=1):
 for i,x in enumerate(v.to_bytes(n,'big')):ram[(a+i)^1]=x
syms={}
for l in Path('work/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)>1:
  try:syms[p[1]]=int(p[0],16)
  except:pass
def boot(dev):
 restore('race');L.retro_set_controller_port_device(0,dev)
 put(0xc802,syms['hint'],4);put(0xc808,syms['table_a'] if get(0x81f1) else syms['table_b'],4)
 L.retro_debug_resume_loop();run(30)
def report(label):print(label,[get(a) for a in [0x8278,0x8279,0x827a,0x827b,0x81f5,0x81f6]],hex(get(0x8980,4)),hex(get(0x8a00,4)),flush=True)
for dev in (1,513):
 for k in (10,9):
  boot(dev);report('boot'+str(dev));run(12,[3]);run(12);report('pause')
  run(12,[k]);report('held'+str(k));assert get(0x827a)==((1 if k==10 else 2) if dev==513 else 0);run(12);report('released')
  run(12,[3]);run(12);report('resume');assert get(0x81f6)&7==((6 if k==10 else 7) if dev==513 else 0)
  if dev==513:
   for i in range(10):run(180);report('end'+str(i))
   save(f'debug{dev}_{k}')
