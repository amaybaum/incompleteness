from sympy import Matrix, eye, kronecker_product as k, zeros, Rational as R
J=Matrix([[0,-1],[1,0]]);X=Matrix([[0,1],[1,0]]);Z=Matrix([[1,0],[0,-1]]);I=eye(2)
P0=(I+Z)/2;P1=(I-Z)/2
g=k(P0,I)+k(P1,J)
assert g.det()==1 and g*g.T==eye(4)
T=g*k(X,I)*g.T; assert T==k(J,J) or T==-k(J,J); print("T(c)=",'+' if T==k(J,J) else '-',"JxJ")
assert all((T*k(a,b)).trace()==0 for a in(I,X,Z) for b in(I,X,Z))
r=Matrix([[R(16,25),R(12,25)],[R(12,25),R(9,25)]]) # rational sharp state
assert J*r*J.T==I-r
cx=k(P0,I)+k(P1,X); assert cx.det()==-1 and k(cx,I).det()==1
w=(I+X)/2; assert X*w*X==w
# affine F2: closure of 2-bit laws on 3 bits: is x-controlled law ever blank+recording?
import itertools
S=list(itertools.product((0,1),repeat=3)); idx={s:i for i,s in enumerate(S)}
gens=[]
for i,j in itertools.permutations(range(3),2):
  gens.append(tuple(idx[tuple((s[q]^s[i]) if q==j else s[q] for q in range(3))] for s in S))
for i in range(3): gens.append(tuple(idx[tuple(s[q]^(q==i) for q in range(3))] for s in S))
seen={tuple(range(8))};fr=list(seen)
while fr:
  n=[]
  for p in fr:
    for h in gens:
      c=tuple(h[p[i]] for i in range(8))
      if c not in seen: seen.add(c);n.append(c)
  fr=n
print("affine group",len(seen))
bad=both=0
for p in seen:
  if all(S[p[i]][0]==S[i][0] for i in range(8)):
    d=[S[p[idx[(0,)+y]]][1:]!=S[p[idx[(1,)+y]]][1:] for y in itertools.product((0,1),repeat=2)]
    both+=1; bad+= any(d) and not all(d)
print("contacts keeping x:",both,"with record and blank:",bad); assert bad==0
