from run import *
restore('race');L.retro_set_controller_port_device(0,513)
def report(s):
 save('test04/'+s);print(s,'view',ram[0x827f^1],'toggle',ram[0x827a^1],'six',ram[0x827b^1],'blank',ram[0x8277^1],flush=True)
run(30,[0]);report('p1')
run(30,[0,2]);report('p2')
run(30,[0]);report('backp1')
run(12,[10]);run(30);report('split')
run(30,[2]);report('split_holdp2')
run(30);report('backsplit')
run(12,[10]);run(30);report('fullscreen')
run(12,[3]);run(12);report('paused')
run(12,[10]);run(30);report('pausedsplit')
run(12,[10]);run(30);report('pausedfull')
