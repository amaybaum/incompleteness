# exact check of the bookkeeping of card 2: pi multiplies like the flips, all 16 flip behaviours differ,
# sign patterns of the laws with both directions (rig.out), premises F and K for the law with halves (half.py)
import itertools
bits={'1':(0,0),'x':(1,0),'p':(0,1),'y':(1,1)}; inv={v:k for k,v in bits.items()}
def mul(a,b): return ''.join(inv[tuple((u+v)%2 for u,v in zip(bits[s],bits[t]))] for s,t in zip(a,b))
gen={'x1':'x1','1x':'xx','p1':'pp','1p':'1p'}
pi={}
for m in itertools.product((0,1),repeat=4):
    k='11'; v='11'
    for e,(q,r) in zip(m,gen.items()):
        if e: k=mul(k,q); v=mul(v,r)
    pi[k]=v
print({k:v for k,v in pi.items() if k!=v}, 'behaviours:',len(set(pi)), 'own reverse:',all(pi[pi[k]]==k for k in pi))
print('pi keeps the number of y even or odd:',all(k.count('y')%2==v.count('y')%2 for k,v in pi.items()))
for l in open('rig.out'):
    if l.startswith('turns') and 'exchange 60' in l:
        t=int(l.split()[1]); r=dict(z.split('<-',1) for z in l.split(' :')[1].split())
        assert all(r[k].lstrip('-')==pi[k] for k in r)
        s={k:(-1 if v[0]=='-' else 1) for k,v in r.items()}
        assert s['y1']==s['yp'] and s['1y']==s['xy'] and s['yx']==s['py'] and s['yy']==s['px'] and s['xp']==1
        print('turn',t,'signs y1,y2,y1x2,y1y2:',s['y1'],s['1y'],s['yx'],s['yy'],'| y1y2 = turn*y1*y1x2:',s['yy']==t*s['y1']*s['yx'],'| y1=y2:',s['y1']==s['1y'])
src=open('half.py').read().split('def gen')[0]; exec(src)
print('halves: F holds',all(c==pi[k] for k in M for c,g in M[k]),'; K holds',all(c.count('y')%2==k.count('y')%2 for k in M for c,g in M[k]))
print('halves: y1 beside p2=+1, -1 is multiplied by',[sum(g*(1 if c=='y1' else b) for c,g in M['y1'] if c in('y1','yp'))/2 for b in(1,-1)])
