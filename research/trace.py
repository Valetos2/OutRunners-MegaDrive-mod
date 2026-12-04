from run import *
restore('race');L.retro_debug_trace_start();run(4);L.retro_debug_trace.restype=C.c_void_p
p=L.retro_debug_trace();n=L.retro_debug_trace_count();t=np.frombuffer(C.string_at(p,n*12),dtype=np.uint32).reshape(-1,3)
Path('work/trace.txt').write_text('\n'.join(f'{a:06x} {b/3420:.2f} {c:08x}' for a,b,c in t));save('traced')
print('events',n)
