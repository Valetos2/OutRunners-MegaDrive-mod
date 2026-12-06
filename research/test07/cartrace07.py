from helpers07 import *
import_scene(0);put(0x81f5,0);put(0x8082,0);put(0x8080,0)
L.retro_debug_trace.restype=C.c_void_p
for i in range(220):
 L.retro_debug_trace_start();run(1,[0,6 if i%80<40 else 7])
 n=L.retro_debug_trace_count();t=np.frombuffer(C.string_at(L.retro_debug_trace(),n*12),dtype=np.uint32).reshape(-1,3)
 if i>190:
  print('FRAME',i,hex(get(0x899c,4)),hex(get(0x816e,4)))
  for pc,cy,st in t:print(hex(int(pc)),round(int(cy)/3420,2),st)
