from run import *
restore('race');L.retro_debug_lines.restype=C.c_void_p
for k in range(4):
 run(1);a=np.frombuffer(C.string_at(L.retro_debug_lines(),4096),dtype=np.uint32).reshape(-1,4)
 Path('work/lines'+str(k)+'.txt').write_text('\n'.join(f'{i:3} {v:04x} {w:04x} {x:04x} {y:04x}' for i,(v,w,x,y) in enumerate(a[:224])))
 save('lineframe'+str(k))
