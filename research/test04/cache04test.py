from run import *
import json,hashlib
restore('race');result={}
paths=sorted(Path('work/test04/endings').glob('mod_*/*.ram'))+sorted(Path('work/test04').glob('test04_gs*_paused.ram'))
for p in paths:
 b=p.read_bytes();ram[:]=bytes(x for t in zip(b[1::2],b[::2])for x in t)
 assert L.retro_debug_call(0x8e4,0)==0x34e
 sat=bytes(ram[0x8280:0x8500]);result[str(p)]=hashlib.sha256(sat).hexdigest()
Path(sys.argv[2]).write_text(json.dumps(result));print('sprite tables checked',len(result))
