from pathlib import Path
exec(Path('work/menu08.py').read_text().split("restore('race06')")[0])
restore('test08/menu');L.retro_set_controller_port_device(0,513)
run(16,[5]);run(32);run(16,[8]);run(1200)
save('test08/select');state('test08/select')
print(hex(get(0x809a,4)),hex(get(0x809e,4)),hex(get(0x81ef)))

print('fields',[(hex(a),get(a,2))for a in [0xb590,0xb592,0xb594,0xb5bc,0xb5be,0xb5c0]])
for i in range(4):
 run(4,[7]);run(4)
 print('right',i,get(0xb594,2),get(0xb598,2),get(0xb890,2),get(0xb592,2))
run(600);save('test08/select_after')
print('end',get(0xb594,2),get(0xb598,2),get(0xb890,2),get(0xb592,2))
