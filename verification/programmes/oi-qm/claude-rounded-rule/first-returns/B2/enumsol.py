import subprocess,sys,itertools,os
args=sys.argv[1].split(); nmax=int(sys.argv[2]); pre=sys.argv[3]; seedlim=sys.argv[4]
p='enum_tmp.cnf'
subprocess.run(['./gen',p]+args,check=True,stdout=subprocess.DEVNULL)
m=[list(map(int,l.split())) for l in open(p+'.map').read().split('\n') if l]
par=int(args[13]) if len(args)>13 else 2
h=m[0]; w=h[:3];T=h[3];d=h[4:7];sg,M,q,c,V=h[7:12]
bg=c if q else M
lits={tuple(r[:4]):r[4:] for r in m[1:]}
txt=open(p).read(); head,body=txt.split('\n',1); nv,nc=map(int,head.split()[2:4])
blocks=[];orb=0;sols=0
# lateral symmetries y,z of box (d along x), and sign (|u| rule is odd away from the ends)
def ims(sol):
    out=set()
    for fy in (0,1):
        for fz in (0,1):
            for sw in ((0,1) if w[1]==w[2] else (0,)):
                for s in ((1,-1) if not q else (1,)):
                    if par<2 and ((fy and w[1]%2==0)!=(fz and w[2]%2==0)): continue
                    r=[]
                    for (t,x,y,z),v in sol.items():
                        y2=w[1]-1-y if fy else y; z2=w[2]-1-z if fz else z
                        if sw: y2,z2=z2,y2
                        r.append(((t,x,y2,z2),v if s==1 else V-v))
                    out.add(tuple(sorted(r)))
    return out
for it in range(nmax):
    with open(p,'w') as f:
        f.write(f'p cnf {nv} {nc+len(blocks)}\n'+body+'\n'.join(blocks)+('\n' if blocks else ''))
    r=subprocess.run(['cadical','-q','-t',seedlim,p],capture_output=True,text=True)
    if r.returncode!=10: print('stop:', 'UNSAT = complete' if r.returncode==20 else 'TIMEOUT'); break
    tr=set()
    for l in r.stdout.split('\n'):
        if l.startswith('v'): tr.update(map(int,l[1:].split()))
    sol={k:sum(1 for a in L if a in tr) for k,L in lits.items()}
    I=ims(sol); orb+=1; sols+=len(I)
    for im in I:
        cl=[]
        for k,v in im:
            L=lits[k]
            if v>0: cl.append(-L[v-1])
            if v<V: cl.append(L[v])
        blocks.append(' '.join(map(str,cl))+' 0')
    with open(f'pat/{pre}{orb}.txt','w') as g:
        g.write(f'{T} {d[0]} {d[1]} {d[2]} {sg} {q} {c}\n')
        for (t,x,y,z),v in sorted(sol.items()):
            if v!=bg: g.write(f'{t} {x} {y} {z} {v-bg}\n')
print(args,'orbits',orb,'solutions',sols)
os.remove(p);os.remove(p+'.map')
