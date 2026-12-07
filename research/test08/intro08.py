from pathlib import Path
exec(Path('work/menu08.py').read_text().split("restore('race06')")[0])
L.retro_set_controller_port_device(0,513)
run(300)
for i in range(20):
 run(12,[3]);run(60)
 if get(0x809a,4)==0x76b2 and get(0xb714):break
assert get(0x809a,4)==0x76b2 and get(0xb714)
run(240)
save('test08/start_skip')
print('PASS Start -> menu',i)
