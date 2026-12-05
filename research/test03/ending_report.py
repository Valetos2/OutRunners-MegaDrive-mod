from pathlib import Path
import json
from PIL import Image,ImageDraw
rows=[]
canvas=Image.new('RGB',(640,9*260),'#181818');d=ImageDraw.Draw(canvas)
for car in range(9):
 for loss in range(2):
  row={'car_id':car,'outcome':'loss' if loss else 'win'}
  for v in ['original','mod']:
   folder=Path(f'work/endings/{v}_{car}_{loss}');log=json.loads((folder/'log.json').read_text())
   assert log[-1][4]&8,(car,loss,v)
   row[v+'_frames']=len(log)
   row[v+'_complete']=True
   f=180 if (folder/'180.png').exists() else 120
   im=Image.open(folder/f'{f}.png').crop((0,0 if v=='original' else 96,320,112 if v=='original' else 208))
   x=loss*320;y=car*260+(0 if v=='original' else 130)
   canvas.paste(im,(x,y+18));d.text((x+4,y+2),f'Car {car} '+row['outcome']+' / '+v,fill='white')
  rows.append(row)
canvas.save('work/endings/comparison.png')
Path('work/endings/results.json').write_text(json.dumps(rows,indent=2)+'\n')
s=['# Car-ending regression results','', 'All 18 outcomes completed in both ROMs (36 runs).','', 'Each car is initialized with native AB28, then enters native post-braking transition 153C.','The donor track is kept. This isolates car animations; it is not a country-finish scene test.', 'Captured emulator frame counts differ because rendering workload differs. Screenshots at equal frame numbers may show different animation phases.','', '| Car ID | Result | Original frames | TEST03 frames | Completed both |','|---|---|---:|---:|---|']
for r in rows:s.append(f"| {r['car_id']} | {r['outcome']} | {r['original_frames']} | {r['mod_frames']} | yes |")
s+=['','Composite P1 ending mappings are both visible and receive the same +96-pixel Y translation.', 'Original offscreen sentinels 0..3 stay offscreen. Car physics and original animation code are unchanged.','Remaining review: real country finishes, unusual sprite overlap, every palette transition and real hardware.']
Path('work/endings/RESULTS.md').write_text('\n'.join(s)+'\n')
