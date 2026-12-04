from run import *
L.retro_set_controller_port_device(0,1)
restore('race')
def byte(a):return ram[a^1]
def report(s):print(s,{'pause':byte(0x81f5),'cheat':byte(0x827d),'armed':byte(0x827e),'timer':byte(0x81cc),'collision':byte(0x8988)},flush=True)
run(30,[0]);report('running')
run(12,[3]);run(12);report('paused')
run(12,[1,0,8]);report('chord held')
run(12,[0]);report('partially released')
run(12);report('released')
run(12,[3]);run(12);report('unpaused')
state('cheatrace')
for i in range(10):run(300,[0,7]);report('drive '+str(i));save('cheatdrive'+str(i))
