from run import *
def get(a):return ram[a^1]
def put(a,v):ram[a^1]=v
region=sys.argv[2];run(600);save('test06/region_'+region)
if region=='us_wrong':print('wrong-region screen saved');raise SystemExit
for a in [0x807f,0x81f0,0x81f5]:put(a,0)
# Actual native cheat success path.
L.retro_debug_call(0x93dc if region=='us' else 0xa4a8,0)
print(region,'cheat flag',get(0x807f));assert get(0x807f)==(0 if region=='us' else 1)
put(0x807f,0);put(0x8042,6);put(0x8043,6);put(0x8080,64);put(0x8081,64)
L.retro_debug_call(0x9dc6 if region=='us' else 0xae98,0)
L.retro_debug_zram.restype=C.c_void_p;z=(C.c_ubyte*8192).from_address(L.retro_debug_zram())
print(region,'Jingle flag',get(0x807f),'pending command',z[0x1c00]);assert get(0x807f)&2
L.retro_debug_resume_loop();run(24);print(region,'playing command',z[0x1c1c]);assert z[0x1c1c]==0x1d
