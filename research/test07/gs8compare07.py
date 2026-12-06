from helpers07 import *
import json
orig='TEST' not in sys.argv[1];kind='original' if orig else 'mod';L.retro_debug_lines.restype=C.c_void_p
if orig:
 restore('originalrace');hint=bytes(ram[0xc800:0xeb80]);b=Path('upload/OutRunners_Fullscreen_TEST06.gs8').read_bytes();L.retro_debug_gst(C.create_string_buffer(b),len(b));ram[0xc800:0xeb80]=hint;put(0x8280,0xd8,2);put(0x8288,0xd8,2);L.retro_debug_resume_loop()
else:
 import_scene(8);run(32);run(24,[10]);run(24);assert get(0x827f)==2
put(0x81f5,0);put(0x8080,0);put(0x8082,0);log=[];last=None
for i in range(1000):
 run(1,[0]);a=np.frombuffer(C.string_at(L.retro_debug_lines(),4096),dtype=np.uint32).reshape(256,4)
 # native road/background parameters, independent of changed frame cadence
 vals=[get(0xac18,2),get(0xac22,2),get(0xac32,2),get(0xac34,2),int(a[120,2]),int(a[120,3]),hex(get(0x8a00,4))]
 if vals!=last:log.append([i,vals]);last=vals
 if i%100==0:save(f'test07/gs8_{kind}_{i}')
Path(f'work/test07/gs8_{kind}_scroll.json').write_text(json.dumps(log))
