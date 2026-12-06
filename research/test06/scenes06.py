from helpers06 import *
i=int(sys.argv[2]);import_scene(i);put(0x81f5,0)
for n in range(120):
 run(1,[0,6 if n%60<30 else 7])
 if n<12 or n%12==0:save(f'test06/scene{i}_{n}')
print('done')
