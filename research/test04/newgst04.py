from run import *
v=sys.argv[2];i=int(sys.argv[3]);out=f'test04/{v}_gs{i}'
restore('originalrace' if v=='original' else 'race')
# Preserve native HINT program, which the modified GST used as work space.
native=bytes(ram[0xc800:0xeb80])
b=Path(f'upload/OutRunners_Fullscreen_TEST03.gs{i}').read_bytes()
assert L.retro_debug_gst(C.create_string_buffer(b),len(b))
if v=='original':
 ram[0xc800:0xeb80]=native
 for a in [0x8280,0x8288]:ram[a]=0xd8;ram[a+1]=0
else:
 syms={}
 for l in Path('work/test04/mod.lst' if v=='test04' else 'work/mod.lst').read_text().splitlines():
  p=l.split()
  if len(p)>1 and p[1] in ['hint','table_a','table_b']:
   try:syms[p[1]]=int(p[0],16)
   except:pass
 for a,val in [(0xc802,syms['hint']),(0xc808,syms['table_a'] if ram[0x81f1^1] else syms['table_b'])]:
  for k,x in enumerate(val.to_bytes(4,'big')):ram[(a+k)^1]=x
ram[0x827f^1]=0;ram[0x827a^1]=0
L.retro_debug_resume_loop();run(12);save(out+'_paused');state(out)
if ram[0x81f5^1]&1:run(12,[3]);run(12)
for n in range(12):
 run(30,[0,6] if i==2 else [0]);save(out+'_'+str(n))
