#!/usr/bin/env python3
"""Rebuild TEST01 from the exact Japanese base ROM. Python 3, no dependencies."""
import hashlib,json,sys
from pathlib import Path
if len(sys.argv)!=3:
    raise SystemExit('Usage: python build_rom.py original.smd output.bin')
m=json.loads(Path(__file__).with_name('patches.json').read_text())
b=bytearray(Path(sys.argv[1]).read_bytes())
if len(b)!=m['base_size'] or hashlib.sha256(b).hexdigest()!=m['base_sha256']:
    raise SystemExit('Wrong source ROM: size or SHA256 mismatch')
if Path(sys.argv[1]).resolve()==Path(sys.argv[2]).resolve():
    raise SystemExit('Choose a separate output file')
b.extend(bytes(m['output_size']-len(b)))
for p in m['patches']:
    data=bytes.fromhex(p['data']); b[p['offset']:p['offset']+len(data)]=data
assert hashlib.sha256(b).hexdigest()==m['output_sha256']
Path(sys.argv[2]).write_bytes(b)
print('Built and verified:', sys.argv[2])
