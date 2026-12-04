from run import *
L.retro_set_controller_port_device(0,1)
run(1200);run(10,[3]);run(180);run(10,[5]);run(30)
for i in range(10):run(10,[8]);run(180);save('origstep'+str(i))
save('originalmode');state('originalmode')
