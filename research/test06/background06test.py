from helpers06 import *
L.retro_debug_lines.restype=C.c_void_p
for scene in [1,2,3]:
 import_scene(scene);put(0x81f5,1);run(20)
 for view,keys in [('p1',[]),('p2',[2])]:
  put(0x8276,0);run(20,keys)
  orig=np.ctypeslib.as_array((C.c_uint32*1024).from_address(L.retro_debug_lines())).reshape(256,4).copy()
  for mode in [0,1,3,2,0]:
   old=get(0x8276);k=([11] if (old^mode)&1 else [])+([9] if (old^mode)&2 else [])
   run(20,keys+k);run(20,keys);assert get(0x8276)==mode
   a=np.ctypeslib.as_array((C.c_uint32*1024).from_address(L.retro_debug_lines())).reshape(256,4).copy()
   save(f'test06/check_{scene}_{view}_{mode}')
   assert np.array_equal(a[200:224]%512,orig[200:224]%512),('HUD',scene,view,mode, [(y,a[y].tolist(),orig[y].tolist())for y in range(200,224) if any(a[y]%512!=orig[y]%512)])
   assert np.array_equal(a[:224,2:],orig[:224,2:]),('HS',scene,view,mode)
   for plane in range(2):
    for y in range(1,200):
     row=(int(orig[y,plane])+y)&511
     if row>=256:assert a[y,plane]%512==orig[y,plane]%512,('road',scene,view,mode,plane,y)
   save(f'test06/bg{scene}_{view}_{mode}')
print('PASS background four combinations, 3 scenes, 2 cameras')
