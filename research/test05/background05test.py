from helpers04 import *
for l in Path('work/test05/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
L.retro_debug_lines.restype=C.c_void_p
logs=[]
for scene in [1,2,3,4]:
 import_scene(scene);put(0x8276,0);put(0x81f5,1);run(16)
 for view,keys in [('p1',[]),('p2',[2])]:
  put(0x8276,0);run(16,keys)
  before=np.ctypeslib.as_array((C.c_uint32*1024).from_address(L.retro_debug_lines())).reshape(256,4).copy()
  save(f'test05/bg_{scene}_{view}_scaled')
  run(16,keys+[11]);run(16,keys)
  assert get(0x8276)==1
  after=np.ctypeslib.as_array((C.c_uint32*1024).from_address(L.retro_debug_lines())).reshape(256,4).copy()
  save(f'test05/bg_{scene}_{view}_flat')
  for y in range(1,200):
   if (int(before[y,0])+y)&511>=256:assert before[y,0]%512==after[y,0]%512,(scene,view,y,'road A changed')
  assert np.array_equal(before[200:224],after[200:224]),'HUD changed'
  assert np.array_equal(before[:224,2:],after[:224,2:]),'HScroll changed'
  for y in range(1,200):
   if (int(before[y,1])+y)&511>=256:assert before[y,1]%512==after[y,1]%512,(scene,view,y,int(before[y,1]),int(after[y,1]),'road B changed')
  logs.append([scene,view,int(np.sum(before[:200,1]!=after[:200,1]))])
  run(16,keys+[11]);run(16,keys);assert get(0x8276)==0
print('PASS',logs)
