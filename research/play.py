from run import *
L.retro_set_controller_port_device(0,1)
run(1200)
for i in range(12):
 run(10,[3] if i==0 else [8]);run(180);save('step'+str(i))
save('race');state('race')
