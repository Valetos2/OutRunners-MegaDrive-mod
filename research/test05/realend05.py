from helpers04 import *
import json
for l in Path('work/test05/mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass

variant=sys.argv[2];car=int(sys.argv[3]);loss=int(sys.argv[4])
import_scene(4,variant=='original')
print('initial',hex(get(0x8980,4)),hex(get(0x81f6)),hex(get(0x81ff)),flush=True)
# Preserve native finish progress and track resource state; only initialize car.
old=bytes(ram[0x8980:0x8998]);put(0x8152,car)
assert L.retro_debug_call(0xab28,0x8980)==0x34e
ram[0x8980:0x8998]=old
put(0x8276,1)
put(0x81f6,(get(0x81f6)&254)|loss);put(0x81f5,0)
L.retro_debug_resume_loop()
out=Path(f'work/test05/endings/{variant}_{car}_{loss}');out.mkdir(parents=True,exist_ok=True)
log=[];started=False
for i in range(5000):
 run(1,[0]);f=get(0x8980,4)
 if 0x5b08e<=f<0x5dc3e:started=True
 if i%300==0:
  save(str(out.relative_to('work')/str(i)))
  log.append([i,hex(f),get(0x8984,2),get(0x81f6),get(0x899c,4),get(0x89e0,4)])
 if started and get(0x81f6)&8:
  print('complete',variant,car,loss,i,flush=True);break
else:raise AssertionError(('INCOMPLETE',car,loss))
(out/'log.json').write_text(json.dumps(log));save(str(out.relative_to('work')/'last'))
