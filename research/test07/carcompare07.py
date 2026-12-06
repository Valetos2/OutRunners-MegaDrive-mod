from helpers07 import *
for mode in (0,2):
 import_scene(0);put(0x81f5,0);put(0x8082,0);put(0x8080,0)
 if mode==2:
  # Trigger regular transition through X.
  run(8,[10]);run(8)
 for i in range(240):
  run(1,[0,6 if i%80<40 else 7])
  if i%8==0:
   save(f'test07/cmp{mode}_{i}')
   print(mode,i,hex(get(0x81f5)),hex(get(0x827f)),hex(get(0x899c,4)),hex(get(0x816e,4)),flush=True)
