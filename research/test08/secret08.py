from pathlib import Path
exec(Path('work/menu08.py').read_text().split("restore('race06')")[0])
L.retro_debug_zram.restype=C.c_void_p
z=(C.c_ubyte*8192).from_address(L.retro_debug_zram())
for unlocked in [0,2]:
 for physical in [False,True]:
  restore('test08/human');buttons.clear();buttons2.clear()
  if physical:buttons2.add(1)
  run(1)
  put(0x807f,unlocked);put(0x81f0,0);put(0x81f5,0);put(0x8042,6);put(0x8043,6)
  put(0x8080,0x40);put(0x8081,0x40);put(0x8082,0);put(0x8083,0)
  z[0x1c1c]=1;z[0x1c00]=0
  L.retro_debug_call(0xae98,0x8980)
  print(unlocked,physical,'command',z[0x1c00],'flags',get(0x807f),flush=True)
