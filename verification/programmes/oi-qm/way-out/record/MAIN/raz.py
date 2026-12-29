# Store: hidden P in GF(2)^N. Each use: public a (fresh), output b=<a,P> kicks a record.
# Control F: schedule a_t fixed and known beforehand -> one running digit predicts output N+1 (as Lean Linear).
# Test R: a_t fresh uniform, known only at use; attacker keeps k reduced equations (k(N+1) bits).
import random, sys
random.seed(int(sys.argv[1]) if len(sys.argv)>1 else 1)
def dot(a,P): return bin(a&P).count('1')&1
def control(N,trials=2000):
    ok=0
    for _ in range(trials):
        P=random.getrandbits(N); A=[random.getrandbits(N) for _ in range(N+1)]
        # find c with sum c_i a_i = a_{N+1} over first N (fixed schedule: computed BEFORE seeing outputs)
        # first t<=N whose a_t lies in the span of the earlier ones (exists: N+1 vectors in N dims)
        basis={}
        for t,a in enumerate(A):
            v,c=a,0
            for piv in sorted(basis,reverse=True):
                if v>>piv&1: v^=basis[piv][0]; c^=basis[piv][1]
            if v==0: break
            basis[v.bit_length()-1]=(v,c^(1<<t))
        run=0
        for i in range(t): run^=((c>>i)&1)&dot(A[i],P)   # ONE running digit, coefficients known beforehand
        ok+= run==dot(A[t],P)
    return ok/trials
def stored(N,k,T,trials=200):
    hit=0;tot=0
    for _ in range(trials):
        P=random.getrandbits(N); rows=[]  # list of (vec,b) reduced, at most k
        for t in range(T):
            a=random.getrandbits(N); v,b=a,0
            for (r,rb) in rows:
                if v>>(r.bit_length()-1)&1: v^=r; b^=rb
            out=dot(a,P)
            if v==0: hit+= (b==out); tot+=1
            else:
                tot+=1; hit+=0.5   # guess
                if len(rows)<k:
                    vv,bb=v,b^out
                    rows=[( (r^vv,rb^bb) if r>>(vv.bit_length()-1)&1 else (r,rb)) for r,rb in rows]+[(vv,bb)]
                    rows.sort(key=lambda x:-x[0].bit_length())
    return hit/tot
for N in (12,16):
    print(f"N={N} control fixed schedule, one running digit: first dependent output (at most N+1) predicted in {control(N):.3f}")
    for k in (N//4,N//2,3*N//4,N-2,N):
        print(f"N={N} fresh a, attacker keeps {k} equations ({k*(N+1)} bits): right {stored(N,k,4*N):.3f} over the first {4*N} uses (0.5 = guessing)")
