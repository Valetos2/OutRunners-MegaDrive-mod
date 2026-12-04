from run import *
L.retro_set_controller_port_device(0,1)
restore('race')
run(12,[0,1,8]);run(12)
assert ram[0x827d^1]==0
run(12,[3]);run(12)
assert ram[0x81f5^1]&1
run(12,[0,1]);run(12)
assert ram[0x827d^1]==0
print('PASS: outside pause and incomplete chords do not activate')
L.retro_debug_trace_start();run(12)
L.retro_debug_trace.restype=C.c_void_p
p=L.retro_debug_trace();n=L.retro_debug_trace_count();t=np.frombuffer(C.string_at(p,n*12),dtype=np.uint32).reshape(-1,3)
print('VBlank return lines:',[round(int(b)/3420,2) for a,b,c in t if a==0x398])
