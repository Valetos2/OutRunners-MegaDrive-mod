from run import *
def get(a,n=1):return int.from_bytes(bytes(ram[(a+i)^1]for i in range(n)),'big')
def put(a,v,n=1):
 for i,x in enumerate(v.to_bytes(n,'big')):ram[(a+i)^1]=x
syms={}
variant='06' if 'TEST06' in sys.argv[1] else '05'
for l in Path(f'work/test{variant}/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
def import_scene(i):
 restore('race06' if variant=='06' else 'race')
 path=Path(f'upload/OutRunners_Fullscreen_TEST05.gs{i}')
 if i==4:path=Path('upload/OutRunners_Fullscreen_TEST03.gs4')
 if i==3:path=Path('library-read-o05f0u1j/OutRunners_Fullscreen_TEST05.gs3')
 b=path.read_bytes();assert L.retro_debug_gst(C.create_string_buffer(b),len(b))
 put(0x827f,0);put(0x827a,0);put(0x8276,0);put(0x8277,0)
 put(0xc802,syms['hint'],4);put(0xc808,syms['table_a'] if get(0x81f1) else syms['table_b'],4)
 L.retro_debug_resume_loop();L.retro_set_controller_port_device(0,513)
