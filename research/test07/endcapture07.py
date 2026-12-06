from helpers07 import *
import json
view=sys.argv[2];scene=int(sys.argv[3]) if len(sys.argv)>3 else 4
import_scene(scene);put(0x81f5,0);put(0x8080,0);put(0x8082,0)
if view=='split':run(8,[10]);run(8)
log=[];start=None;frames=[];last=None
for i in range(25000):
 run(1,[0]+([2] if view=='p2' else []))
 p=get(0x8980,4);p2=get(0x8a00,4)
 if start is None and (0x5b08e<=p<0x60822 or 0x5b08e<=p2<0x60822):start=i;print('start',i,hex(p),hex(p2),flush=True)
 if start is not None:
  t=i-start
  if t%80==0:
   save(f'test07/anim{scene}_{view}_{t}');objs=[]
   for a in range(0x8980,0x9d40,64):
    if get(a,4) and (get(a+28,4) or get(a+32,4)):objs.append([hex(a),hex(get(a,4)),hex(get(a+28,4)),hex(get(a+32,4)),get(a+40,2),get(a+42,2),get(a+8,2)])
   log.append([t,hex(get(0x81f6)),objs])
  if t%4==0:frames.append(Image.fromarray(__import__('run').frame.copy()))
  if t>=3200:break
assert start is not None
Path(f'work/test07/anim{scene}_{view}.json').write_text(json.dumps(log))
frames[0].save(f'work/test07/anim{scene}_{view}.gif',save_all=True,append_images=frames[1:],duration=67,loop=0)
print('done',i,flush=True)
