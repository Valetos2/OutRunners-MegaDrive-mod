from run import *
L.retro_set_controller_port_device(0,1)
for i in range(1,7):
 restore('race')
 b=Path(f'upload/OutRunners_Fullscreen_TEST01.gs{i}').read_bytes();a=C.create_string_buffer(b)
 assert L.retro_debug_gst(a,len(b))
 run(12,[0]);save(f'gst{i}_0');state(f'gst{i}')
 for n in range(1,7):run(30,[0]);save(f'gst{i}_{n}')
