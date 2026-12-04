from run import *
L.retro_set_controller_port_device(0,1)
restore('gst2')
for j in range(120):
 run(1,[0])
 if j%6==0:save(('nolimit' if os.environ.get('NO_SPRITE_LIMIT') else 'bridge')+str(j))
