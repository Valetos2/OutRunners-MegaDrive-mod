"""Model 2 v3-L, 5 px modules. Use the existing menu font at runtime."""
from pathlib import Path
import struct
url='https://valetos2.github.io/outrunners-atlas'
title='OUTRUNNERS INTERACTIVE ATLAS'

def layout():
 # Native tile number, left bearing and ink width. The font has no slash.
 metrics={c:(11+i,1,7) for i,c in enumerate('ABCDEFGHIJKLMNOPQRSTUVWXYZ')}
 for c in 'EFJKLNZ':metrics[c]=(metrics[c][0],1,6)
 metrics.update({'I':(19,3,2),'T':(30,2,6),'2':(3,1,6),
                 ':':(39,2,1),'.':(40,2,1),'-':(41,2,5),'/':(0x240,1,6)})
 letters=[metrics[c] for c in url.upper()]
 width=sum(w+1 for _,_,w in letters)-1
 assert width<=304
 x=(320-width)//2
 entries=[]
 for tile,left,w in letters:
  dest,shift=divmod(x-left,8)
  entries.extend([tile*32,dest*64,shift*4])
  x+=w+1
 return entries

def screen():
 matrix=Path(__file__).with_name('atlas.txt').read_text().splitlines()
 assert len(matrix)==29 and all(len(r)==29 and set(r)<=set('01') for r in matrix)
 pixels=[bytearray(320) for _ in range(224)]
 for y,row in enumerate(matrix):
  for x,c in enumerate(row):
   if c=='1':
    for k in range(5):pixels[39+y*5+k][87+x*5:92+x*5]=b'\x02'*5
 slash=bytes.fromhex('00000000 00000220 00002200 00022000 00220000 02200000 02000000 00000000')
 ids={bytes(32):0,slash:0x240}
 grid=[]
 for y in range(28):
  for x in range(64):
   if y==2 and 6<=x<6+len(title):
    c=title[x-6]
    grid.append(ord(c)-54 if c!=' ' else 0)
    continue
   if y in (24,25) and x<40:
    grid.append(0x380+x*2+y-24)
    continue
   tile=bytes((row[k]<<4)|row[k+1] for row in pixels[y*8:y*8+8] for k in range(x*8,x*8+8,2)) if x<40 else bytes(32)
   grid.append(ids.setdefault(tile,0x23f+len(ids)))
 patterns=b''.join(list(ids)[1:])
 assert len(patterns)<=0x2800
 return patterns,struct.pack('>1792H',*grid)
