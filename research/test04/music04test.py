from helpers04 import *
import_scene(1);put(0x81f5,0);run(24)
put(0x81ee,1)
seq=[]
for i in range(5):
 run(12,[1]);run(12);seq.append(get(0x81ee))
print('rapid selections',seq,'eligibility',get(0xaa55),flush=True)
assert seq==[2,3,4,5,6]
print('title pointer',hex(get(0x8124,4)),flush=True)
assert get(0x8124,4)!=0
put(0xaa55,1);before=get(0x81ee);put(0x8082,0x40)
assert L.retro_debug_call(0xae98,0)==0x34e
assert get(0x81ee)==before
print('PASS eligibility preserved')
