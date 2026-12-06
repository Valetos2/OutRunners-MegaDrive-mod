from helpers07 import *
import binascii,json
phase=sys.argv[2];n=L.retro_get_memory_size(0);assert n>=512,n
sr=(C.c_ubyte*n).from_address(L.retro_get_memory_data(0))
if phase!='save':
 data=Path(f'work/test07/sram_{phase}.bin').read_bytes();sr[:]=data
run(300)
expected=bytes([0xb+(i%26) if i%6<3 else (i*3)&255 for i in range(60)])
if phase=='save':
 assert get(0x807f)==0
 for i,v in enumerate(expected):put(0x8000+i,v)
 put(0x807f,3)
 assert L.retro_debug_call(syms['sram_save'],0)==0x34e
 a=bytes(sr);Path('work/test07/sram_load.bin').write_bytes(a)
 assert b'O\x00R' not in a # raw bytes are spaced by the odd bus, unused bytes FF
 print('SRAM bytes',a[:20].hex())
 put(0x8000,0x24);put(0x807f,1)
 L.retro_debug_call(syms['sram_save'],0)
 second=bytes(sr);Path('work/test07/sram_latest.bin').write_bytes(second)
 for base in [0,256]:
  p=second[base+1:base+143:2]
  assert p[:4]==b'OR06',p[:8]
  assert binascii.crc_hqx(p[4:69],0xffff)==int.from_bytes(p[69:71],'big')
 damaged=bytearray(second);damaged[256+17]^=1;Path('work/test07/sram_corrupt.bin').write_bytes(damaged)
 damaged[:4]=bytes(4);Path('work/test07/sram_invalid.bin').write_bytes(damaged)
 L.retro_debug_call(syms['sram_reset'],0);Path('work/test07/sram_reset.bin').write_bytes(bytes(sr))
 print('PASS two valid slots, CRC, reset written')
else:
 got=bytes(ram[(0x8000+i)^1]for i in range(60))
 if phase in ['load','corrupt']:assert got==expected and get(0x807f)==3,(phase,get(0x807f),got.hex())
 elif phase=='latest':assert got==bytes([0x24])+expected[1:] and get(0x807f)==1
 else:
  defaults=Path('library-read-w3iitn7a/OutRunners_(J).smd').read_bytes()[0x404:0x440]
  assert got==defaults and get(0x807f)==0,(phase,get(0x807f),got.hex())
 print('PASS cold boot',phase)
