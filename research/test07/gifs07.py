from helpers07 import *
import json,time,struct
out=Path('work/test07/gifs');out.mkdir(exist_ok=True)
report=json.loads((out/'report.json').read_text()) if os.environ.get('ONLY_SPLIT') else []
for car in range(9):
 for loss in range(2):
  for view in ['full','split']:
   if os.environ.get('ONLY_SPLIT') and view!='split':continue
   name=f'car{car}_{"loss" if loss else "win"}_{view}'
   import_scene(4);put(0x81f5,0);put(0x8080,0);put(0x8082,0)
   old=bytes(ram[0x8980:0x8998]);put(0x8152,car)
   assert L.retro_debug_call(0xab28,0x8980)==0x34e
   ram[0x8980:0x8998]=old
   # AB28 updates target colours; an in-race car replacement also needs
   # current palette/CRAM, normally initialized by the race-start fade.
   for off in range(0,12,2):
    value=get(0x8786+off,2);put(0xf046+off,value,2)
    L.retro_debug_cram_write(3+off//2,value)
   L.retro_debug_resume_loop()
   if view=='split':
    run(32)
    for _ in range(5):
     run(16,[10]);run(16)
     if get(0x827f)==2:break
    assert get(0x827f)==2,('view did not switch',car,loss)
   else:assert get(0x827f)==0
   started=None;frames=[];dur=[];applied=False
   for i in range(20000):
    p=get(0x8980,4)
    if p==0x1644:put(0x81f6,(get(0x81f6)&254)|loss);applied=True
    run(1,[0]);p=get(0x8980,4)
    if started is None and 0x5b08e<=p<0x5dc3e:started=i
    if started is not None:
     if (i-started)%4==0:
      im=Image.fromarray(__import__('run').frame.copy())
      if frames and im.tobytes()==frames[-1].tobytes():dur[-1]+=67
      else:frames.append(im);dur.append(67)
     if get(0x81f6)&8:break
   assert started is not None and applied and get(0x81f6)&8,(name,i,hex(p),hex(get(0x81f6)))
   frames[0].save(out/(name+'.gif'),save_all=True,append_images=frames[1:],duration=dur,loop=0)
   row={'name':name,'start':started,'end':i,'frames':len(frames),'car':car,'loss':loss,'view':view};report=[r for r in report if r['name']!=name];report.append(row);(out/'report.json').write_text(json.dumps(report,indent=2));print(row,flush=True)
