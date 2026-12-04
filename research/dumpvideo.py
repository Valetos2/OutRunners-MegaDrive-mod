from run import *
restore('race');run(1);save('current')
for n,size in [('vram',65536),('reg',32),('cram',128)]:
 f=getattr(L,'retro_debug_'+n);f.restype=C.c_void_p;a=C.string_at(f(),size)
 if n!='reg':a=bytes(v for pair in zip(a[1::2],a[::2]) for v in pair)
 Path('work/'+n+'.bin').write_bytes(a)
 print(n,a[:128].hex(' '))
