from helpers07 import *
import wave,json
scene=int(sys.argv[2]);orig='TEST' not in sys.argv[1];variant='original' if orig else 'mod'
if orig:
 restore('originalrace');hint=bytes(ram[0xc800:0xeb80]);b=Path(f'upload/OutRunners_Fullscreen_TEST06.gs{scene}').read_bytes();assert L.retro_debug_gst(C.create_string_buffer(b),len(b));ram[0xc800:0xeb80]=hint;put(0x8280,0xd8,2);put(0x8288,0xd8,2);L.retro_debug_resume_loop()
else:import_scene(scene);b=Path(f'upload/OutRunners_Fullscreen_TEST06.gs{scene}').read_bytes()
assert L.retro_debug_gst_audio(C.create_string_buffer(b),len(b));put(0x81f5,0);put(0x8080,0);put(0x8082,0)
L.retro_debug_dac.restype=C.c_void_p;L.retro_debug_dac_reset();dac_counts=[]
L.retro_debug_trace.restype=C.c_void_p;sounds=[]
chunks=[]
def audio(p,n):chunks.append(C.string_at(p,n*4));return n
cb=BATCH(audio);L.retro_set_audio_sample_batch(cb)
L.retro_debug_zram.restype=C.c_void_p;z=(C.c_ubyte*8192).from_address(L.retro_debug_zram());last=None;events=[]
for i in range(2400):
 L.retro_debug_sound_trace_start();run(1,[0]);n=L.retro_debug_trace_count();ss=np.frombuffer(C.string_at(L.retro_debug_trace(),n*12),dtype=np.uint32).reshape(-1,3);sounds.extend([[i]+[int(x) for x in row] for row in ss]);dac_counts.append(L.retro_debug_dac_count());now=bytes(z[0x1c00:0x1c20])
 # report command/current song and sample channel metadata, not waveform identity
 vals=(now[0],now[1],now[2],now[0x19],now[0x1c])
 if vals!=last:events.append([i,list(vals)]);last=vals
with wave.open(f'work/test07/audio{scene}_{variant}.wav','wb') as w:w.setparams((2,2,44100,0,'NONE','not compressed'));w.writeframes(b''.join(chunks))
Path(f'work/test07/audio{scene}_{variant}.json').write_text(json.dumps(events))
print(scene,variant,len(chunks),events[:15],flush=True)

Path(f'work/test07/dac{scene}_{variant}.bin').write_bytes(C.string_at(L.retro_debug_dac(),L.retro_debug_dac_count()))
Path(f'work/test07/dac{scene}_{variant}.json').write_text(json.dumps(dac_counts))

Path(f'work/test07/sounds{scene}_{variant}.json').write_text(json.dumps(sounds))
