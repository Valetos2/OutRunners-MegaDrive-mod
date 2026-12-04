from run import *
L.retro_set_controller_port_device(0,1)
for i in [30,120,360,600,900]:
 L.retro_reset();run(i);save(f'skip_before{i}')
 print(i,'main before',hex(int.from_bytes(bytes(ram)[0x809a:0x809e],'little')),flush=True)
 run(12,[8]);run(180);save(f'skip_after{i}')
 print(i,'main after',hex(int.from_bytes(bytes(ram)[0x809a:0x809e],'little')),flush=True)
