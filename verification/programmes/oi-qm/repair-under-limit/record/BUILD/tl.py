import sys; from chain import *; import tn; from tn import rank
A=Lw.contents(); nb=5; w=sys.argv[1]
def lim(seed,trip):
    r.seed(seed); X=places(nb); cnt=[0]
    def probe(): cnt[0]+=1; return np.zeros(1,np.int8)
    chain(nb,3,probe,[[np.zeros(1,np.int8)]*10]*nb,X=X,trip=trip); NV=1+10*nb+cnt[0]; k=[1+10*nb]
    def u(): v=np.zeros(NV,np.int8); v[0]=r.randrange(3); v[k[0]]=1; k[0]+=1; return v
    C=[]
    for b in range(nb):
        z=A[r.randrange(729)]; c=np.zeros((10,NV),np.int8)
        for i in range(10): c[i,0]=z[i]; c[i,1+10*b+i]=1
        C.append(c)
    W,X,end,ns=chain(nb,3,u,C,X=X,trip=trip); s=Chain(W,NV,lin=True); s.trip=trip
    for _ in range(end): s.step()
    e=np.eye(NV,dtype=int); S=[];XP=[]
    for b in range(nb):
        o=1+10*b; S+=[sum(G[k][j][0]*e[o+2*j+1]-G[k][j][1]*e[o+2*j] for j in range(5)) for k in range(4)]; XP+=[sum(e[o+2*j] for j in range(5)),sum(e[o+2*j+1] for j in range(5))]
    out=[]
    for t in [X[0]+3*0+2*64+44]+[x+2*64+44+20 for x in X]:
        F=[np.r_[0,f[2][1:]].astype(int) for f in s.facts if f[0]<=t]; K=S+F
        base=rank(np.array(K)); per=[2-(rank(np.array(K+XP[2*b:2*b+2]))-base) for b in range(nb)] if t in (X[0]+172,X[-1]+192) else None
        out.append((len(F),2*nb-(rank(np.array(K+XP))-base),per))
    print('C3 blocks',nb,'unknown start digits',NV-1,'three copies' if trip else '','; (token facts so far, record digits that are facts, per block) before question 1, after question 1..5:',out,flush=True)
for sd in range(int(sys.argv[1]),int(sys.argv[2])): lim(sd,sd%2==1)
