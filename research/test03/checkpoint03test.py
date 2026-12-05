from run import *
def put(a,v):ram[a^1]=v
L.retro_debug_zram.restype=C.c_void_p
z=(C.c_ubyte*8192).from_address(L.retro_debug_zram())
for driver in (0,1):
 for music in (0,11):
  restore('race');put(0x90b4,driver);put(0x81ee,music)
  z[0x1c00]=0x55
  r=L.retro_debug_sound_call(0x1972,0x8980,0x199e)
  expected=0x1e if driver==0 and music==11 else 0x55
  assert z[0x1c00]==expected
  assert r==(0x2800 if driver==0 and music==0 else 0)
  print('PASS driver',driver,'music',music,'command',hex(r),'music command',hex(z[0x1c00]))
