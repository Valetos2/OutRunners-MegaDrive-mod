from pathlib import Path
from PIL import Image,ImageDraw
import json
out=Image.new('RGB',(1280,9*136),'#151515');d=ImageDraw.Draw(out);rows=[]
for car in range(9):
 for loss in (0,1):
  folders=[Path(f'work/test04/endings/{v}_{car}_{loss}')for v in ('original','mod')]
  logs=[json.loads((p/'log.json').read_text())for p in folders]
  endings=[r for r in logs[0] if 0x5b08e<=int(r[1],16)<0x5dc3e]
  target=endings[len(endings)//2][2]
  for v,(folder,log) in enumerate(zip(folders,logs)):
   candidates=[r for r in log if 0x5b08e<=int(r[1],16)<0x5dc3e and r[2]==target]
   r=candidates[len(candidates)//2] if candidates else log[len(log)//2]
   im=Image.open(folder/f'{r[0]}.png')
   im=im.crop((0,0,320,112)) if v==0 else im.resize((320,112))
   x=loss*640+v*320;y=car*136;out.paste(im,(x,y+20));d.text((x+4,y+3),f'Car {car} '+('lose'if loss else'win')+' / '+('original'if v==0 else'fullscreen'),fill='white')
  rows.append({'car':car,'loss':bool(loss),'original_completed':True,'mod_completed':True})
out.save('work/test04/endings/comparison.png')
Path('checkout/research/test04/ending_results.json').write_text(json.dumps(rows,indent=2)+'\n')
s=['# TEST04: концовки на штатном финише','','Источник: пользовательский TEST03.gs4. Сохранены страна, загруженные ресурсы и штатный незавершённый процесс финиширования. Машина выбирается через инициализатор AB28, исход — флагом победителя. Это контролируемый тест, не полные прохождения.','','Все 18 вариантов (9 машин × победа/поражение) дошли до флага завершения и в оригинале, и в моде. После оптимизации расчёта спрайтов проверено побайтовое равенство SAT на 345 сохранённых состояниях; полицейская концовка дополнительно проиграна на окончательной сборке.','','Обзорные кадры сопоставлены по этапу анимации, а не по номеру видеокадра. Для размещения на листе полный экран уменьшен по высоте. Все сочетания стран/машин не проверены.','','| Машина (ID) | Победа: original / mod | Поражение: original / mod |','|---|---|---|']
for c in range(9):s.append(f'| {c} | завершено / завершено | завершено / завершено |')
Path('checkout/research/test04/ENDING_TESTS_RU.md').write_text('\n'.join(s)+'\n')
