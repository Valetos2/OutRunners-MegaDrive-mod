from pathlib import Path
exec(Path('work/menu08.py').read_text().split("restore('race06')")[0])
L.retro_set_controller_port_device(0,513)
for i in range(6000):
 run(1)
 if get(0x809a,4)==0x76b2 and not get(0xb714):break
print('title',i,hex(get(0x809a,4)),get(0xb714))
put(0x807f,0)
for k in [6,7,6,7,0,8,1]:run(16,[k]);run(16)
print('cheat flags',get(0x807f))
assert get(0x807f)&1
print('PASS LRLRBCA unlock')
