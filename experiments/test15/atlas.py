"""Generate the atlas screen for H40 without copying game glyphs."""
from pathlib import Path
import struct
url='https://valetos2.github.io/outrunners-atlas'
title='OUTRUNNERS INTERACTIVE ATLAS'
# Lower case and URL punctuation, absent from the game's uppercase menu font.
glyphs={
 'h':[24,24,30,27,27,27,27], 't':[8,12,31,12,12,13,6],
 'p':[0,0,30,27,27,30,24,24], 's':[0,0,15,24,14,3,30],
 ':':[0,12,12,0,12,12,0], '/':[1,3,6,12,24,16,16],
 'v':[0,0,27,27,27,14,4], 'a':[0,0,14,3,15,27,15],
 'l':[12,12,12,12,12,12,6], 'e':[0,0,14,27,31,24,15],
 'o':[0,0,14,27,27,27,14], '2':[14,27,3,6,12,24,31],
 '.':[0,0,0,0,0,12,12], 'g':[0,0,15,27,27,15,3,30],
 'i':[12,0,12,12,12,12,12], 'u':[0,0,27,27,27,27,15],
 'b':[24,24,30,27,27,27,30], 'r':[0,0,22,27,24,24,24],
 'n':[0,0,30,27,27,27,27], '-':[0,0,0,0,31,0,0]}
def screen():
 # QR Model 2 v3-L, 43-byte payload. Regenerate using qrcode with border=0.
 matrix=Path(__file__).with_name('atlas.txt').read_text().splitlines()
 assert len(matrix)==29 and all(len(r)==29 and set(r)<=set('01') for r in matrix)
 pixels=[bytearray(320) for _ in range(224)]
 for y,row in enumerate(matrix):
  for x,c in enumerate(row):
   if c=='1':
    for k in range(5):pixels[39+y*5+k][87+x*5:92+x*5]=b'\x02'*5
 for i,c in enumerate(url):
  for j,bits in enumerate(glyphs[c]):
   for x in range(5):
    if bits & (16>>x):pixels[205+j][(320-len(url)*6)//2+i*6+x]=2
 ids={bytes(32):0}
 grid=[]
 for y in range(28):
  for x in range(64):
   if y==1 and 6<=x<6+len(title):
    c=title[x-6]
    grid.append(ord(c)-54 if c!=' ' else 0)
    continue
   tile=bytes((row[k]<<4)|row[k+1] for row in pixels[y*8:y*8+8] for k in range(x*8,x*8+8,2)) if x<40 else bytes(32)
   grid.append(ids.setdefault(tile,255+len(ids)))
 patterns=b''.join(list(ids)[1:])
 assert len(patterns)<0x8000
 return patterns,struct.pack('>1792H',*grid)
