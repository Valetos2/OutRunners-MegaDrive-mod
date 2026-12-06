from helpers07 import *
import_scene(2);put(0x81f5,0)
for i in range(6000):
 run(1,[0])
 if i%120==0:
  print(i,hex(L.retro_debug_pc()),hex(L.retro_debug_sp()),hex(get(0x809a,4)),hex(get(0x808c,4)),hex(get(0xb590,2)),flush=True)
  save(f'test07/finish_{i}')
