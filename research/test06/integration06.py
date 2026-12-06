from helpers06 import *
import binascii
phase=sys.argv[2];n=L.retro_get_memory_size(0);sr=(C.c_ubyte*n).from_address(L.retro_get_memory_data(0))
if phase=='menu':
 sr[:]=Path('work/test06/sram_load.bin').read_bytes();L.retro_set_controller_port_device(0,513);run(300)
 assert get(0x807f)==3
 for i in range(20):
  run(12,[8]);run(60)
  if get(0x809a,4)==0x76b2 and get(0xb714):break
 assert get(0x809a,4)==0x76b2 and get(0xb714)
 save('test06/menu_before_reset')
 L.retro_debug_zram.restype=C.c_void_p;z=(C.c_ubyte*8192).from_address(L.retro_debug_zram());song=z[0x1c1c]
 run(12,[10]);run(12)
 assert get(0x807f)==0
 defaults=Path('library-read-w3iitn7a/OutRunners_(J).smd').read_bytes()[0x404:0x440]
 assert bytes(ram[(0x8000+i)^1]for i in range(60))==defaults
 assert z[0x1c1c]==song,(song,z[0x1c1c])
 save('test06/menu_after_reset');print('PASS menu X reset, music unchanged',song)
elif phase=='jingle':
 import_scene(1);put(0x81f5,0);put(0x807f,0);put(0x8042,6);put(0x8043,6)
 initial_players=get(0x81ef);L.retro_set_controller_port_device(1,257);buttons2.add(1);run(24,[1]);buttons2.clear();run(12)
 assert get(0x807f)&2
 print('pads',hex(get(0x8081)),hex(get(0x8083)),hex(get(0x81ef)),hex(initial_players),flush=True)
 assert get(0x81ef)==initial_players
 L.retro_debug_zram.restype=C.c_void_p;z=(C.c_ubyte*8192).from_address(L.retro_debug_zram());assert z[0x1c1c]==0x1d
 assert any(bytes(sr)[a+1:a+8:2]==b'OR06' for a in [0,256])
 buttons2.update([0,1,2,3,6,7,8]);run(24);buttons2.clear()
 assert get(0x81ef)==initial_players
 L.retro_debug_call(syms['poll_music_p2'],0)
 assert get(0x8081)&~64==0 and get(0x8083)==0
 print('PASS two-pad Jingle unlock persisted; other P2 controls blocked')
elif phase=='name':
 run(300);put(0xb5da,0xff800c,4);put(0xb616,0,2);put(0xb618,1,2);put(0xb61a,2,2);put(0xb5e8,0x012345,4)
 assert L.retro_debug_call(0x60cf8,0)==0x34e
 assert get(0x800c,3)==0x0b0c0d and get(0x800f,3)==0x012345
 p=bytes(sr)[1:143:2];assert p[:4]==b'OR06';assert p[20:26]==bytes.fromhex('0b0c0d012345')
 print('PASS native name commit persisted ABC and time 012345')
