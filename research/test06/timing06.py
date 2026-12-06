from helpers06 import *
import_scene(1);put(0x81f5,0);run(24);L.retro_debug_trace_start();run(24);L.retro_debug_trace.restype=C.c_void_p
n=L.retro_debug_trace_count();t=np.frombuffer(C.string_at(L.retro_debug_trace(),n*12),dtype=np.uint32).reshape(-1,3)
starts={};rows=[]
for pc,cycles,stage in t:
 if pc==0x368:starts['x']=(int(cycles),int(stage))
 if pc==0x398 and 'x' in starts:
  a,s=starts.pop('x');rows.append([s,(int(cycles)-a)/3420])
print(rows)
