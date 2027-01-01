import re,os,json,html,shutil,glob
A=[x for x in open('raw/all.txt').read().split('\n') if x.strip()]
class N: pass
def parse(l):
    n=N();n.d=len(l)-len(l.lstrip(' '));n.l=l.strip();n.k=[]
    m=re.match(r'(\S+) (\S+)(?: "(.*?)")? (-?[\d.]+),(-?[\d.]+) ([\d.]+)x([\d.]+)(.*)$',n.l)
    n.t,n.id,n.n,x,y,w,h,n.r=m.groups();n.x,n.y,n.w,n.h=map(float,(x,y,w,h));return n
secs=[];st=[];ids={}
i=0
for l in A:
    n=parse(l)
    while st and st[-1].d>=n.d: st.pop()
    (st[-1].k if st else secs).append(n);st.append(n)
    if n.id!='~': ids.setdefault(n.id,n)
def kids(n):
    m=re.search(r' SAME=(\S+)',n.r)
    return kids(ids[m[1]]) if m else n.k
icons={x[:-4] for x in os.listdir('icons') if x.endswith('.svg')}
okname={}
for l in open('icons/INDEX.tsv').read().split('\n')[1:]:
    h,nm,sz,s,i=l.split('\t')
    if s=='ok': okname.setdefault(nm,(h,sz))
alts={}
for l in open('icons/INDEX.tsv').read().split('\n')[1:]:
    h,nm,sz,s,i=l.split('\t')
    if s!='ok': alts[h]=okname.get(nm,(None,))[0]; print('missing',nm,sz,'alt',okname.get(nm))
def col(p):
    p=p.split('+')[-1]
    m=re.match(r'(#\w{6})(?:@(\d+))?$',p)
    if not m: return None
    c=m[1];a=int(m[2] or 100)/100
    return f'rgba({int(c[1:3],16)},{int(c[3:5],16)},{int(c[5:],16)},{a})'
W={'Black':900,'Bold':700,'Medium':500,'Regular':400,'Light':300}
def hs(n,root=False):
    r=n.r
    if ' HIDDEN' in r: return ''
    s=f'position:absolute;left:{0 if root else n.x}px;top:{0 if root else n.y}px;width:{n.w}px;height:{n.h}px;box-sizing:border-box;'
    attrs=r.split(' "')[0] if n.t=='T' else r
    m=re.search(r' op([\d.]+)',attrs);
    if m: s+=f'opacity:{float(m[1])/100};'
    m=re.search(r' ICON=(\w+)',attrs)
    if m:
        h=m[1] if m[1] in icons else alts.get(m[1])
        return f'<img src="../icons/{h}.svg" style="{s}">' if h else f'<div style="{s}outline:1px dashed red"></div>'
    f=re.search(r' fill=(\S+)',attrs);c=col(f[1]) if f else None
    if n.t=='T':
        m=re.search(r' (?:ts|tsd|mixed|Inter|Noto Sans Arabic)(?:/(\w+))? ([\d.]+|mixed)(?: lh([\d.]+)(%?))?.*? ([LRCJ])([TCB]) (\w+) (".*")(?: SEG.*)?$',r)
        if not m: print('TXT?',n.l);return ''
        wt=W.get(m[1] or 'Regular',400);fs=m[2] if m[2]!='mixed' else 14
        try: tx=json.loads(m[8])
        except Exception: tx=json.JSONDecoder().raw_decode(m[8])[0]
        ja={'L':'flex-start','R':'flex-end','C':'center','J':'flex-start'}[m[5]];va={'T':'flex-start','C':'center','B':'flex-end'}[m[6]]
        ta={'L':'left','R':'right','C':'center','J':'justify'}[m[5]]
        lh=f'{m[3]}{"%" if m[4] else "px"}' if m[3] else '1.2'
        nw='white-space:nowrap;' if m[7]=='WH' else 'white-space:pre-wrap;'
        return f'<div style="{s}color:{c};font:{wt} {fs}px/{lh} App;display:flex;direction:ltr;justify-content:{ja};align-items:{va};text-align:{ta};{nw}"><span dir="auto" style="text-align:{ta}">{html.escape(tx)}</span></div>'
    if c: s+=f'background:{c};'
    m=re.search(r' stroke=(\S+)/([\d.,]+)[ICO](dash)?',attrs)
    if m and col(m[1]):
        ws=m[2].split(',');b='dashed' if m[3] else 'solid'
        s+=f'border:{b} {col(m[1])};border-width:'+' '.join(w+'px' for w in ws)+';'; bw=float(ws[-1]);bt=float(ws[0])
    else: bw=bt=0
    m=re.search(r' rad([\d./]+)',attrs)
    if m: s+='border-radius:'+' '.join(x+'px' for x in m[1].split('/'))+';'
    if n.t=='E': s+='border-radius:50%;'
    if re.search(r' clip\b',attrs): s+='overflow:hidden;'
    m=re.search(r'DROP_SHADOW(#\w{6})@(\d+):(-?[\d.]+),(-?[\d.]+) r([\d.]+)',attrs)
    if m: s+=f'box-shadow:{m[3]}px {m[4]}px {m[5]}px {col(m[1]+"@"+m[2])};'
    inner=''.join(hs(k) for k in kids(n))
    if bw or bt: inner=f'<div style="position:absolute;left:{-bw}px;top:{-bt}px;width:{n.w}px;height:{n.h}px">{inner}</div>'
    return f'<div style="{s}">{inner}</div>'
def dump(n,d=0,exp=True):
    o=[' '*d+re.sub(r' SAME=\S+','',n.l)]
    for k in kids(n): o+=dump(k,d+1)
    return o
safe=lambda s:re.sub(r'[\\/:*?"<>|]+','-',s).strip()[:90]
shutil.rmtree('screens',ignore_errors=True);os.makedirs('html',exist_ok=True)
idx=[];jobs=[];acts=[]
where={}
for s in secs:
    sd='screens/'+safe(s.n);os.makedirs(sd)
    j=0
    # screens ordered right-to-left, top-to-bottom like the canvas
    for f in sorted(s.k,key=lambda f:(round(f.y/300),-f.x)):
        if f.t not in('F','I','C') : continue
        j+=1
        fn=f'{sd}/{j:02d} {safe(f.n)}.txt'
        while os.path.exists(fn): fn=fn[:-4]+'_.txt'
        L=dump(f);open(fn,'w').write('\n'.join(L));where[f.id]=(s.n,f.n)
        idx.append((s.n,f.n,f.id,f.w,f.h,fn,len(L)))
        for l in L:
            m=re.match(r'\s*\S+ \S+ "(.*?)".*?ACT\[([^\]]*)\]',l)
            if m: acts.append((f.id,f.n,m[1],m[2]))
    p=f'html/{s.id.replace(":","-")}.html'
    open(p,'w').write(f'<meta charset=utf8><style>@font-face{{font-family:App;src:local("x")}}body{{margin:0}}</style>'+hs(s,True))
    jobs.append((s.id.replace(':','-'),s.w,s.h))
json.dump(jobs,open('/tmp/claude-0/s/630588352917/scratchpad/jobs.json','w'))
phone=[x for x in idx if x[3]==390]
print('frames',len(idx),'390 wide',len(phone),'sizes',{(x[3],x[4]) for x in phone})
open('SCREENS.md','w').write('# كل الشاشات\n'+''.join((f'\n## {s.n} (`{s.id}`)\n'+''.join(f'- {x[1]} — `{x[2]}` — {x[3]:g}×{x[4]:g} — [{os.path.basename(x[5])}](<{x[5]}>)\n' for x in idx if x[0]==s.n)) for s in secs))
def dest(a): return re.sub(r'=(\S+?)(?=[&;]|$)',lambda m:' → '+(where[m[1]][1] if m[1] in where else m[1]),a)
F={}
for i,n,e,a in acts:F.setdefault((i,n),[]).append(f'- {e}: {dest(a)}')
open('FLOWS.md','w').write('# التنقل بين الشاشات (من الـ prototype)\n'+''.join(f'\n## {n} (`{i}`)\n'+'\n'.join(dict.fromkeys(v))+'\n' for (i,n),v in F.items()))
print('acts',len(acts),'unresolved',len({a for *_,a in acts if '=' in a and not any(k in a for k in where)}))
