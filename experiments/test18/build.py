from pathlib import Path
import subprocess,struct,hashlib,json
import argparse
parser=argparse.ArgumentParser(description='Assemble OutRunners TEST18; original ROM stays local.')
parser.add_argument('base_rom');parser.add_argument('output');parser.add_argument('--vasm',default='vasmm68k_mot');parser.add_argument('--build-dir',default='build/test18')
args=parser.parse_args()
source_root=Path(__file__).resolve().parent
build_dir=Path(args.build_dir);build_dir.mkdir(parents=True,exist_ok=True)
output=Path(args.output);output.parent.mkdir(parents=True,exist_ok=True)
if output.resolve()==Path(args.base_rom).resolve():raise SystemExit('Choose a separate output file')
base=Path(args.base_rom).read_bytes()
if len(base)!=2097152 or hashlib.sha256(base).hexdigest()!='1879ba5d9497a609c38ba8b0798d2c4f7a52408d9646427cf26107ed4648907d':raise SystemExit('Wrong source ROM size or SHA256')
source=[min(87,y*88//200) if y<200 else 88+y-200 for y in range(224)]
lines=['org $200000','vblank:','cmpi.b #2,$ff827f','bne.s .full','jmp native_vblank','.full:','move.l #$40000010,4(a6)','cmpi.w #4,$ffff8098.w','bne.s .ready','tst.b $ffff826f.w','beq.s .ready','addq.w #4,$ffff8098.w','bra.w setup_frame','.ready:','jsr full_dispatch','cmpi.w #4,$ff8098','bne.w setup_frame','jsr main_update',
'lea $ffd100,a1','move.w #$96e4,d0','tst.b $ff81f1','bne.s .selected','lea $ffd300,a1','move.w #$96e6,d0','.selected:',
'jsr $510.w','move.w #$9580,4(a6)','move.w d0,4(a6)','move.l #$977f93c0,4(a6)','move.w #$9401,4(a6)','move.l #$78000082,$ff825c','move.l $ff825c,4(a6)','jsr $526.w',
'cmpi.b #1,$ff827f','beq.w palette_p2']
for player in range(2):
 lines += [f'palette_p{player+1}:']
 for addr,src,count in ([(0xc0480000,0xf1d0,12),(0xc07a0000,0xf1e8,3),(0xc0720000,0xf1ee,3),(0xc03c0000,0xf1f4,2),(0xc01c0000,0xf114,2)] if not player else [(0xc0480000,0xf0f0,12),(0xc07a0000,0xf108,3),(0xc0720000,0xf10e,3),(0xc01c0000,0xf114,2),(0xc03c0000,0xf1f4,2)]):
  # Four paired CRAM writes per camera keep the large HINT tables at TEST12 offsets.
  pairs = 2 if count == 12 else int(count == 2)
  lines += [f'move.l #${addr:08x},4(a6)']
  lines += [f'move.l $ffff{src+i*4:04x}.w,(a6)' for i in range(pairs)]
  lines += [f'move.w $ffff{src+i*2:04x}.w,(a6)' for i in range(pairs*2,count)]
 lines += ['bra.w palette_done']
lines += ['palette_done:','move.l #$7c000002,4(a6)','move.w #$148,(a6)','move.l #$7c080002,4(a6)','move.w #$148,(a6)',
'move.w #$8174,4(a6)','clr.b $ff8277','setup_frame:',
'jsr setup_bounds',
'lea $fff580,a1','lea $ffd500,a0','move.l #table_a,d0','tst.b $ff81f1','bne.s .bank','lea $fffc80,a1','lea $ffd700,a0','move.l #table_b,d0','.bank:',
'cmpi.b #1,$ff827f','bne.s .p1','addi.l #table_p2_a-table_a,d0','lea 448(a1),a1','.p1:',
# Plane A on the start straight is the moving START board. Its native
# row numbers overlap the scenery range. Do not translate it as a hill.
'jsr choose_mode',
'move.l #$40000010,4(a6)','move.l (a1),d1','cmpi.b #1,$ff827f','bne.s .vs','addi.w #112,d1','swap d1','addi.w #112,d1','swap d1','.vs:','move.l d0,-(sp)','moveq #0,d0','move.b $ff827f,d0','lsl.w #2,d0','lea initial_lookup,a0','movea.l (a0,d0.w),a0','btst #1,$ffffc828.w','beq.s .back_vs','swap d1','move.w d1,d0','andi.w #$1ff,d0','add.w d0,d0','move.w (a0,d0.w),d1','swap d1','.back_vs:','btst #0,$ff8276','beq.s .send_vs','move.w d1,d0','andi.w #$1ff,d0','add.w d0,d0','move.w (a0,d0.w),d1','.send_vs:','move.l d1,(a6)',
'move.l (sp)+,d0',
'move.w #$4ef9,$ffc800','move.l #hint,$ffc802','moveq #0,d1','move.b $ffffc828.w,d1','andi.w #3,d1','mulu.w #table_flat_a-table_a,d1','add.l d1,d0','move.l d0,$ffc808','move.w #$8a00,4(a6)','tst.b $ff8277','bne.s .off','move.w #$8014,4(a6)','.off:','rts']
lines += ['dcb.b $2002be-*,0','hint:','movem.l d0/a0,-(sp)','moveq #0,d0','move.b $c00008,d0','add.w d0,d0','add.w d0,d0','movea.l $ffffc808.w,a0','movea.l (a0,d0.w),a0','jmp (a0)']
for name in [prefix+n for prefix in ['', 'flat_', 'front_', 'both_'] for n in ['a','b','p2_a','p2_b']]:
 lines += ['table_'+name+':']+[f'dc.l line_{name}_{y}' for y in range(1,224)]+['dc.l hint_end']*33
lines += ['initial_lookup:','dc.l lookup_init_p1,lookup_init_p2']
for player in range(2):
 lines += [f'lookup_init_p{player+1}:']
 lo=112+player*72;hi=lo+71
 values=[max(lo,min(hi,v-56)) if lo<=v<=hi else v for v in range(512)]
 for i in range(0,512,16):lines += ['dc.w '+','.join(map(str,values[i:i+16]))]
for y in range(1,224):
 for player in range(2):
  off=player*112
  lut=f'lookup_p{player+1}_{y}'
  for bank,buf in [('a',0xf580),('b',0xfc80)]:
   for mode,prefix in enumerate(['','flat_','front_','both_']):
    name=prefix+('p2_' if player else '')+bank
    src=source[y];sa=sb=src;da=db=(src+off-y)&65535
    if y>=200:sa=sb=88;da=(88+off-y)&65535;db=(88+off-200)&65535
    lines += [f'line_{name}_{y}:'] + ([f'lea {lut}(pc),a0'] if y<200 else ['nop','nop']) + ['move.l #$40000010,4(a6)']
    for plane,ss,dd,bit in [(0,sa,da,2),(1,sb,db,1)]:
     lines += [f'move.w $ffff{buf+(ss+off)*4+plane*2:04x}.w,d0']
     if mode&bit and y<200:
      lines += ['andi.w #$1ff,d0','add.w d0,d0','move.w (a0,d0.w),d0']
      if y>100:
       bound=0xc820+player*4+plane*2
       lines += [f'bpl.s .raw{plane}','andi.w #$1ff,d0',f'cmp.w $ffff{bound:04x}.w,d0',f'bls.s .clamp{plane}',f'move.w $ffff{bound:04x}.w,d0',f'.clamp{plane}:',f'subi.w #{y},d0',f'.raw{plane}:']
     else:
      lines += [f'addi.w #${dd:04x},d0']
     if plane==0:lines+=['swap d0']
    lines += ['move.l d0,(a6)','movem.l (sp)+,d0/a0','rte']
  if y<200:
   lines += [lut+':'];lo=112+player*72;hi=lo+71;values=[]
   for v in range(512):
    row=(source[y]+off+v)&511
    if lo<=row<=hi:row=max(lo,min(hi,row+y-source[y]-56))
    values.append((row|0x8000) if y>100 and lo<=((source[y]+off+v)&511)<=hi else ((row-y)&511))
   for i in range(0,512,16):lines += ['dc.w '+','.join(map(str,values[i:i+16]))]
lines += ['hint_end:','movem.l (sp)+,d0/a0','rte']
lines += ['choose_mode:','move.b $ffff8276.w,d1','lea $ffffa990.w,a0','tst.b $ffff827f.w','beq.s .route','lea $ffffab90.w,a0','.route:','cmpi.l #$3fe8a,$3c(a0)','bne.s .scenery','cmpi.l #$12744,$14(a0)','bne.s .scenery','andi.b #1,d1','.scenery:','move.b d1,$ffffc828.w',
'rts']
lines += ['setup_bounds:','move.w $ffaa26,d0','addi.w #111,d0','move.w d0,$ffc820','move.w $ffaa36,d0','addi.w #111,d0','move.w d0,$ffc822','move.w $ffac26,d0','addi.w #183,d0','move.w d0,$ffc824','move.w $ffac36,d0','addi.w #183,d0','move.w d0,$ffc826',
'rts']
lines += ['main_update:','lea $fff200,a0','lea $ffc900,a2','lea $fff580,a3','lea $ffd100,a4','tst.b $ff81f1','bne.s .copy','lea $fff900,a0','lea $ffcd00,a2','lea $fffc80,a3','lea $ffd300,a4','.copy:',
'cmpi.b #1,$ff827f','bne.s .upper','lea 448(a0),a0','lea 448(a3),a3','.upper:']
for src in dict.fromkeys(source):lines += ['move.l (a0)+,d0']+['move.l d0,(a2)+']*source.count(src)
# Native VScroll already has two banks; HINT selects the same bank as native split.
# Avoid a redundant 356-byte copy inside VBlank.
lines += ['rts','sprite_dma:','move.w #$148,$ff8280','move.w #$148,$ff8288','jsr $510.w','jsr original_sat_dma','jmp $526.w']
for name,a,z in [('sat',0xb4e4,0xb508),('p1',0xb508,0xb54c),('p2',0xb54c,0xb590)]:
 lines += ['original_'+name+'_dma:']+[f'dc.w ${int.from_bytes(base[i:i+2],"big"):04x}'for i in range(a,z,2)]+['rts']
# $FFD9F0 / 2 = $7FECF8. Two permanent masks precede 78 generated entries.
lines += ['alternate_sat_dma:','move.l #$95f896ec,4(a6)']+[f'dc.w ${int.from_bytes(base[i:i+2],"big"):04x}'for i in range(0xb4ec,0xb508,2)]+['rts']
for name,a,z in [('p1',0xb508,0xb54c),('p2',0xb54c,0xb590)]:
 raw=bytearray(base[a:z])
 for old in [0x816e,0x8172,0x8174,0x8178,0x817a,0x817e,0x8180,0x8184]:raw=raw.replace(struct.pack('>H',old),struct.pack('>H',0xd900+old-0x816e))
 lines += ['snapshot_'+name+'_dma:']+[f'dc.w ${int.from_bytes(raw[i:i+2],"big"):04x}' for i in range(0,len(raw),2)]+['rts']
lines += ['main_tail:','clr.b $ffff826f.w','jsr $d50.w','jmp $34e.w']
for n in ['sprites','extended','views','controls','cheat','sound','bridge_fix','music','endings','results']:lines += (source_root/f'{n}.asm').read_text().splitlines()
# Exact signed 200/88 projection for all 9-bit VDP Y anchors, either side.
for y in range(-240,384,16):
 if y==0:lines+=['projected_zero:']
 lines+=['dc.w '+','.join(str(int(x*200/88)) for x in range(y,y+16))]
# Retain the approved TEST11 positions at native horizon 30. Index by
# route and local horizon, avoiding per-object division during active scan.
limits={11:108,12:119,13:116,14:119,15:120,26:120,27:119,28:119,29:119,30:108}
idx=lines.index(' @DEPTH@')
lines[idx:idx+1]=['dc.b '+','.join(str(round(200-(200-limits[k])*(88-h)/58) if k in limits else 0) for h in range(88)) for k in range(31)]
caption = 'X - DELETE SAVE'
font = {' ':0, '-':0x8029, **{chr(65+i):0x800b+i for i in range(26)}}
assert len(caption)==15
lines[lines.index(' dc.w @DELETE_CAPTION@')] = ' dc.w '+','.join(f'${font[ch]:04x}' for ch in caption)
from atlas import screen,layout
patterns,grid=screen()
lines+=["qr_text:","dc.w "+",".join(map(str,layout())),"dc.w 0"]
lines+=(source_root/"atlas.asm").read_text().splitlines()
for label,raw in [("qr_tiles",patterns),("qr_grid",grid)]:
 lines.append(label+":")
 for i in range(0,len(raw),32):lines.append("dc.b "+",".join(f"${c:02x}" for c in raw[i:i+32]))
lines+=(source_root/'finish.asm').read_text().splitlines()
# SRAM routines execute below 2MB while the upper ROM is banked out.
sram_lines=['org $68000']+(source_root/'sram.asm').read_text().splitlines()
(build_dir/'sram_low.asm').write_text('\n'.join(l if l.endswith(':') or ' equ ' in l else ' '+l for l in sram_lines)+'\n')
subprocess.run([args.vasm,'-m68000','-Fbin','-quiet','-L',str(build_dir/'sram_low.lst'),'-o',str(build_dir/'sram_low.bin'),str(build_dir/'sram_low.asm')],check=True)
low_syms={}
for l in (build_dir/'sram_low.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:low_syms[p[1]]=int(p[0],16)
  except:pass
lines += [f'{n} equ ${low_syms[n]:x}' for n in ['sram_boot','sram_car','sram_song','sram_name','sram_reset','sram_save']]
(build_dir/'mod.asm').write_text('\n'.join(l if l.endswith(':') or ' equ ' in l else ' '+l for l in lines)+'\n')
subprocess.run([args.vasm,'-m68000','-Fbin','-quiet','-L',str(build_dir/'mod.lst'),'-o',str(build_dir/'code.bin'),str(build_dir/'mod.asm')],check=True)
syms=low_syms.copy()
for l in (build_dir/'mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)==2:
  try:syms[p[1]]=int(p[0],16)
  except:pass
b=bytearray(base)+(build_dir/'code.bin').read_bytes()
low=(build_dir/'sram_low.bin').read_bytes()
assert base[0x68000:0x68000+len(low)]==bytes([255])*len(low)
b[0x68000:0x68000+len(low)]=low
def jmp(a,name,n=6,op=0x4ef9):b[a:a+n]=struct.pack('>HI',op,syms[name])+b'\x4e\x71'*((n-6)//2)
for a,limit,label in [(0x5c9b4,128,'toss_p1'),(0x5f594,264,'toss_p2')]:
 assert base[a:a+6]==struct.pack('>HHH',0x0c6d,limit,40)
 jmp(a,label,6,0x4eb9)
assert base[0x8044:0x804a]==bytes.fromhex('41f900008054')
jmp(0x8044,'menu_prompt',6,0x4eb9)
assert base[0x1478:0x1480]==bytes.fromhex('21fc000016c88a00')
jmp(0x1478,'p2_goal',8,0x4eb9)
assert base[0x60a26:0x60a2e].hex()=='22d8229041f8b616'
jmp(0x60a26,'name_highlight',8,0x4eb9)
assert base[0x38a4:0x38aa].hex()=='41f881144298'
jmp(0x38a4,'atlas_screen',6,0x4eb9)
assert base[0x44ac:0x44b4].hex()=='4eb8086e4eb80b06'
jmp(0x44ac,'sega_fade_wait',8,0x4eb9)
jmp(0x334,'sram_boot',10,0x4eb9)
for a,name in [(0xa4b0,'sram_car'),(0x649d6,'sram_car'),(0xaeda,'jingle_title')]:jmp(a,name,6,0x4eb9)
# Both controllers use the same winner record. Keep native P2 ownership,
# slot calculation and time selection ahead of the common SRAM commit.
assert base[0x60d22:0x60d2c].hex()=='31400004484011400003'
jmp(0x60d22,'sram_name',10,0x4eb9)
assert base[0x14346:0x1434e].hex()=='103c00294eb80470'
jmp(0x14346,'flags_sound',8,0x4eb9)
assert base[0xab04:0xab0c].hex()=='21fc0000a4f0809a'
assert base[0xa63c:0xa642].hex()=='08f8000081f0'
jmp(0xa63c,'demo_lock',6,0x4eb9)
jmp(0xab04,'demo_audio',8)
assert base[0xb180:0xb188].hex()=='303c000523580000'
jmp(0xb180,'restore_hud',8)
jmp(0x360,'main_tail',8)
jmp(0x352,'control_hook',8,0x4eb9)
jmp(0xaaf6,'race_init',8,0x4eb9)
jmp(0xb498,'vblank',8)
jmp(0x5c9be,'bouquet_p1',6,0x4eb9)
jmp(0x5f59e,'bouquet_p2',6,0x4eb9)
jmp(0x97e,'sprite_begin',8,0x4eb9)
assert base[0x986:0x994].hex()=='3a3c00603c3c02203e3c004f7803'
jmp(0x986,'sprite_counts',14,0x4eb9)
jmp(0xa32,'sprite_complete',6,0x4eb9)
jmp(0x994,'sprite_select',8,0x4eb9)
jmp(0x9ba,'sprite_y',6,0x4eb9)
jmp(0xa00,'sprite_y_second',6,0x4eb9)
b[0x9de:0x9e6]=struct.pack('>HI',0x4eb9,syms['sprite_second'])+bytes.fromhex('673e')
assert base[0x892:0x896]==bytes.fromhex('41e80002')  # native P2 poll
for a,name,n in [(0xf3aa,'timer_hook',10),(0x10aac,'collision_hook',8),(0x10b82,'special_hook',6),(0xfa30,'rival_hook',8),(0xf0b4,'friction_hook',8),(0xf0de,'edge_hook',8),(0x1024e,'bridge_clip',16),(0x440,'sound440',10),(0x470,'sound470',10),(0x1972,'checkpoint_sound',10)]:jmp(a,name,n)
for a,name,n in [(0x10b22,'collision_sound',16),(0x10b48,'collision_sound',16),(0x10b6e,'hard_collision_sound',16),(0x10b96,'special_collision_sound',24),(0xfb1e,'rival_sound',16)]:jmp(a,name,n,0x4eb9)
jmp(0xafce,'music_select',6,0x4eb9)
jmp(0xaeaa,'music_secret',8)
# VF countdown ends with $0132 (one tick, duplicate GO). Keep the delay.
assert base[0x1eba:0x1ebc]==bytes.fromhex('0132')
b[0x1ebb]=0
jmp(0x57c86,'opponent_select_input',8)
jmp(0x572ba,'original_select_input',8)
# Native control setup detects pad 2. End the leader's selection without
# falling through to the other pad after the P2 station call.
assert base[0xaf90:0xaf94]==bytes.fromhex('4eba001e')
b[0xaf90:0xaf94]=bytes.fromhex('6000001e')
# Remove only the title-in-progress gates; preserve eligibility and button edges.
b[0xaf94:0xaf9c]=bytes.fromhex('4e71')*4
b[0xaf72:0xaf7a]=bytes.fromhex('4e71')*4
for a,name in [(0xebaa,'engine_p1'),(0xed08,'engine_p1'),(0xed7e,'engine_p2'),(0xeedc,'engine_p2')]:jmp(a,name,8,0x4eb9)
# Only the route loader uses these alternative sound/VDP entry points.
def route_hook(a,old,name):
 raw=bytes.fromhex(old)
 assert base[a:a+len(raw)]==raw,(hex(a),base[a:a+len(raw)].hex())
 jmp(a,name,len(raw),0x4eb9)
route_hook(0xbf38,'46fc27004eba21c4','map_start')
route_hook(0xc54a,'21fc0000c6cc809a','map_end')
route_hook(0xbf56,'4eb8051013fc000000a01c08','map_sound_lock')
route_hook(0xbf6a,'4eb80526423881f6','map_unlock_flags')
for a in [0xc076,0xc0d6,0xc12e,0xc192,0xc270]:
 route_hook(a,'4eb805102d7c954096800004','map_dma_lock')
for a in [0xc09e,0xc0fe]:
 route_hook(a,'4eb805264eba'+f'{0xe102-a-6:04x}','map_unlock')
route_hook(0xc156,'4eb8052641f90000c684','map_unlock_table')
for a in [0xc1ba,0xc298]:
 route_hook(a,'4eb8052641f90000c6a8','map_unlock_palette')
# Eliminate manual sound ticks, including the ones within the VRAM clear.
for a in range(0xbf40,0xc630,2):
 if base[a:a+4]==struct.pack('>HH',0x4eba,0xe102-a-2) and a not in (0xc0a2,0xc102):
  b[a:a+4]=bytes.fromhex('4e714e71')

for a in [0xe05a,0xe076,0xe096,0xe0b0,0xe0c6]:
 assert base[a:a+4]==struct.pack('>HH',0x4eba,0xe102-a-2)
 b[a:a+4]=bytes.fromhex('4e714e71')
# Player-specific sound commands. Brake and road timers use tail calls.
for a,label,sfx,tail in [
 (0x152c,'brake_p1',15,True),(0x1764,'brake_p2',15,True),
 (0x5d114,'camera_p1',24,False),(0x5fd00,'camera_p2',24,False),
 (0x5d78c,'police_p1',23,False),(0x6039c,'police_p2',23,False),
 (0x115a,'course_sound_tick',26,True)]:
 assert base[a:a+8]==struct.pack('>4H',0x103c,sfx,0x4ef8 if tail else 0x4eb8,0x470)
 jmp(a,label,8,0x4ef9 if tail else 0x4eb9)
assert base[0x113a:0x1142].hex()=='217c0000114a0000'
jmp(0x113a,'course_sound_init',8)

# Retain standard TEST14 length for an IPS that never needs truncation.
b.extend(bytes(max(0,2759844-len(b))))
b.extend(bytes((-len(b))%4))
assert len(b)<0x300000
b[0x1b0:0x1bc]=b'RA'+bytes.fromhex('f8200020000100203fff')
b[0x1a4:0x1a8]=struct.pack('>I',len(b)-1)
b[0x18e:0x190]=struct.pack('>H',sum(struct.unpack('>'+str((len(b)-512)//2)+'H',b[512:]))&65535)
output.write_bytes(b)
print(len(b),hashlib.sha256(b).hexdigest())
