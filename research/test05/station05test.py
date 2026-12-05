from helpers04 import *
syms.clear()
for l in Path('work/test05/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
import_scene(1);put(0x81f5,0);run(24)
L.retro_debug_zram.restype=C.c_void_p
z=(C.c_ubyte*8192).from_address(L.retro_debug_zram())
put(0xa996,0xd);put(0xab96,0xc);put(0x81ee,0xa);put(0x81f4,0xd);put(0xaa55,0)
print('before',get(0xa996),get(0x81f4),z[0x1c1c])
run(12,[1]);run(36)
print('after',get(0x81ee),get(0xa996),get(0x81f4),z[0x1c1c])
