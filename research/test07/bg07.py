from helpers07 import *
L.retro_debug_lines.restype=C.c_void_p
L.retro_debug_vram.restype=C.c_void_p
for scene in [4,6]:
 import_scene(scene);put(0x81f5,1);run(20)
 for mode in range(4):
  put(0x8276,mode);run(8);save(f'test07/bg{scene}_{mode}')
  a=np.frombuffer(C.string_at(L.retro_debug_lines(),4096),dtype=np.uint32).reshape(256,4).copy();np.save(f'work/test07/bg{scene}_{mode}_lines.npy',a)
  if mode==0:
   v0=C.string_at(L.retro_debug_vram(),65536);v=bytes(x for p in zip(v0[1::2],v0[::2])for x in p);Path(f'work/test07/bg{scene}.vram').write_bytes(v)
   for plane in range(2):
    print(scene,plane,[(y,(int(a[y,plane])+y)&511) for y in range(0,200,8)])
   # Use GST palette, adequate for inspecting tile allocation independent of scaling.
   gst=Path(f'upload/OutRunners_Fullscreen_TEST06.gs{scene}').read_bytes();pal=[]
   for i in range(64):
    c=int.from_bytes(gst[0x112+i*2:0x114+i*2],'little');pal.append(((c&14)*17,((c>>4)&14)*17,((c>>8)&14)*17))
   for pl,base in [('a',0xc000),('b',0xe000)]:
    out=np.zeros((512,512,3),dtype=np.uint8)
    for ty in range(64):
     for tx in range(64):
      attr=int.from_bytes(v[base+(ty*64+tx)*2:base+(ty*64+tx)*2+2],'big');p=attr&2047
      for yy in range(8):
       for xx in range(8):
        x=7-xx if attr&2048 else xx;y=7-yy if attr&4096 else yy;b=v[p*32+y*4+x//2];idx=(b>>(0 if x&1 else 4))&15
        out[ty*8+yy,tx*8+xx]=pal[((attr>>13)&3)*16+idx]
    Image.fromarray(out).save(f'work/test07/map{scene}_{pl}.png')
