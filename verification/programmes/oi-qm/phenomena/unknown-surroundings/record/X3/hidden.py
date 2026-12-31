"""endless reader in random unknown surroundings (density rho ahead only, 8x8 columns, heights 3..H): how much does its later timing say about the past bits?"""
from phase import *
rho=float(sys.argv[1]); NS=int(sys.argv[2]); H=int(sys.argv[3]); rng=np.random.default_rng(int(sys.argv[4]))
al=[(s,x,y,z) for s in (0,1) for x in range(-2,6) for y in range(-2,6) for z in range(3,H+1) if (x+y+z+s)%2==0]
S=[]; sd=0
for i in range(0,NS,250):
    st=[tuple(al[k] for k in np.nonzero(rng.random(len(al))<rho)[0]) for _ in range(250)]; a,b=go(st,20,rng.integers(0,2,(1,20)),M=7); S.append(a[:,:,0]); sd|=b
S=np.concatenate(S); alive=S!=99
def mi(lab):                                   # surroundings unknown: joint law of (past label, shift or death)
    C=[Counter(S[:,lab==b].ravel().tolist()) for b in (0,1)]; n=sum(C[0].values()); return sum(m/(2*n)*log2(2*m/(m+C[1-w][q])) for w in (0,1) for q,m in C[w].items())
p=np.arange(8); both=alive.all(1); dep=np.array([len(set(r.tolist()))>1 for r in S])
print(f"rho {rho} heights 3..{H} sets {NS} margin touched {bool(sd)}: later bits read (constant shift) {alive.mean():.3f}; for all 8 pasts {both.mean():.3f}; of these the timing depends on the past {(both&dep).sum()/max(both.sum(),1):.3f}; known surroundings: past bits kept in the timing, average {np.mean([(lambda c:-sum(v/8*log2(v/8) for v in c.values()))(Counter(r.tolist())) if b else 0 for r,b in zip(S,both)]):.3f}; unknown: bit 0 {mi(p&1):.4f} bit 1 {mi(p>>1&1):.4f} bit 2 {mi(p>>2&1):.4f} (chance level about {5/(2*np.log(2)*8*NS):.4f})",flush=True)
