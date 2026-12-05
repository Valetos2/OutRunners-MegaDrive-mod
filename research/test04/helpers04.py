from run import *
def get(a,n=1):return int.from_bytes(bytes(ram[(a+i)^1]for i in range(n)),'big')
def put(a,v,n=1):
 for i,x in enumerate(v.to_bytes(n,'big')):ram[(a+i)^1]=x
syms={}
for l in Path('work/test04/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
def import_scene(i,original=False):
 restore('originalrace' if original else 'race')
 native=bytes(ram[0xc800:0xeb80])
 b=Path(f'upload/OutRunners_Fullscreen_TEST03.gs{i}').read_bytes()
 assert L.retro_debug_gst(C.create_string_buffer(b),len(b))
 if original:
  ram[0xc800:0xeb80]=native;put(0x8280,0xd8,2);put(0x8288,0xd8,2)
 else:
  put(0xc802,syms['hint'],4);put(0xc808,syms['table_a'] if get(0x81f1) else syms['table_b'],4)
  put(0x827f,0);put(0x827a,0);put(0x8277,0)
 L.retro_debug_resume_loop();L.retro_set_controller_port_device(0,513)
