# largest equal S for N pairs, by exact linear programming on the counts (own route, no use of the formula): X-run law of k wrong of N, P-run likewise.
from fractions import Fraction as F
def best(N):
    # maximise 2(EM_X+EM_P)/N subject to E pairsum_X + E pairsum_P <= N(N-1)  (pairsum = M^2-N). By symmetry X and P alike; vertices: mixtures of two counts
    pts=[(N-2*k,(N-2*k)**2-N) for k in range(N+1)]; cap=F(N*(N-1),2); b=F(-N)
    for (m,q) in pts:
        if q<=cap: b=max(b,F(m))
        for (m2,q2) in pts:
            if q<=cap<q2: t=(cap-q)/F(q2-q); b=max(b,m+t*(m2-m))
    return 4*b/N
def formula(N): return min(F(N*N+N-2+2*m*m,N*m) for m in range(1,2*N+3) if (m+N)%2==1)
for N in list(range(1,13))+[20,50,100,1000]:
    a,b=best(N),formula(N); print(N,a,round(float(a),5),"formula agrees" if a==b else ("DIFFERENT",b), "smooth",round((8*(1+1/N))**.5,5))
