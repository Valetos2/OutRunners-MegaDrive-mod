from helpers04 import *
for l in Path('work/test05/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
L.retro_debug_zram.restype=C.c_void_p
z=(C.c_ubyte*8192).from_address(L.retro_debug_zram())
rows=[]
for leader in [0,1]:
 for music in [0xb,0xc,0xd,0xe,0xf]:
  import_scene(1);put(0x81f5,0);put(0x8276,0);run(12)
  put(0xaa55,leader);put(0xa996,music);put(0xab96,music+1);put(0x81ee,0xa);put(0x81f4,music+leader)
  # Native selection entry, after its eligibility gate; both leader contexts.
  assert L.retro_debug_call(0xafb0,0)==0x34e
  L.retro_debug_resume_loop();run(24)
  assert get(0x81ee)==0xb
  assert get(0x81f4)==music+leader
  assert z[0x1c1c]==music+leader,(leader,music,z[0x1c1c])
  rows.append([leader,music,z[0x1c1c]])
print('PASS station entries',rows)
# Actual P1 key edges and title replacement remain available.
import_scene(1);put(0x81f5,0);put(0x8276,0);run(24);put(0x81ee,1)
seq=[]
for i in range(5):run(12,[1]);run(12);seq.append(get(0x81ee))
assert seq==[2,3,4,5,6];assert get(0x8124,4)
print('PASS rapid',seq)
