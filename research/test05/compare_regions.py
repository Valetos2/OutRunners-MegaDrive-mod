"""Compare supplied linear Japanese and American ROMs; publish no ROM bytes."""
from pathlib import Path
import hashlib,json,sys
j,u=(Path(p).read_bytes() for p in sys.argv[1:3])
a=0x67a04
runs=[];start=None
for i in range(a,min(len(j),len(u))):
 if j[i]!=u[i] and start is None:start=i
 if j[i]==u[i] and start is not None:runs.append([hex(start),hex(i),i-start]);start=None
if start is not None:runs.append([hex(start),hex(len(j)),len(j)-start])
def word(b):return ''.join(chr(x-0xb+65) if 0xb<=x<=0x24 else ' ' for x in b).strip()
print(json.dumps({'sha256':[hashlib.sha256(b).hexdigest() for b in [j,u]],'sizes':[len(j),len(u)],'equal_bytes_at_same_offset':sum(x==y for x,y in zip(j,u)), 'large_common_region_start':hex(a),'large_common_region_length':len(j)-a,'different_bytes_in_common_region':sum(x!=y for x,y in zip(j[a:],u[a:])),'different_runs':runs,'finish_text':[word(b[0xf007b:0xf0081])for b in [j,u]]},indent=2))
