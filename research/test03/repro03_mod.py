from run import *
L.retro_set_controller_port_device(0,1)
restore('race')
b=Path('upload/OutRunners_Fullscreen_TEST02.gs0').read_bytes();assert L.retro_debug_gst(C.create_string_buffer(b),len(b))
syms={}
for line in Path('work/mod.lst').read_text().splitlines():
 p=line.split()
 if len(p)>1 and p[1] in ['hint','table_a','table_b']:
  try:syms[p[1]]=int(p[0],16)
  except ValueError:pass
for adr,value in [(0xc802,syms['hint']),(0xc808,syms['table_a'] if ram[0x81f1^1] else syms['table_b'])]:
 for k,v in enumerate(value.to_bytes(4,'big')):ram[(adr+k)^1]=v
L.retro_debug_resume_loop();run(24,[0]);state('gs02zero')
L.retro_debug_lines.restype=C.c_void_p
logs=[]
for i in range(240):
 run(1,[0]);raw=bytes(ram);r=bytes(v for p in zip(raw[1::2],raw[::2])for v in p)
 def word(a):return int.from_bytes(r[a:a+2],'big',signed=True)
 lines=np.frombuffer(C.string_at(L.retro_debug_lines(),4096),dtype=np.uint32).reshape(-1,4)
 logs.append([i,r[0x81f1],word(0x8098),word(0xf202),word(0xf902),word(0xc902),word(0xcd02),int(lines[20,3]),word(0xa9d2)])
 if i%12==0:save('test03/fixedbg'+str(i))
Path('work/test03/bg_log_fixed.json').write_text(__import__('json').dumps(logs))
print(logs[:40])
