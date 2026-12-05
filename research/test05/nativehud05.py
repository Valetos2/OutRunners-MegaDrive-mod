from run import *
restore('originalrace');run(48,[0,6]);L.retro_debug_vram.restype=C.c_void_p
v=C.string_at(L.retro_debug_vram(),65536)
print([(y,p,int.from_bytes(v[0xb800+y*4+p*2:0xb802+y*4+p*2],'little',signed=True))for y in list(range(88,112))+list(range(200,224))for p in range(2) if any(v[0xb800+y*4+p*2:0xb802+y*4+p*2])])
