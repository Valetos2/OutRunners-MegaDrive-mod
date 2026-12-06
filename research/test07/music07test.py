from helpers07 import *
import struct
run(300);L.retro_debug_zram.restype=C.c_void_p;z=(C.c_ubyte*8192).from_address(L.retro_debug_zram())
# Call with bus held, matching AFCE ABI, then return before Z80 consumes command.
code=bytes.fromhex('4eb80510700b4eb9')+struct.pack('>I',syms['music_select'])+bytes.fromhex('4e75')
for i,b in enumerate(code):put(0x7e00+i,b)
for mode,country,want in [(0,0x10,0x10),(4,0,0xb),(4,0x10,0xb)]:
 put(0x81ef,mode);put(0x81f6,0);put(0xaa55,0);put(0xa996,country)
 assert L.retro_debug_call(0xff7e00,0)==0x34e
 assert z[0x1c00]==want,(mode,country,z[0x1c00]);assert get(0x81f4)==country
 L.retro_debug_call(0x526,0)
 print('PASS mode',mode,'country',country,'command',want)
