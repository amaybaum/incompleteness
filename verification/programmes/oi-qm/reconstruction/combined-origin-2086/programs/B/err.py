import numpy as np, itertools, math
s=1/math.sqrt(2)
one=[np.array(v,complex) for v in((1,0),(0,1),(s,s),(s,-s),(s,1j*s),(s,-1j*s))]
nm=['a',"a'",'n',"n'",'y',"y'"]
P=[np.array([[0,1],[1,0]],complex),np.array([[0,-1j],[1j,0]]),np.diag([1.,-1]).astype(complex)]
T=np.eye(8,dtype=complex)[[0,1,2,3,4,5,7,6]]
# all 60 pure toy (stabiliser) states of two cells
CN=np.eye(4)[[0,1,3,2]];H=np.array([[s,s],[s,-s]]);Sg=np.diag([1,1j])
key=lambda v:tuple(np.round(v*np.exp(-1j*np.angle(v[np.argmax(np.abs(v)>1e-9)])),6)+0)
def close(seed,gates):
    S={key(seed):seed};todo=[seed]
    while todo:
        v=todo.pop()
        for g in gates:
            w=g @ v;k=key(w)
            if k not in S:S[k]=w;todo.append(w)
    return list(S.values())
I=np.eye(2);two=close(np.eye(4,dtype=complex)[0],[CN,np.kron(H,I),np.kron(I,H),np.kron(Sg,I),np.kron(I,Sg)])
g3=[np.kron(CN,I),np.kron(I,CN)]+[np.kron(np.kron(a,b),c) for a,b,c in((H,I,I),(I,H,I),(I,I,H),(Sg,I,I),(I,Sg,I),(I,I,Sg))]
three=np.array(close(np.eye(8,dtype=complex)[0],g3));print(len(two),len(three))
prod=np.array([np.kron(np.kron(a,b),c) for a in one for b in one for c in one])
readp=np.array([np.kron(a,b) for a in one for b in one]);read2=np.array(two)
def scan(inp,rd,tag):
    out=(inp @ T.T).reshape(-1,2,2,2);best=[(0,),(0,)];
    for c in range(3):
        o=np.moveaxis(out,c+1,1).reshape(-1,2,4)          # kept cell first
        x=np.einsum('iab,jb->ija',o,rd.conj())
        w=(abs(x)**2).sum(2); m=sum(abs(np.einsum('ija,ab,ijb->ij',x.conj(),p,x)) for p in P)
        r=np.where(w>1e-9,m/np.maximum(w,1e-9),0); i=np.unravel_index(r.argmax(),r.shape); best[0]=max(best[0],(r[i],w[i],c,i))
        ex=m-w; v=np.where(ex>1e-9,.25/(.25+ex),1); i=np.unravel_index(v.argmin(),v.shape); best[1]=max(best[1],(1-v[i],r[i],w[i],c,i))
    print(tag,'| largest |x|+|y|+|z|:',best[0],'| least three-cell visibility:',1-best[1][0],best[1][1:])
scan(prod,readp,'single starts and readings');scan(three,read2,'any toy start, joint toy reading')
# control: without the decision nothing exceeds 1
T0=T;T=np.eye(8,dtype=complex);scan(three,read2,'control, no decision');T=T0
# the described test
psi=T @ np.kron(np.kron(one[2],one[2]),one[0]);x=np.einsum('abc,a,c->b',psi.reshape(2,2,2),one[2].conj(),one[0].conj())
print('test: weight',(abs(x)**2).sum(),[ (x.conj()@p @ x).real for p in P])
def H_(S,m): return min(math.comb(S,S//2),2*sum(math.comb(S-1,j) for j in range(m+1)))
for S in(4,6,8,12,20,100):
    row=[S]
    for m in(2,3,S):
        N=H_(S,m)+1;q=math.sin(math.pi/N)**2;row.append((N,(math.sqrt(1+q)-1)**2,math.ceil(math.log2(N-1))))
    print(row,'complete tests',(1-math.cos(math.pi/S))/18.4,1/(12*S))
