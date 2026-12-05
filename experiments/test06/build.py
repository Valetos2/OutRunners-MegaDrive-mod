from pathlib import Path
import subprocess,struct,hashlib,json
import argparse
parser=argparse.ArgumentParser(description='Assemble OutRunners TEST06; original ROM stays local.')
parser.add_argument('base_rom');parser.add_argument('output');parser.add_argument('--vasm',default='vasmm68k_mot');parser.add_argument('--build-dir',default='build/test06')
args=parser.parse_args()
source_root=Path(__file__).resolve().parent
build_dir=Path(args.build_dir);build_dir.mkdir(parents=True,exist_ok=True)
output=Path(args.output);output.parent.mkdir(parents=True,exist_ok=True)
if output.resolve()==Path(args.base_rom).resolve():raise SystemExit('Choose a separate output file')
base=Path(args.base_rom).read_bytes()
if len(base)!=2097152 or hashlib.sha256(base).hexdigest()!='1879ba5d9497a609c38ba8b0798d2c4f7a52408d9646427cf26107ed4648907d':raise SystemExit('Wrong source ROM size or SHA256')
source=[min(87,y*88//200) if y<200 else 88+y-200 for y in range(224)]
lines=['org $200000','vblank:','cmpi.b #2,$ff827f','bne.s .full','jmp native_vblank','.full:','move.l #$40000010,4(a6)','jsr $b4a0.l','cmpi.w #8,$ff8098','bne.s .prepared','jsr main_update','.prepared:','cmpi.w #4,$ff8098','bne.w setup_frame',
'lea $ffd100,a1','move.w #$96e4,d0','tst.b $ff81f1','bne.s .selected','lea $ffd300,a1','move.w #$96e6,d0','.selected:',
'jsr $510.w','move.w #$9580,4(a6)','move.w d0,4(a6)','move.l #$977f93c0,4(a6)','move.w #$9401,4(a6)','move.l #$78000082,$ff825c','move.l $ff825c,4(a6)','jsr $526.w',
'cmpi.b #1,$ff827f','beq.w palette_p2']
for player in range(2):
 lines += [f'palette_p{player+1}:']
 for addr,src,count in ([(0xc0480000,0xf1d0,12),(0xc07a0000,0xf1e8,3),(0xc0720000,0xf1ee,3),(0xc03c0000,0xf1f4,2)] if not player else [(0xc0480000,0xf0f0,12),(0xc07a0000,0xf108,3),(0xc0720000,0xf10e,3),(0xc01c0000,0xf114,2)]):
  lines += [f'move.l #${addr:08x},4(a6)']+[f'move.w $ffff{src+i*2:04x}.w,(a6)' for i in range(count)]
 lines += ['bra.w palette_done']
lines += ['palette_done:','move.l #$7c000002,4(a6)','move.w #$148,(a6)','move.l #$7c080002,4(a6)','move.w #$148,(a6)',
'move.w #$8174,4(a6)','clr.b $ff8277','setup_frame:',
'lea $ffd100,a1','move.l #table_a,d0','tst.b $ff81f1','bne.s .bank','lea $ffd300,a1','move.l #table_b,d0','.bank:',
'cmpi.b #1,$ff827f','bne.s .p1','addi.l #table_p2_a-table_a,d0','.p1:',
'move.l #$40000010,4(a6)','move.l (a1),d1','cmpi.b #1,$ff827f','bne.s .vs','addi.w #112,d1','swap d1','addi.w #112,d1','swap d1','.vs:','btst #1,$ff8276','beq.s .back_vs','swap d1','move.w 1024(a1),d1','swap d1','.back_vs:','btst #0,$ff8276','beq.s .send_vs','move.w 2048(a1),d1','.send_vs:','move.l d1,(a6)',
'move.w #$4ef9,$ffc800','move.l #hint,$ffc802','moveq #0,d1','move.b $ff8276,d1','andi.w #3,d1','mulu.w #table_flat_a-table_a,d1','add.l d1,d0','move.l d0,$ffc808','move.w #$8a00,4(a6)','tst.b $ff8277','bne.s .off','move.w #$8014,4(a6)','.off:','rts']
lines += ['hint:','movem.l d0/a0,-(sp)','move.w $c00008,d0','lsr.w #8,d0','cmpi.w #223,d0','bcs.s .line','movem.l (sp)+,d0/a0','rte','.line:','lsl.w #2,d0','movea.l $ffc808,a0','movea.l (a0,d0.w),a0','jmp (a0)']
for name in [prefix+n for prefix in ['', 'flat_', 'front_', 'both_'] for n in ['a','b','p2_a','p2_b']]:
 lines += ['table_'+name+':']+[f'dc.l line_{name}_{y}' for y in range(1,224)]
for mode in range(4):
 for name,buf,off in [('a',0xd100,0),('b',0xd300,0),('p2_a',0xd100,112),('p2_b',0xd300,112)]:
  name=['','flat_','front_','both_'][mode]+name
  for y in range(1,224):
   s=source[y];delta=(s+off-y)&65535
   sb=s;db=delta
   if y>=200:s=sb=88;delta=(88+off-y)&65535;db=(88+off-200)&65535
   lines += [f'line_{name}_{y}:','move.l #$40000010,4(a6)']
   if mode&2 and y<200:
    lines += [f'move.w $ffff{(0xd500 if buf==0xd100 else 0xd700)+y*2:04x}.w,d0','nop','nop']
   else:lines += [f'move.w $ffff{buf+s*4:04x}.w,d0',f'addi.w #${delta:04x},d0']
   lines += ['swap d0']
   if mode&1 and y<200:
    lines += [f'move.w $ffff{(0xd900 if buf==0xd100 else 0xdb00)+y*2:04x}.w,d0','nop','nop']
   else:lines += [f'move.w $ffff{buf+sb*4+2:04x}.w,d0',f'addi.w #${db:04x},d0']
   lines += ['move.l d0,(a6)','movem.l (sp)+,d0/a0','rte']
lines += ['hint_end:','movem.l (sp)+,d0/a0','rte']
lines += ['main_update:','lea $fff200,a0','lea $ffc900,a2','lea $fff580,a3','lea $ffd100,a4','move.b $ff81f1,d0','tst.b $ff81f5','beq.s .active_bank','eori.b #1,d0','.active_bank:','tst.b d0','beq.s .copy','lea $fff900,a0','lea $ffcd00,a2','lea $fffc80,a3','lea $ffd300,a4','.copy:',
'cmpi.b #1,$ff827f','bne.s .upper','lea 448(a0),a0','lea 448(a3),a3','.upper:']
for src in dict.fromkeys(source):lines += [f'move.l {src*4}(a0),d0']+['move.l d0,(a2)+']*source.count(src)
for i in range(89):lines += ['move.l (a3)+,(a4)+']
lines += ['rts','sprite_dma:','move.w #$148,$ff8280','move.w #$148,$ff8288','jsr $510.w','jsr original_sat_dma','jmp $526.w']
for name,a,z in [('sat',0xb4e4,0xb508),('p1',0xb508,0xb54c),('p2',0xb54c,0xb590)]:
 lines += ['original_'+name+'_dma:']+[f'dc.w ${int.from_bytes(base[i:i+2],"big"):04x}'for i in range(a,z,2)]+['rts']
lines += ['main_tail:','jsr $d50.w','cmpi.l #$b498,$ff808c','bne.s .done','cmpi.b #2,$ff827f','beq.s .done','tst.b $ff8276','beq.s .done','bsr.w prepare_flat','.done:','jmp $34e.w',
'prepare_flat:','movem.l d0-d2/a0-a2,-(sp)','lea $fff580,a0','lea $ffd500,a1','move.b $ff81f1,d0','tst.b $ff81f5','beq.s .active','eori.b #1,d0','.active:','tst.b d0','beq.s .bank','lea $fffc80,a0','lea $ffd700,a1','.bank:','bsr.w flat_bank','movem.l (sp)+,d0-d2/a0-a2','rts',
'prepare_both:','movem.l d0-d2/a0-a2,-(sp)','lea $fff580,a0','lea $ffd500,a1','bsr.w flat_bank','lea $fffc80,a0','lea $ffd700,a1','bsr.w flat_bank','movem.l (sp)+,d0-d2/a0-a2','rts',
 'flat_bank:','cmpi.b #1,$ff827f','bne.s .player','lea 448(a0),a0','.player:',
'move.l a1,-(sp)','btst #1,$ff8276','beq.s .back','bsr.w flat_rows','.back:','movea.l (sp)+,a1','btst #0,$ff8276','beq.s .done','lea 2(a0),a0','lea 1024(a1),a1','bsr.w flat_rows','.done:','rts',
'flat_rows:','lea flat_lookup_p1,a2','cmpi.b #1,$ff827f','bne.s .player','lea flat_lookup_p2,a2','.player:']
last_src=None
for y in range(200):
 src=source[y]
 if src!=last_src:
  lines += [f'move.w {src*4}(a0),d0','andi.w #$1ff,d0','add.w d0,d0']
  last_src=src
 lines += ['move.w (a2,d0.w),(a1)+','lea 1024(a2),a2']
lines += ['rts']
for player in range(2):
 lines += [f'flat_lookup_p{player+1}:']
 lo=112+player*72;hi=lo+71
 for y in range(200):
  src=source[y];values=[]
  for v in range(512):
   row=(src+player*112+v)&511
   if lo<=row<=hi:row=max(lo,min(hi,row+y-src-56))
   values.append((row-y)&511)
  for i in range(0,512,16):lines += ['dc.w '+','.join(str(v) for v in values[i:i+16])]
for n in ['sprites','extended','views','controls','cheat','sound','bridge_fix','music','sram']:lines += (source_root/f'{n}.asm').read_text().splitlines()
(build_dir/'mod.asm').write_text('\n'.join(l if l.endswith(':') else ' '+l for l in lines)+'\n')
subprocess.run([args.vasm,'-m68000','-Fbin','-quiet','-L',str(build_dir/'mod.lst'),'-o',str(build_dir/'code.bin'),str(build_dir/'mod.asm')],check=True)
syms={}
for l in (build_dir/'mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
b=bytearray(base)+(build_dir/'code.bin').read_bytes()
def jmp(a,name,n=6,op=0x4ef9):b[a:a+n]=struct.pack('>HI',op,syms[name])+b'\x4e\x71'*((n-6)//2)
jmp(0x334,'sram_boot',10,0x4eb9)
for a,name in [(0xa4b0,'sram_car'),(0x649d6,'sram_car'),(0xaeda,'sram_song')]:jmp(a,name,6,0x4eb9)
jmp(0x60d2c,'sram_name',8)
jmp(0x360,'main_tail',8)
jmp(0x352,'control_hook',8,0x4eb9)
jmp(0xaaf6,'race_init',8,0x4eb9)
jmp(0xb498,'vblank',8)
jmp(0xb4e4,'stage_sprite_dma',8)
jmp(0xb508,'stage_p1_dma',8)
jmp(0xb54c,'stage_p2_dma',8)
jmp(0xb59c,'native_scroll',8)
jmp(0x994,'sprite_select',8,0x4eb9)
jmp(0x9ba,'sprite_y',6,0x4eb9)
jmp(0xa00,'sprite_y_second',6,0x4eb9)
b[0x9de:0x9e6]=struct.pack('>HI',0x4eb9,syms['sprite_second'])+bytes.fromhex('673e')
b[0x892:0x894]=bytes.fromhex('4e75')
for a,name,n in [(0xf3aa,'timer_hook',10),(0x10aac,'collision_hook',8),(0x10b82,'special_hook',6),(0xfa30,'rival_hook',8),(0xf0b4,'friction_hook',8),(0xf0de,'edge_hook',8),(0x1024e,'bridge_clip',16),(0x440,'sound440',10),(0x470,'sound470',10),(0x1972,'checkpoint_sound',10)]:jmp(a,name,n)
for a,name,n in [(0x10b22,'collision_sound',16),(0x10b48,'collision_sound',16),(0x10b6e,'hard_collision_sound',16),(0x10b96,'special_collision_sound',24),(0xfb1e,'rival_sound',16)]:jmp(a,name,n,0x4eb9)
jmp(0xafce,'music_select',6,0x4eb9)
# Remove only the title-in-progress gates; preserve eligibility and button edges.
b[0xaf94:0xaf9c]=bytes.fromhex('4e71')*4
b[0xaf72:0xaf7a]=bytes.fromhex('4e71')*4
for a,name in [(0xebaa,'engine_p1'),(0xed08,'engine_p1'),(0xed7e,'engine_p2'),(0xeedc,'engine_p2')]:jmp(a,name,8,0x4eb9)
if len(b)%2:b+=b'\0'
assert len(b)<0x300000
b[0x1b0:0x1bc]=b'RA'+bytes.fromhex('f82000300001003001ff')
b[0x1a4:0x1a8]=struct.pack('>I',len(b)-1)
b[0x18e:0x190]=struct.pack('>H',sum(struct.unpack('>'+str((len(b)-512)//2)+'H',b[512:]))&65535)
output.write_bytes(b)
print(len(b),hashlib.sha256(b).hexdigest())
