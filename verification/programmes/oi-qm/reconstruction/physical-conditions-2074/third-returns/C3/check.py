from fractions import Fraction as F
# 1. one triple: angle 0 weight 3/8, angles +-beta weight 5/16, cos beta=-3/5 (irrational by Niven)
c=F(-3,5); T=[F(1),c]; P=lambda t,L:None
for k in range(2,301): T.append(2*c*T[-1]-T[-2])
coef=[F(3,8)+F(5,8)*t for t in T]
print("circle: surviving harmonics k=1..300:",[k for k in range(1,301) if coef[k]==0])
tr=[F(1,3)+F(2,3)*(1 if k%3==0 else F(-1,2)) for k in range(1,16)]
print("regular triple: surviving harmonics k<=15:",[k+1 for k,v in enumerate(tr) if v==0]," pair+regular triple:",[k+1 for k,v in enumerate(tr) if v==0 and (k+1)%2])
# 2. sphere: |v_l|^2 = sum w_i w_j P_l(n_i.n_j)
def leg(t,L):
    p=[F(1),t]
    for l in range(1,L): p.append(((2*l+1)*t*p[l]-l*p[l-1])/(l+1))
    return p
def surv(w,G,L=40):
    tab={g:leg(g,L) for r in G for g in r}
    return [l for l in range(1,L+1) if sum(w[i]*w[j]*tab[G[i][j]][l] for i in range(len(w)) for j in range(len(w)))==0]
o=F(1); d=2*c*c-1
print("sphere, triple 3/8,5/16,5/16: surviving degrees<=40",surv([F(3,8),F(5,16),F(5,16)],[[o,c,c],[c,o,d],[c,d,o]]))
h=F(-1,2); print("sphere, regular triple:",surv([F(1,3)]*3,[[o,h,h],[h,o,h],[h,h,o]]))
print("sphere, antipodal pair:",surv([F(1,2)]*2,[[o,-o],[-o,o]])[:6],"...")
z=F(0); print("sphere, orthogonal axes (Gleason frame):",surv([F(1,3)]*3,[[o,z,z],[z,o,z],[z,z,o]]))
# 3. S=4 world silent for all antipodal pairs and all regular triples: f affine on each hexagon coset
cos60=[F(1),F(1,2),F(-1,2),F(-1),F(-1,2),F(1,2)]
A0=A1=cos60; B0=cos60; B1=[-v for v in cos60]   # two cosets
ok=all(f[j]+f[(j+3)%6]==0 and f[j]+f[(j+2)%6]+f[(j+4)%6]==0 for f in (A0,A1,B0,B1) for j in range(6))
S=sum(F(1,2)*abs(A0[j]+A1[j]) for j in (0,3))+sum(F(1,2)*abs(B0[j]-B1[j]) for j in (0,3))
print("hexagon world: silent",ok,"S=",S)
