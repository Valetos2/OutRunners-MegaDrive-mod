from helpers04 import *
for l in Path('work/test05/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
L.retro_debug_trace.restype=C.c_void_p
results=[]
for flat in [0,1]:
 import_scene(1);put(0x81f5,0);put(0x8276,flat);put(0x827d,1)
 count=0
 for batch in range(50):
  L.retro_debug_trace_start();run(12,[0,6 if batch%10<5 else 7])
  n=L.retro_debug_trace_count();t=np.frombuffer(C.string_at(L.retro_debug_trace(),n*12),dtype=np.uint32).reshape(-1,3)
  count+=sum(int(a)==0xace0 for a,b,c in t)
 results.append([flat,int(count),get(0xa9c0,4)])
print('600-video-frame main-loop counts',results)
# Toggle camera, scaling, and pause repeatedly while driving.
import_scene(3);put(0x81f5,0);put(0x8276,0);put(0x827d,1)
for i in range(48):
 keys=[0,6 if i%4<2 else 7];run(12,keys)
 run(12,keys+[[11],[10],[2],[3]][i%4]);run(12,keys)
 assert get(0x827f) in [0,1,2]
assert get(0x808c,4)==0xb498
save('test05/stress_final');print('PASS 48 mixed transitions')
