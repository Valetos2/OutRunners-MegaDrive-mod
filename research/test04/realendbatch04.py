import subprocess
for car in range(9):
 for loss in range(2):
  for v,rom in [('original','library-read-w3iitn7a/OutRunners_(J).smd'),('mod','work/OutRunners_Fullscreen_TEST04.bin')]:
   p=subprocess.run(['python3','work/realend04.py',rom,v,str(car),str(loss)],capture_output=True,text=True,check=True)
   print(p.stdout.strip().splitlines()[-1],flush=True)
