from helpers04 import *
import_scene(2);put(0x81f5,1)
L.retro_debug_reg.restype=C.c_void_p
reg=(C.c_ubyte*32).from_address(L.retro_debug_reg())
for i in range(8):
 for name,keys,expected in [('p2',[2],1),('p1',[],0),('split',[10],2),('release',[],2),('p2',[2],1),('backsplit',[],2),('p1',[10],0),('release',[],0)]:
  run(12,keys)
  assert get(0x827f)==expected,(i,name,get(0x827f))
  assert get(0x8277)==0 and (reg[1]&0x50)==0x50
  assert get(0x809a,4)==0xace0
print('PASS: 64 paused view transitions, display and DMA enabled, race intact')
# Three-button pad does not see X/Mode.
import_scene(1);L.retro_set_controller_port_device(0,257);put(0x81f5,1)
run(30,[10,2]);assert get(0x827f)==0 and get(0x827b)==0
print('PASS: three-button controller')
