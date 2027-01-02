"""writes lean/Step.lean from tree.pkl (made by tree.py): one Lean case per leaf"""
import pickle,sys
TR=pickle.load(open('tree.pkl','rb'))
v=lambda p,k: p+('m%d'%-k if k<0 else str(k))
sh=lambda x,k: x if k==0 else '%s%+d'%(x,k)
def cond(c,f):
    if f[0] in 'UD' : k=int(f[1:]);p='f' if f[0]=='U' else 'g';return '%s = %s+1'%(v(p,k),v(p,k-1))
    if f.startswith('q<='): return ('2*m+4*f0+r-2*t ≤ %s' if c=='L' else '2*m-2+4*g0+r-2*t ≤ %s')%f[3:]
    if '<=' in f: a,b=f.split('<=');return '%s ≤ %s'%(a,b)
    a,b=f.split('=');return '%s = %s'%(a,b)
def cell(c,o):
    B='true' if o[-1] else 'false';lit='T' if o[-1] else 'N'
    if o[0]=='M':
        _,dh,dn,d,di,dj,s,_l=o
        a=dn-dj;b=dn+dh-di
        if c=='R':  # base h=z-g0, n=m-h, i=0, j=g0 : A' = n'-j' small
            A='(n%+d-(j%+d))'%(dn,dj);hx='(cF.lo _ (by omega))';hx1='(cF.lo _ (by omega))'
        else: A='(%s)'%sh('A',a);hx=v('hf',a);hx1='(tr (by omega) %s)'%v('hf',a-1)
        if c=='L': Bb='(n%+d+(h%+d)-(i%+d))'%(dn,dh,di);hy='(cG.lo _ (by omega))';hy1='(cG.lo _ (by omega))'
        else: Bb='(%s)'%sh('B',b);hy=v('hg',b);hy1='(tr (by omega) %s)'%v('hg',b+1)
        args='(h := h%+d) (n := n%+d) (d := %d) (i := i%+d) (j := j%+d)'%(dh,dn,d,di,dj)
        if s==0: return '(mk0%s %s %s %s %s %s (by om))'%(lit,args,A,Bb,hx,hy)
        return '(mk1%s %s %s %s %s %s %s %s (by om))'%(lit,args,A,Bb,hx,hy,hx1,hy1)
    p='f' if o[0]=='L' else 'g';X='A' if o[0]=='L' else 'B';k=o[1]
    hh=lambda j:'(tr (by omega) %s)'%v('h'+p,j)
    return '(mk%s%s (m := %s%+d) (r := %d) %s %s %s (by om))'%(o[0],lit,X,k,o[2],hh(k-1),hh(k),hh(k+1))
cnt=0
def emit(c,t,ind,self,path=()):
    global cnt
    sp='  '*ind
    if isinstance(t[0],bool):
        cnt+=1;V,l,r,p,q=t
        b=lambda x:'true' if x else 'false'
        if c=='M':
            LEAF.append(leaf(t,path,self));return sp+'exact mid_%d ht cF cG %s c %s\n'%(len(LEAF)-1,HYN,' '.join(n for n,_ in path))
        return sp+'exact ⟨%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, rfl⟩\n'%(b(V),b(l[-1]),b(r[-1]),b(p[-1]),b(q[-1]),self(V),cell(c,l),cell(c,r),cell(c,p),cell(c,q))
    f=cond(c,t[0])
    return sp+'by_cases c%d : %s\n'%(ind,f)+sp+'·'+emit(c,t[1],ind+1,self,path+(('c%d'%ind,f),))[2*ind+1:]+sp+'·'+emit(c,t[2],ind+1,self,path+(('c%d'%ind,'¬ '+f),))[2*ind+1:]
HYPS=[]
def hyps():
    H=[]
    for p,X in(('f','A'),('g','B')):
        for k in KF: H.append(('h'+v(p,k),'%s (%s) = %s'%(p.upper(),sh(X,k),v(p,k)) if k else '%s %s = %s'%(p.upper(),X,v(p,0))))
        for k in list(KF)[:-1]: H.append(('s'+v(p,k),'0 ≤ %s ∧ %s ≤ %s ∧ %s ≤ %s + 1'%(v(p,k),v(p,k),v(p,k+1),v(p,k+1),v(p,k))))
        for k in (-1,0,1,2): H.append(('l'+v(p,k),'%s ≤ 1 ∧ %s = 0 ∨ 2 ≤ %s ∧ 0 ≤ %s ∧ %s ≤ %s - 1'%(sh(X,k),v(p,k),sh(X,k),v(p,k),v(p,k),sh(X,k))))
    H+=[('eA','A = n-j'),('eB','B = n+h-i'),('e1','F (n-j-1) = fm1'),('e2','G (n+h-i+1) = g1'),
     ('a1','h ≤ 0 ∧ t = 2*h+3*n+d ∨ 1 ≤ h ∧ t = h+1+3*n+d'),('a2','0 ≤ d'),('a3','d ≤ 2'),('a4','i = f0'),('a5','j = g0'),('a6','z = h-i+j+s'),
     ('a7','1 ≤ h ∨ 1 ≤ B ∨ 1 ≤ d ∧ 0 ≤ B'),('a8','h ≤ 0 ∨ 0 ≤ A ∨ d = 2 ∧ -1 ≤ A'),
     ('a9','s = 0 ∨ s = 1 ∧ ((h ≤ 0 ∧ d ≤ 1 ∨ 1 ≤ h ∧ d = 0) ∧ fm1 = i-1 ∨ (d = 2 ∧ (h ≤ 0 ∨ 0 ≤ A) ∨ 1 ≤ h ∧ d = 1 ∧ 1 ≤ A) ∧ g1 = j+1)')]
    return H
def leaf(t,path,self):
    V,l,r,p,q=t;b=lambda x:'true' if x else 'false'
    P=dict((f,1) for _,f in path);pre=''
    pre1=pre;pre=''
    dv=[x for x in (0,1,2) if all(not((f=='d = 0' and x!=0)or(f=='¬ d = 0' and x==0)or(f=='d = 1' and x!=1)or(f=='¬ d = 1' and x==1)) for f in P)]
    for n,f in path:
        if f[0]=='¬' and f[2] in 'fg' and '+1' in f: l0,r0=f[2:-2].split(' = ');pre+='  replace %s : %s = %s := by clear a1 a7 a8 lfm1 lf0 lf1 lf2 lgm1 lg0 lg1 lg2; omega\n'%(n,l0,r0)
        elif ' d = ' in ' '+f: pre+='  clear %s\n'%n if 0 else ''
        elif f=='¬ s = 0': pre+='  replace %s : s = 1 := by clear a1 a7 a8 lfm1 lf0 lf1 lf2 lgm1 lg0 lg1 lg2; omega\n'%n
    for n,f in path:
        if f.endswith('d = 0') or f.endswith('d = 1'):
            pre+='  replace %s : %s := by clear a1 a7 a8 lfm1 lf0 lf1 lf2 lgm1 lg0 lg1 lg2; omega\n'%(n,'d = %d'%dv[0] if len(dv)==1 else '%d ≤ d ∧ d ≤ %d'%(dv[0],dv[-1]))
    pre=pre1+pre
    CL='clear '+' '.join(v('h'+q0,k) for q0 in 'fg' for k in KF)+' e1 e2 c cF cG; '
    EX='first | (clear lfm1 lf2 lgm1 lg2; om) | om'
    pre0=pre;pre=''
    if 'h ≤ 0' in P or 'h ≤ -1' in P or 'h ≤ -2' in P: pre+='  replace a1 : h ≤ 0 ∧ t = 2*h+3*n+d := by clear lfm1 lf2 lgm1 lg2; omega\n  clear a8\n'
    elif '¬ h ≤ 0' in P or '¬ h ≤ 1' in P or '¬ h ≤ 2' in P: pre+='  replace a1 : 1 ≤ h ∧ t = h+1+3*n+d := by clear lfm1 lf2 lgm1 lg2; omega\n  clear a7\n'
    if 's = 0' in P: pre+='  clear a9\n'
    elif '¬ s = 0' in P: pre+='  replace a9 := (a9.resolve_left (by clear a1 lfm1 lf0 lf1 lf2 lgm1 lg0 lg1 lg2; omega)).2\n'
    return ('theorem mid_%d {t z h n d i j s A B %s : Int} (ht : 2 ≤ t) (cF : Cnt F) (cG : Cnt G)\n    %s\n    (c : Mid F G t z h n d i j s) %s :\n    %s := by\n'%(len(LEAF),
      ' '.join(v(p,k) for p in 'fg' for k in KF),' '.join('(%s : %s)'%x for x in hyps()),' '.join('(%s : %s)'%x for x in path),EQ)+pre0+pre+
      '  exact ⟨%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, rfl⟩\n'%(b(V),b(l[-1]),b(r[-1]),b(p[-1]),b(q[-1]),self(V).replace(' om))',' '+CL.replace(' c cF',' cF')+EX+'))'),*[cell('M',o).replace('(by om)','(by '+CL+EX+')') for o in (l,r,p,q)]))
KF=range(-2,4);SM=range(-1,3)
LEAF=[];HYN=' '.join(n for n,_ in hyps())
def atoms(p,X,cn):
    s=''
    for k in KF: s+='  obtain ⟨%s, %s⟩ : ∃ x, %s (%s) = x := ⟨_, rfl⟩\n'%(v(p,k),v('h'+p,k),p.upper(),sh(X,k))
    for k in list(KF)[:-1]: s+='  have %s := %s.st0 (%s); rw [%sshow %s+1 = %s by omega, %s, %s] at %s\n'%(v('s'+p,k),cn,sh(X,k),'' ,sh(X,k),sh(X,k+1),v('h'+p,k),v('h'+p,k+1),v('s'+p,k)) if k+1!=1 else '  have %s := %s.st0 %s; rw [%s, %s] at %s\n'%(v('s'+p,k),cn,X,v('h'+p,0),v('h'+p,1),v('s'+p,k))
    for k in SM: s+='  have %s := %s.small (%s); rw [%s] at %s\n'%(v('l'+p,k),cn,sh(X,k),v('h'+p,k),v('l'+p,k))
    return s
OUT=[open('head.txt').read()]
EQ='∃ v l r p q : Bool, Cell F G t z v ∧ Cell F G t (z-1) l ∧ Cell F G t (z+1) r ∧ Cell F G (t-1) z p ∧ Cell F G (t+1) z q ∧ q = rule p l v r'
body=emit('M',TR['M'],1,lambda V:'(mkS%s c (by unfold MidLit; rw [e1, e2]; om))'%('T' if V else 'N'))
TOP=[]
TOP.append('theorem step_mid (cF : Cnt F) (cG : Cnt G) {t z h n d i j s : Int} (ht : 2 ≤ t) (c : Mid F G t z h n d i j s) :\n    '+EQ+' := by\n'
'  obtain ⟨A, eA⟩ : ∃ A, A = n-j := ⟨_, rfl⟩\n  obtain ⟨B, eB⟩ : ∃ B, B = n+h-i := ⟨_, rfl⟩\n'+atoms('f','A','cF')+atoms('g','B','cG')+
'  have e1 : F (n-j-1) = fm1 := by rw [← eA]; exact hfm1\n  have e2 : G (n+h-i+1) = g1 := by rw [← eB]; exact hg1\n'
'  have c\' := c\n  unfold Mid at c\'\n  rw [e1, e2, ← eA, ← eB, hf0, hg0] at c\'\n  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9⟩ := c\'\n'+body)
for c,nm,p,X,cn in(('L','low','f','A','cF'),('R','high','g','B','cG')):
    K='Low F' if c=='L' else 'High G'
    body=emit(c,TR[c],1,lambda V:'(%s%s c (by unfold %s; rw [hz, hz\']; om))'%('mkSL' if c=='L' else 'mkSH','T' if V else 'N','LowLit' if c=='L' else 'HighLit'))
    ext=('  obtain ⟨h, eh⟩ : ∃ h, h = z+f0 := ⟨_, rfl⟩\n  obtain ⟨n, en⟩ : ∃ n, n = m := ⟨_, rfl⟩\n  obtain ⟨i, ei⟩ : ∃ i, i = f0 := ⟨_, rfl⟩\n  obtain ⟨j, ej⟩ : ∃ j : Int, j = 0 := ⟨_, rfl⟩\n' if c=='L' else
         '  obtain ⟨h, eh⟩ : ∃ h, h = z-g0 := ⟨_, rfl⟩\n  obtain ⟨n, en⟩ : ∃ n, n = m-h := ⟨_, rfl⟩\n  obtain ⟨i, ei⟩ : ∃ i : Int, i = 0 := ⟨_, rfl⟩\n  obtain ⟨j, ej⟩ : ∃ j, j = g0 := ⟨_, rfl⟩\n')
    OUT.append('theorem step_%s (cF : Cnt F) (cG : Cnt G) {t z m r : Int} (ht : 2 ≤ t) (c : %s t z m r) :\n    '%(nm,K)+EQ+' := by\n'
      '  obtain ⟨%s, eX⟩ : ∃ A, A = m := ⟨_, rfl⟩\n'%X+atoms(p,X,cn)+
      '  have hz : %s m = %s := by rw [← eX]; exact %s\n  have hz\' : %s (m-1) = %s := by rw [← eX]; exact %s\n  have hy : %s (m+1) = %s := by rw [← eX]; exact %s\n'%(p.upper(),v(p,0),v('h'+p,0),p.upper(),v(p,-1),v('h'+p,-1),p.upper(),v(p,1),v('h'+p,1))+
      '  have c\' := c\n  unfold %s at c\'\n  rw [hz\', hy, hz] at c\'\n  obtain ⟨a1, a2, a3, a4⟩ := c\'\n'%K.split()[0]+ext+body)
OUT.append('end Count\n');open('lean/StepOut.lean','w').write('\n'.join(OUT))
HD='import StepOut\nset_option maxHeartbeats 0\nset_option linter.unusedVariables false\n/-! generated by gen.py -/\nnamespace Count\nvariable {F G : Int → Int}\n'
NP=8
for q in range(NP):
    open('lean/StepMid%d.lean'%q,'w').write(HD+'\n'.join(LEAF[q::NP])+'end Count\n')
open('lean/Step.lean','w').write(HD.replace('import StepOut',''.join('import StepMid%d\n'%q for q in range(NP)))+'\n'.join(TOP)+'end Count\n')

print('cases',cnt)
