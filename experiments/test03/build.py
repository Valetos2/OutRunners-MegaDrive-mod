from pathlib import Path
import subprocess,struct,hashlib,json
import argparse
parser=argparse.ArgumentParser(description='Assemble OutRunners TEST03; original ROM stays local.')
parser.add_argument('base_rom');parser.add_argument('output');parser.add_argument('--vasm',default='vasmm68k_mot');parser.add_argument('--build-dir',default='build/test03')
args=parser.parse_args()
source_root=Path(__file__).resolve().parent
build_dir=Path(args.build_dir);build_dir.mkdir(parents=True,exist_ok=True)
output=Path(args.output);output.parent.mkdir(parents=True,exist_ok=True)
if output.resolve()==Path(args.base_rom).resolve():raise SystemExit('Choose a separate output file')
base=Path(args.base_rom).read_bytes()
if len(base)!=2097152 or hashlib.sha256(base).hexdigest()!='1879ba5d9497a609c38ba8b0798d2c4f7a52408d9646427cf26107ed4648907d':raise SystemExit('Wrong source ROM size or SHA256')
source=[min(87,y*88//200) if y<200 else 88+y-200 for y in range(224)]
source_b=source[:]
lines=['org $200000','vblank:','cmpi.w #8,$ff8098','bne.s .normal','jsr sprite_dma','.normal:','move.l #$40000010,4(a6)','jsr $b4a0.l','cmpi.w #4,$ff8098','bne.s .expanded','jsr main_update','.expanded:',
'lea $ffd100,a1','move.w #$96e4,d0','tst.b $ff81f1','bne.s .selected','lea $ffd300,a1','move.w #$96e6,d0','.selected:', 'cmpi.w #4,$ff8098','bne.w setup_frame',
'jsr $510.w','move.w #$9580,4(a6)','move.w d0,4(a6)','move.l #$977f93c0,4(a6)','move.w #$9401,4(a6)','move.l #$78000082,$ff825c','move.l $ff825c,4(a6)','jsr $526.w']
# Restore upper view changing palette slots, matching original end-of-frame code.
for addr,src,count in [(0xc0480000,0xf1d0,12),(0xc07a0000,0xf1e8,3),(0xc0720000,0xf1ee,3),(0xc03c0000,0xf1f4,2)]:
 lines += [f'move.l #${addr:08x},4(a6)']+[f'move.w $ffff{src+i*2:04x}.w,(a6)' for i in range(count)]
lines += ['move.l #$7c000002,4(a6)','move.w #$148,(a6)','move.l #$7c080002,4(a6)','move.w #$148,(a6)','setup_frame:','move.l #$40000010,4(a6)','move.l (a1),(a6)','move.w #$4ef9,$ffc800','move.l #hint,$ffc802','move.l #table_a,$ffc808','tst.b $ff81f1','bne.s .set','move.l #table_b,$ffc808','.set:','move.w #$8a00,4(a6)','move.w #$8014,4(a6)','rts']
lines += ['hint:','movem.l d0/a0,-(sp)','move.w $c00008,d0','lsr.w #8,d0','cmpi.w #223,d0','bcc.w hint_end','lsl.w #2,d0','movea.l $ffc808,a0','movea.l (a0,d0.w),a0','jmp (a0)']
for name in ['a','b']:
 lines += ['table_'+name+':']+[f'dc.l line_{name}_{y}' for y in range(1,224)]
# HINT preps next scanline. Initial original chain also writes source0 first, use next y1.
for name,buf in [('a',0xd100),('b',0xd300)]:
 lines += ['chain_'+name+':']
 for y in range(1,224):
  s=source[y];delta=(s-y)&65535;sb=source_b[y];db=(sb-y)&65535
  lines += [f'line_{name}_{y}:','move.l #$40000010,4(a6)',f'move.w $ffff{buf+s*4:04x}.w,d0',f'addi.w #${delta:04x},d0','swap d0',f'move.w $ffff{buf+sb*4+2:04x}.w,d0',f'addi.w #${db:04x},d0','move.l d0,(a6)','movem.l (sp)+,d0/a0','rte']
 lines += []
lines += ['hint_end:','movem.l (sp)+,d0/a0','rte',
'sprite_select:','movea.w 4(a1),a5','move.l $1c(a5),d0','cmpi.l #$b498,$ff808c','bne.s .done','cmpi.w #$f0,$28(a5)','bcs.s .done','moveq #0,d0','.done:','tst.l d0','rts',
'sprite_y:','cmpi.l #$b498,$ff808c','bne.s .original','move.l d0,-(sp)','move.w $28(a5),d0','subi.w #128,d0','muls.w #200,d0','divs.w #88,d0','addi.w #128,d0',
'cmpa.w #$8980,a5','bne.s .car_done','subi.w #16,d0','.car_done:',
'move.w d0,(a0)','move.l (sp)+,d0','add.w d1,(a0)+','rts','.original:','move.w $28(a5),(a0)','add.w d1,(a0)+','rts',
'sprite_second:','cmpi.l #$b498,$ff808c','beq.s .skip','move.l $20(a5),d0','rts','.skip:','moveq #0,d0','rts',
'sprite_masks:','move.w #$d8,$ff8280','move.w #$d8,$ff8288','cmpi.l #$b498,$ff808c','bne.s .done','move.w #$148,$ff8280','move.w #$148,$ff8288','.done:','jmp $8e4.w']
lines += ['main_update:','lea $fff200,a0','lea $ffc900,a2','lea $fff580,a3','lea $ffd100,a4','tst.b $ff81f1','bne.s .copy','lea $fff900,a0','lea $ffcd00,a2','lea $fffc80,a3','lea $ffd300,a4','.copy:']
for src in dict.fromkeys(source):
 lines += [f'move.l {src*4}(a0),d0']+['move.l d0,(a2)+']*source.count(src)
for i in range(112):lines += ['move.l (a3)+,(a4)+']
lines += ['rts']
lines += ['sprite_dma:','move.w #$148,$ff8280','move.w #$148,$ff8288','jsr $510.w']+[f'dc.w ${int.from_bytes(base[i:i+2],chr(98)+chr(105)+chr(103)):04x}' for i in range(0xb4e4,0xb508,2)]+['jmp $526.w']
lines += (source_root/'controls.asm').read_text().splitlines()
lines += (source_root/'cheat.asm').read_text().splitlines()
lines += (source_root/'sound.asm').read_text().splitlines()
lines += (source_root/'bridge_fix.asm').read_text().splitlines()
(build_dir/'mod.asm').write_text('\n'.join(l if l.endswith(':') else ' '+l for l in lines)+'\n')
subprocess.run([args.vasm,'-m68000','-Fbin','-quiet','-L',str(build_dir/'mod.lst'),'-o',str(build_dir/'code.bin'),str(build_dir/'mod.asm')],check=True)
# vasm listing symbol table parse
syms={}
for l in (build_dir/'mod.lst').read_text().splitlines():
 p=l.split()
 if len(p)>=2 and p[1] in ['sprite_select','sprite_y','sprite_second','sprite_masks','vblank','main_update','control_hook','race_init','timer_hook','collision_hook','special_hook','rival_hook','friction_hook','edge_hook','collision_sound','hard_collision_sound','special_collision_sound','rival_sound','sound440','sound470','bridge_clip']:
  try:syms[p[1]]=int(p[0],16)
  except:pass
print(syms)
b=bytearray(base)+(build_dir/'code.bin').read_bytes()
def jmp(addr,label,size,op=0x4eb9):b[addr:addr+size]=struct.pack('>HI',op,syms[label])+b'\x4e\x71'*((size-6)//2)
jmp(0x1024e,'bridge_clip',16,0x4ef9)
jmp(0x352,'control_hook',8)
jmp(0x10b22,'collision_sound',16)
jmp(0x10b48,'collision_sound',16)
jmp(0x10b6e,'hard_collision_sound',16)
jmp(0x10b96,'special_collision_sound',24)
jmp(0xfb1e,'rival_sound',16)
jmp(0x440,'sound440',10,0x4ef9)
jmp(0x470,'sound470',10,0x4ef9)
b[0x10c98:0x10c9c]=bytes.fromhex('4e714e71')
jmp(0xaaf6,'race_init',8)
jmp(0xf3aa,'timer_hook',10,0x4ef9)
jmp(0x10aac,'collision_hook',8,0x4ef9)
jmp(0x10b82,'special_hook',6,0x4ef9)
jmp(0xfa30,'rival_hook',8,0x4ef9)
jmp(0xf0b4,'friction_hook',8,0x4ef9)
jmp(0xf0de,'edge_hook',8,0x4ef9)
jmp(0xb498,'vblank',8,0x4ef9)
# Expanded scroll is rebuilt after the stage8 road renderer, before stage4 upload.
b[0xb59c:0xb5a4]=bytes.fromhex('4eb805264e754e71')
b[0xb4e4:0xb4e8]=bytes.fromhex('60000022')
b[0xb54c:0xb550]=bytes.fromhex('60000042')
b[0x892:0x894]=bytes.fromhex('4e75')
# Disable second engine commands; leave simulation and common SFX intact.
b[0xed80:0xed82]=b'\x00\x00'
b[0xeede:0xeee0]=b'\x00\x00'
jmp(0x994,'sprite_select',8)
jmp(0x9ba,'sprite_y',6)
# move.l $20(a5),d0 + beq.w originally8 -> hook returns d0 then branch? replace4 byte move with bsr.w can't distant => trampoline nearby? use 8 bytes jsr+nop requires reencode beq.
b[0x9de:0x9e6]=struct.pack('>HI',0x4eb9,syms['sprite_second'])+bytes.fromhex('673e')
jmp(0xae7a,'sprite_masks',4) if False else None
# ae7a is jmp abs.w 4 bytes; hook at ace0? use bsr trampoline not needed masks in vblank update before DMA (currently DMA already ran). add separate later
# force second mask sprite VRAM y via vblank direct write later
b[0x1a4:0x1a8]=struct.pack('>I',len(b)-1)
if len(b)%2:b+=b'\0'
b[0x18e:0x190]=struct.pack('>H',sum(struct.unpack('>'+str((len(b)-512)//2)+'H',b[512:]))&65535)
output.write_bytes(b)
print('SHA256',hashlib.sha256(b).hexdigest())
