from run import *
L.retro_set_controller_port_device(0,1)
for i in range(1,7):
 restore('race')
 b=Path(f'upload/OutRunners_Fullscreen_TEST01.gs{i}').read_bytes();a=C.create_string_buffer(b)
 assert L.retro_debug_gst(a,len(b))
 
 if 'TEST02' in sys.argv[1]:
  syms={}
  for line in Path('work/mod.lst').read_text().splitlines():
   a=line.split()
   if len(a)>1 and a[1] in ['hint','table_a','table_b']:
    try:syms[a[1]]=int(a[0],16)
    except ValueError:pass
  for adr,value in [(0xc802,syms['hint']),(0xc808,syms['table_a'] if ram[0x81f1^1] else syms['table_b'])]:
   for k,v in enumerate(value.to_bytes(4,'big')):ram[(adr+k)^1]=v
 L.retro_debug_resume_loop();run(24,[0]);save(f'gst{i}_0');state(f'gst{i}')
 for n in range(1,7):run(30,[0]);save(f'gst{i}_{n}')
