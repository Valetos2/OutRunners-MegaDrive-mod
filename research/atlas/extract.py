"""Python 3.10+ | python extract.py game.smd output [capture_directory]"""
from scenery import describe
import base64,csv,hashlib,json,sys
from pathlib import Path
b=Path(sys.argv[1]).read_bytes()
if hashlib.sha256(b).hexdigest()!='1879ba5d9497a609c38ba8b0798d2c4f7a52408d9646427cf26107ed4648907d':
    raise SystemExit('Expected raw Japanese OutRunners ROM')
out=Path(sys.argv[2]);out.mkdir(parents=True,exist_ok=True)
cap=Path(sys.argv[3]) if len(sys.argv)>3 else None
def u(a,n=2):return int.from_bytes(b[a:a+n],'big')
def s(a,n=2):return int.from_bytes(b[a:a+n],'big',signed=True)
def table(name,head,rows):
    with (out/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as f:
        w=csv.writer(f,delimiter=';');w.writerow(head.split());w.writerows(rows)
names='Pre-stage|Большой каньон|Южная Америка|Ниагара|Испания|Атлантика|Швейцария|Египет|Средиземноморье|Франция|Германия|Австралия|Гонконг|Япония|Китай|Россия|Сан-Франциско|Гавайи|Тихий океан|Гонконг|Япония|Китай|Египет|Средиземноморье|Франция|Германия|Кения|Испания|Атлантика|Швейцария|Северная Европа|Испания|Кения|Россия|Австралия|Гавайи|Сан-Франциско|Япония|Южная Америка|Германия'.split('|')
cars='Mad Power|Easy Handling|Quick Reactor|Road Monster|Wild Chaser|Speed Buster|Smooth Operator|Bad Boy|Virtua Formula'.split('|')
C=[];curves=[];rivals=[]
for j,name in enumerate(cars):
    mask=b[0xec0aa+j];opp=[]
    for phase in range(8):
        i=phase
        while not mask>>i&1:i=(i-3)%8
        opp.append(i+1);rivals.append([j+1,name,hex(mask),phase,i+1,cars[i]])
    gears=u(0xbd38+j*24)+1
    ratios=[u(0xf74e+16*j+2*i) for i in range(gears)]
    steer=[u(u(0xf946+j*4,4)+2*i) for i in range(1,6)]
    pull=[[abs(s(u(u(0xf72a+j*4,4)+4*i,4)+2*v)) for i in range(1,6)] for v in range(16)]
    r=g=v=0;speed=[];changes=[];shifts=[]
    for t in range(1,901):
        r=(r+s(u(0xf7de+4*j,4)+32*g+2*(r>>12)))&65535
        if r>=0xa800 and g+1<gears:
            r=r*(g+2)//(g+3);g+=1;shifts.append([t,g+1,v])
        elif r<0x3300 and g:
            r=r*(g+3)//(g+2);g-=1
        target=r//ratios[g]
        v=min(v+4,target) if v<=target else max(v-15,target)
        if not speed or v!=speed[-1]:changes.append([v,r,g])
        speed.append(v);curves.append([j+1,t,v,r,g+1])
    times=[next(t for t,x in enumerate(speed,1) if x>=h) for h in (100,200,300,400)]
    if cap:
        obs=json.loads((cap/f'long{j}.json').read_text())
        assert len(obs)<=len(changes) and all(x[1:]==y for x,y in zip(obs,changes))
        print(name,times,min(speed[-100:]),max(speed),max(x[1] for x in obs),next(((k,y,x[1:]) for k,(x,y) in enumerate(zip(obs,changes)) if x[1:]!=y),'ok'))
    C.append(dict(name=name,mass=u(0x112ec+j*10),
                  frames=[next(f+1 for f,v,_,_ in obs if v>=h) for h in (100,200,300,400)] if cap else [],ratios=ratios,steer=steer,pull=pull,times=times,speed=speed,shifts=shifts,mask=hex(mask),opp=opp,width=u(0xbd3a+j*24),edge=s(0xf15a+2*j)))
if cap:
    probes=[list(map(int,l.split()[:5])) for l in (cap/'rlog').read_text().splitlines()]
    assert len({(j,i) for j,i,*_ in probes})==72
    for j,i,x,y,z in probes:
        assert j==z and x==y==C[j]['opp'][(i+1)%8]-1
    table('probes','Игрок Счётчик_до Фаза Выбор_меню Соперник_гонки',[[j+1,i,(i+1)%8,x+1,y+1] for j,i,x,y,z in sorted(probes)])
    table('measured','Машина Видеокадр_с_нуля км/ч Обороты_код Передача',[[j+1,f,v,r,g+1] for j in range(9) for f,v,r,g in json.loads((cap/f'long{j}.json').read_text())])
table('cars','№ Модель Передач Пик Минимум_последних_100 100 200 300 400 Руль_5 Снос_384_3 Габарит Край Класс_контакта',[[j+1,c['name'],len(c['ratios']),max(c['speed']),min(c['speed'][-100:]),*c['times'],c['steer'][4],c['pull'][12][2],c['width'],c['edge'],c['mass']] for j,c in enumerate(C)])
contacts=[]
for i,x in enumerate(C):
    for j,y in enumerate(C):
        diff=y['mass']-x['mass']
        a,z=[(0x1400,0x1400),(0x3000,0x2000),(0x4000,0xd00)][abs(diff)]
        if diff<0:a,z=z,a
        contacts.append([i+1,j+1,x['mass'],y['mass'],hex(a),hex(z),a/65536,z/65536])
table('contact','P1 P2 Класс_1 Класс_2 AF00 AF02 Доля_1 Доля_2',contacts)
table('acceleration','Машина Шаг км/ч Обороты_код Передача',curves)
table('rivals','Игрок Модель Маска Фаза Соперник Модель_CPU',rivals)
P=[]
for j in range(40):
    p=0x3fe8a+j*14
    if j<31:P.append((u(p+4,4),u(p+8,4) if j else 0x1881e))
    else:
        p=0x4106a+8*(j-31);P.append((u(p+4,4),u(p,4)))
R=[];events=[];geo=[];idx=[]
for j,(a,o) in enumerate(P):
    p=0x3fe8a+j*14
    nxt=[j+u(p+i)//14 for i in (0,2)] if j<=10 or 16<=j<=25 else []
    end=min([x for x,_ in P if x>a]+[0x4106a if j<=30 else 0x4fe4a]) if j else 0x40070
    e=[];g=[];d=0;stop=None
    t=o
    while u(t)<0x6000:
        pos,flag,arg,k=u(t),b[t+2],b[t+3],u(t+4)
        if k==0x78 or (k==0x44 and nxt):stop=pos
        kind=0;lane=None;row=None;where=None
        if k==0x24:kind=2;lane=arg&3;row=(arg>>2)&15;where=pos+120
        elif 0xc8<=k<=0x118 or 0x5c<=k<=0x74 or k in (0xa8,0xac,0xb0,0xb4,0xb8,0xbc,0xc4,0x17c):
            kind=1 if 0xc8<=k<=0x118 else 3 if k in (0xb4,0xb8,0xbc) else 4 if k in (0xb0,0x5c,0x60,0x64,0x68,0x6c,0x70,0x74) else 5
            if kind==1:lane=arg&7;row=arg>>3;where=pos+100
            if 0x5c<=k<=0x74:where=pos+[10,20,30,50,70,80,90][(k-0x5c)//4]
        e.append([pos,kind,k,arg,flag,lane,row,where])
        events.append([j,hex(t),pos,kind,hex(k),hex(arg),flag,lane,row,where,hex(u(0x14062+k,4)),describe(k,row)]);t+=6
    assert stop
    for t in range(a,end,4):
        n=s(t);length=abs(n)*2
        grade,turn,branch=(s(t+2,1),s(t+3,1),0) if n>=0 else (0,0,1 if not u(t+2) else -1)
        g.append([d,length,grade,turn,branch]);geo.append([j,hex(t),d,length,grade,turn,branch]);d+=length
        if d>=stop and nxt:break
    print(j,stop,d,max(abs(z[2]) for z in g),max(abs(z[3]) for z in g),sum(z[1]>0 for z in e))
    assert d>=stop
    pics=[]
    if cap:
        for f in sorted((cap/'pics').glob(f'{j}_*.png'),key=lambda f:int(f.stem.split('_')[1])):
            pics.append([int(f.stem.split('_')[1]),base64.b64encode(f.read_bytes()).decode()])
    R.append(dict(name=names[j],nxt=nxt,end=stop,g=g,e=e,pics=pics,labels={f"{k}.{r}":describe(k,r) for _,kind,k,_,_,_,r,_ in e if kind==1}))
    idx.append([j,'Arcade' if j<31 else 'Original',names[j],stop,*([*nxt] if nxt else ['','']),cars[j-31] if j>=31 else '',hex(a),hex(o)])
def paths(j=0,steps='',route=()):
    route=(*route,j)
    if not R[j]['nxt']:
        yield [steps,*route,R[j]['name'],sum(R[n]['end'] for n in route)]
    for i,k in enumerate(R[j]['nxt']):
        yield from paths(k,steps+'ЛП'[i],route)
routes=list(paths())
assert len(routes)==32
table('paths','Направления Старт I II III IV V Финиш Сумма_счётчиков',routes)
table('courses','ID Режим Место Конец Лево Право Соперник Геометрия Сценарий',idx)
table('geometry','ID Адрес Начало Длина Уклон Поворот Въезд',geo)
table('events','ID Адрес Позиция Класс Команда Аргумент Условие Ряд_поперёк Тип Позиция_оценка Обработчик Описание',events)
template=Path(__file__).with_name('viewer.html')
if template.exists():
    (out/'OutRunners_Atlas.html').write_text(template.read_text(encoding='utf8').replace('__DATA__',json.dumps(dict(C=C,R=R),ensure_ascii=False,separators=(',',':'))),encoding='utf8')
