import ctypes as C,sys,os
from pathlib import Path
import numpy as np
from PIL import Image
L=C.CDLL(str(Path('emulator/genesis_plus_gx_libretro.so').resolve()))
ENV=C.CFUNCTYPE(C.c_bool,C.c_uint,C.c_void_p)
VID=C.CFUNCTYPE(None,C.c_void_p,C.c_uint,C.c_uint,C.c_size_t)
AUD=C.CFUNCTYPE(None,C.c_int16,C.c_int16)
BATCH=C.CFUNCTYPE(C.c_size_t,C.c_void_p,C.c_size_t)
POLL=C.CFUNCTYPE(None)
INP=C.CFUNCTYPE(C.c_int16,C.c_uint,C.c_uint,C.c_uint,C.c_uint)
class Var(C.Structure):_fields_=[('key',C.c_char_p),('value',C.c_char_p)]
class Game(C.Structure):_fields_=[('path',C.c_char_p),('data',C.c_void_p),('size',C.c_size_t),('meta',C.c_char_p)]
keep=[];frame=None;buttons=set();buttons2=set();cwdbytes=os.getcwd().encode()
def env(cmd,p):
 if cmd in (9,31):C.cast(p,C.POINTER(C.c_char_p))[0]=cwdbytes;return True
 if cmd==10:return True
 if cmd==15:
  v=C.cast(p,C.POINTER(Var)).contents
  vals={b'genesis_plus_gx_no_sprite_limit':os.environ.get('NO_SPRITE_LIMIT','disabled').encode(),b'genesis_plus_gx_region_detect':os.environ.get('ROM_REGION','ntsc-j').encode(),b'genesis_plus_gx_bios':b'disabled'}
  if v.key in vals:v.value=vals[v.key];return True
  return False
 if cmd==16:return True
 if cmd==17:C.cast(p,C.POINTER(C.c_bool))[0]=False;return True
 if cmd==3:C.cast(p,C.POINTER(C.c_bool))[0]=False;return True
 return False
def video(p,w,h,pitch):
 global frame
 if p:
  a=np.frombuffer(C.string_at(p,pitch*h),dtype=np.uint16).reshape(h,pitch//2)[:,:w]
  frame=np.stack([((a>>11)*255//31),(((a>>5)&63)*255//63),((a&31)*255//31)],axis=-1).astype('uint8')
for name,typ,fn in [('environment',ENV,env),('video_refresh',VID,video),('audio_sample',AUD,lambda l,r:None),('audio_sample_batch',BATCH,lambda p,n:n),('input_poll',POLL,lambda:None),('input_state',INP,lambda port,dev,idx,key:(sum(1<<k for k in buttons) if key==256 else int(key in buttons)) if port==0 else (sum(1<<k for k in buttons2) if key==256 else int(key in buttons2)))]:
 cb=typ(fn);keep.append(cb);getattr(L,'retro_set_'+name)(cb)
L.retro_init()
b=Path(sys.argv[1] if len(sys.argv)>1 else 'library-read-w3iitn7a/OutRunners_(J).smd').read_bytes();buf=C.create_string_buffer(b);Path('work/input.bin').write_bytes(b)
L.retro_load_game.argtypes=[C.POINTER(Game)];L.retro_load_game.restype=C.c_bool
assert L.retro_load_game(C.byref(Game(b'work/input.bin',C.cast(buf,C.c_void_p),len(b),None)))
L.retro_get_memory_data.restype=C.c_void_p
ram=(C.c_ubyte*65536).from_address(L.retro_get_memory_data(2))
def run(n,keys=()):
 buttons.clear();buttons.update(keys)
 for _ in range(n):L.retro_run()
def save(name):
 Image.fromarray(frame).save('work/'+name+'.png')
 a=bytes(ram);Path('work/'+name+'.ram').write_bytes(bytes(v for pair in zip(a[1::2],a[::2]) for v in pair))
def state(name):
 L.retro_serialize_size.restype=C.c_size_t;n=L.retro_serialize_size();a=C.create_string_buffer(n);L.retro_serialize(a,n);Path('work/'+name+'.state').write_bytes(a.raw)
def restore(name):
 b=Path('work/'+name+'.state').read_bytes();a=C.create_string_buffer(b);assert L.retro_unserialize(a,len(b))
if __name__=='__main__':
 for i in range(10):run(120);save('boot'+str(i))
 state('demo')
