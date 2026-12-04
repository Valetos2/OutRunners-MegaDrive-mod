from run import *
import struct,json
restore('race');L.retro_set_controller_port_device(0,1)
def word(a):return struct.unpack('<h',bytes(ram[a:a+2]))[0]
def long(a):return ((word(a)&65535)<<16)|(word(a+2)&65535)
log=[]
for i in range(6000):
 x=word(0xa9d2);keys=[0]
 if x<-15:keys+=[7]
 if x>15:keys+=[6]
 run(2,keys)
 if i%150==0:
  save('auto'+str(i//150));log.append({'frame':i*2,'x':x,'p1':long(0xa9c0),'p2':long(0xabc0),'main':hex(long(0x809a)),'speed':word(0x815e)})
Path('work/auto_log.json').write_text(json.dumps(log,indent=2));state('autoend')
