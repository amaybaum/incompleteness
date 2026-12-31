"""Dimension count for the corollary in both_yes_proof.md. Simple Jordan cells: rank r, dim r + b r(r-1)/2; r=2: any b>=1; r=3: b in 1,2,4,8; r>=4: b in 1,2,4.
A pair with joint states fixed by separate questions has dim dA*dB and rank rA*rB. Which pairs of simple cells of rank >= 2 allow a simple pair cell?"""
def cells(R,B): return [(r,b,r+b*r*(r-1)//2) for r in range(2,R) for b in (range(1,B) if r==2 else (1,2,4,8) if r==3 else (1,2,4))]
C=cells(60,400); hit=set()
for i,(r,b,d) in enumerate(C):
    for s,c,e in C[i:]:
        R=r*s; x=d*e-R; q=R*(R-1)//2
        if x%q==0 and x//q in (1,2,4): hit.add((b,c,x//q))
alike={h for h in hit if h[0]==h[1]}
print("two alike cells that fit (b, b, b of the pair):",sorted(alike)); print("unlike cells also fit by accident:",sorted(hit-alike)); print("all as expected" if alike=={(2,2,2)} else "look: more than the complex case fits")
