from helpers04 import *
for l in Path('work/test05/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
import_scene(int(sys.argv[2]) if len(sys.argv)>2 else 1);put(0x81f5,1);run(12)
L.retro_debug_vram.restype=C.c_void_p;L.retro_debug_lines.restype=C.c_void_p
v=C.string_at(L.retro_debug_vram(),65536);v=bytes(x for pair in zip(v[1::2],v[::2])for x in pair)
ls=np.ctypeslib.as_array((C.c_uint32*1024).from_address(L.retro_debug_lines())).reshape(256,4).copy()
print('VS',[(y, list(map(int,ls[y])))for y in range(0,200,8)])
for plane,base in enumerate([0xc000,0xe000]):
 a=np.zeros((224,320,3),dtype=np.uint8)
 for y in range(224):
  yy=(y+int(ls[y,plane]))&511
  for x in range(320):
   xx=(x-int(ls[y,plane+2]))&511;n=base+(yy//8)*128+(xx//8)*2;t=int.from_bytes(v[n:n+2],'big');px=xx%8;py=yy%8
   if t&0x800:px=7-px
   if t&0x1000:py=7-py
   b=v[(t&2047)*32+py*4+px//2];c=b&15 if px%2 else b>>4
   a[y,x]=[c*17]*3
 Image.fromarray(a).save(f'work/test05/plane{plane}.png')
save('test05/layers_scene')
