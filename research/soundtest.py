from run import *
syms={}
for line in Path('work/mod.lst').read_text().splitlines():
 p=line.split()
 if len(p)>1:
  try:syms[p[1]]=int(p[0],16)
  except ValueError:pass
for fn,ret in [('collision_sound',0x3d6),('hard_collision_sound',0x3d6),('special_collision_sound',0x3d6),('rival_sound',0x3d6),('sound440',0xf106),('sound440',0xef12),('sound470',0xf238)]:
 vals=[]
 for obj in [0x8980,0x8a00]:
  restore('race');v=L.retro_debug_sound_call(syms[fn],obj,ret);vals.append(v)
 print(fn,hex(ret),[hex(v) for v in vals],flush=True)
 assert vals[0]!=0 and vals[1]==0
print('PASS: selected P1 commands retained, P2 commands suppressed')
