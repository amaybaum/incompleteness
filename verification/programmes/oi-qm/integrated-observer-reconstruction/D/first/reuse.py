"""Extra serial controls using exact arithmetic from checks.py."""
from math import comb
from checks import F,SIG,X,Y,Z,product,joint,run,coin,vd,tv,local_ghz,mobius,serial_local

def coupled_history(m,angle,y,keep_pairs):
    # Same arm and marker variables as the single-use history in checks.one.
    # Save the second contact's updated tag in a hidden register before x,y.
    V,D = vd(m)
    c,s = angle
    assert c >= 0
    gap = max(F(0), c+D*abs(s)-1)
    u = c if keep_pairs else c-gap/2
    v = D*abs(s)-gap if keep_pairs else D*abs(s)-gap/2
    q = {k:F(0) for k in product(SIG,repeat=3)}
    for k,eta,z1,z2,t in product(SIG,repeat=5):
        w = coin(V,k)*coin(D,eta)/8
        if w == 0:
            continue
        tag = eta*z1
        r = k*t
        tag *= z2
        hidden_copy = tag
        j = -r*hidden_copy
        H = (V*c+k*u)/(1+k*V)
        L = v*(1-abs(H))/(1-u) if u < 1 else F(0)
        for a in SIG:
            q[r,a,k if y==Z else tag] += w*coin(H+j*(L if s>=0 else -L),a)
        # Remove the hidden copy with the same tag before undoing the contact.
        assert hidden_copy*tag == 1 and tag*z2 == eta*z1
    assert tv(q,serial_local(m,angle,y,keep_pairs)) == 0

def late_first(m,angle,y):
    # Retiming control. r is fair yet set AFTER the last phase is known.
    V,D = vd(m)
    c,s = angle
    q = {k:F(0) for k in product(SIG,repeat=3)}
    for k,j,a,r in product(SIG,repeat=4):
        w = coin(V,k)/2 * coin(k*c,a)
        if w:
            h = -a*j*D*s/(1+a*V*c)
            q[r,a,k if y == Z else j] += w*coin(h,r)
    assert tv(q,joint(run(2,m),(Y,angle,y))) == 0

def conditional(m,prefix,final,y,keep_pairs):
    # Prior clicks use the kick k, chosen once. Last click can also use
    # the independent X tag j. Earlier angles are fixed for this test.
    V,D = vd(m)
    n = len(prefix)+1
    c,s = final
    C = abs(c)
    pred,model = {},{}
    for h in product(SIG,repeat=n-1):
        w = {k:coin(V,k) for k in SIG}
        d = D
        for r,(a,b) in zip(h,prefix):
            d *= r*b/2
            w = {k:w[k]*coin(k*a,r) for k in SIG}
        p = sum(w.values())
        vh = (w[1]-w[-1])/p if p else F(0)
        dh = d/p if p else F(0)
        if p:
            assert vh**2 + dh**2 == 1
        else:
            assert d == 0
        signed = ((-1)**(n//2))*dh*s if n%2==0 else F(0)
        b = abs(signed)
        gap = max(F(0),C+b-1)
        u = C if keep_pairs else C-gap/2
        v = b-gap if keep_pairs else b-gap/2
        for a,mr in product(SIG,repeat=2):
            key = (*h,a,mr)
            if y == Z:
                pred[key] = w[mr]*coin(c*mr,a)
            else:
                pred[key] = p*(1+a*c*vh+a*mr*signed)/4
            model[key] = F(0)
            for k,j in product(SIG,repeat=2):
                if not w[k] or mr != (k if y==Z else j):
                    continue
                H = (vh*C + k*u)/(1+k*vh)
                G = v*(1-abs(H))/(1-u) if u<1 else F(0)
                mean = (H if c>=0 else -H) + j*(G if signed>=0 else -G)
                model[key] += w[k]/2 * coin(mean,a)
    exact = joint(run(n,m),(*prefix,final,y))
    assert tv(exact,pred) == 0
    err = tv(exact,model)
    if keep_pairs and y==Z:
        assert err==0
    # Simultaneous bound for every number of preceding equatorial readouts.
    factor = 2 if keep_pairs else 4
    assert (1+factor*err)**2 <= 1+D*D
    return err

def block_bound(n,p):
    # Compare the exact upper tails of the two binomials, optimizing over k.
    tail_l = tail_t = F(0)
    best = (F(0),0)
    for k in range(n,-1,-1):
        tail_l += comb(n,k)*F(3,4)**k*F(1,4)**(n-k)
        tail_t += comb(n,k)*p**k*(1-p)**(n-k)
        best=max(best,(tail_t-tail_l,k))
    assert tail_t==tail_l==1
    return best

def boundary():
    # Mixed marker on the GHZ boundary, (V,D)=(5/6,1/2).
    for axes in product((X,Y,Z),repeat=3):
        p = joint(run(2,(F(1),F(0))),axes)
        t = joint(run(2,(F(3),F(1))),axes)
        target = {k:(p[k]+5*t[k])/6 for k in p}
        assert tv(target,local_ghz(F(5,6),F(1,2),axes)) == 0

def main():
    boundary()
    print('mixed GHZ boundary V=5/6 D=1/2, all 27 settings exact')
    th = mobius(F(1,3))
    nt=nr=nc=0
    for m in [(F(1),F(1)),(F(3),F(1)),(F(1),F(0))]:
        V,D = vd(m)
        for angle in (th, (th[0],-th[1]),X,Y,(-th[0],th[1])):
            for y in (X,Z):
                late_first(m,angle,y)
                nt+=1
                if angle[0] >= 0:
                    for keep in (True,False):
                        coupled_history(m,angle,y,keep)
                        nc+=1
        for prefix in ((Y,), (th,), (X,), (th,Y), (Y,Y,Y), (th,Y,(-th[0],th[1]))):
            for y,keep in product((X,Z),(True,False)):
                conditional(m,prefix,th,y,keep)
                nr+=1
    print('timing controls',nt,'prefix checks',nr,'shared history checks',nc)
    for p in (F(79,100),F(85,100)):
        d,k = block_bound(100,p)
        print('100 blocks p',p,'threshold',k,'TV lower bound floor in millionths',d*1000000//1)

if __name__=='__main__':
    main()
