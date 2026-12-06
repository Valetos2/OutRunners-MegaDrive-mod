from helpers07 import *
import json
L.retro_debug_lines.restype=C.c_void_p
report=[]
for sc in [0,2,4,6,7,8]:
 import_scene(sc);put(0x81f5,1);run(24)
 for player in [0,1]:
  keys=[2] if player else []
  run(24,keys);put(0x8276,0);run(12,keys)
  assert get(0x827f)==player
  orig=np.frombuffer(C.string_at(L.retro_debug_lines(),4096),dtype=np.uint32).reshape(256,4).copy()
  for mode in range(4):
   put(0x8276,mode);run(12,keys)
   a=np.frombuffer(C.string_at(L.retro_debug_lines(),4096),dtype=np.uint32).reshape(256,4).copy()
   assert np.array_equal(a[200:224]%512,orig[200:224]%512),('HUD',sc,player,mode)
   assert np.array_equal(a[:224,2:],orig[:224,2:]),('HS',sc,player,mode)
   for plane in range(2):
    height=get((0xa990 if not player else 0xab90)+(0x96 if plane==0 else 0xa6),2);lo=112+player*72;hi=lo+height-1
    for y in range(1,200):
     row=(int(orig[y,plane])+y)&511;new=(int(a[y,plane])+y)&511
     if row>=256:assert a[y,plane]%512==orig[y,plane]%512,('road',sc,player,mode,plane,y)
     if mode&(2 if plane==0 else 1) and lo<=row<=lo+71:assert lo<=new<=hi,('bounds',sc,player,mode,plane,y,row,new,hi)
   report.append([sc,player,mode])
print('PASS HUD/HScroll/road unchanged and per-image background bounds',len(report),'combinations',flush=True)
for mode in range(4):
 import_scene(0);put(0x81f5,0);put(0x8276,mode);run(60,[0]);old=get(0x81f1);flips=0
 for i in range(600):
  run(1,[0,6 if i%80<40 else 7]);cur=get(0x81f1);flips+=cur!=old;old=cur
 print('mode',mode,'updates/600',flips,flush=True)
