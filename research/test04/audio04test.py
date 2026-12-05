from helpers04 import *
L.retro_debug_zram.restype=C.c_void_p
z=(C.c_ubyte*8192).from_address(L.retro_debug_zram())
for mode in (0,1,2):
 for fn,ret in [('collision_sound',0x3d6),('hard_collision_sound',0x3d6),('special_collision_sound',0x3d6),('rival_sound',0x3d6),('sound440',0xf106),('sound440',0xef12),('sound470',0xf238),('sound440',0xf696)]+[('sound470',r) for r in (0xf60e,0xf634,0xf662,0xf6c0,0xf6fc)]:
  vals=[]
  for player,obj in enumerate((0x8980,0x8a00)):
   restore('race');put(0x827f,mode);v=L.retro_debug_sound_call(syms[fn],obj,ret);vals.append(v)
   assert bool(v)==(mode==2 or player==mode),(mode,fn,player,hex(v))
  print('PASS',mode,fn,[hex(v)for v in vals])
 for player in (0,1):
  for ret in ((0x10c5a if player==0 else 0x10c9c),0x1041a):
   restore('race');put(0x827f,mode);put(0x9032,player)
   value=L.retro_debug_sound_call(syms['sound470'],0x8980,ret)
   assert bool(value)==(mode==2 or mode==player),(mode,player,hex(ret),hex(value))
 for player in (0,1):
  for music in (0,11):
   restore('race');put(0x827f,mode);put(0x90b4,player);put(0x81ee,music);z[0x1c00]=0x55
   v=L.retro_debug_sound_call(0x1972,0x8980,0x199e);audible=mode==2 or mode==player
   assert v==(0x2800 if audible and music==0 else 0)
   assert z[0x1c00]==(0x1e if audible and music==11 else 0x55)
 for player in (0,1):
  restore('race');put(0x827f,mode)
  assert L.retro_debug_call(0x510,0)==0x34e
  assert L.retro_debug_call(syms['engine_p'+str(player+1)],0)==0x34e
  assert z[0x1c0b+2*player]==(0x11 if mode==2 or mode==player else 0),(mode,player,z[0x1c0b+2*player])
  assert L.retro_debug_call(0x526,0)==0x34e
print('PASS: 90 SFX cases, 12 checkpoints, 6 engine cases')
