# Sanity checks for the independent assessment. Read-only scratch arithmetic; no repository data is used.
import numpy as np, itertools, math
rng = np.random.default_rng(20261216)
def unit(n):
    v = rng.normal(size=(n,3)); return v/np.linalg.norm(v,axis=1,keepdims=True)
def nrm(v): return v/np.linalg.norm(v,axis=1,keepdims=True)
N = 4_000_000
print("== 1. additive-kick qubit (Kochen-Specker statistics)")
# preparation along m: lam = dir(m + u), u uniform on the sphere; measurement along n: sign(lam.n)
m = np.array([0,0,1.0])
for th in (0.3, 1.0, math.pi/2, 2.2):
    n = np.array([math.sin(th),0,math.cos(th)])
    lam = nrm(m + unit(N))
    p = np.mean(lam@n > 0)
    print(f"  theta={th:.3f}  P(+)={p:.4f}  cos^2(theta/2)={math.cos(th/2)**2:.4f}")
print("== 2. one shared hidden unit vector, measured at two wings")
def run(a,b,lam):
    A = np.sign(lam@a)
    lam2 = nrm(A[:,None]*a[None,:] + unit(len(lam)))   # back-action of the first measurement
    B = -np.sign(lam2@b)
    return A,B
def E(a,b,lam):
    A,B = run(a,b,lam); return np.mean(A*B), np.mean(B)
a0=np.array([0,0,1.0]); a1=np.array([1.0,0,0])
b0=np.array([1,0,1.0])/math.sqrt(2); b1=np.array([-1,0,1.0])/math.sqrt(2)
lam = unit(N)
vals = {}
for (x,a) in ((0,a0),(1,a1)):
    for (y,b) in ((0,b0),(1,b1)):
        e,mb = E(a,b,lam); vals[(x,y)] = e
        print(f"  x={x} y={y}  E={e:+.4f}  -a.b={-(a@b):+.4f}  Bob marginal mean={mb:+.4f}")
S = abs(vals[(0,0)]+vals[(0,1)]+vals[(1,0)]-vals[(1,1)])
print(f"  |CHSH| = {S:.4f}   2*sqrt(2) = {2*math.sqrt(2):.4f}")
print("== 3. same rule out of equilibrium: biased shared vector")
lamb = nrm(unit(N) + np.array([0,0,0.8]))            # not uniform
for (x,a) in ((0,a0),(1,a1)):
    A,B = run(a,b0,lamb)
    print(f"  Alice setting {x}: Bob marginal mean = {np.mean(B):+.4f}")
print("  Bob's marginal depends on Alice's setting => signalling when the hidden law is not uniform")
print("== 4. fine-grained uncertainty constant zeta and the CHSH ceiling 8*zeta-4")
for name,z in (("both conjugates known (pair-ready)",1.0),("stabilizer / toy bit",0.75),("Euclidean ball (qubit)",math.cos(math.pi/8)**2)):
    print(f"  {name:38s} zeta={z:.4f}  CHSH ceiling={8*z-4:.4f}")
print("== 5. qutrit phase space: non-affine uniform law is not a quantum state")
w = np.exp(2j*np.pi/3)
X = np.roll(np.eye(3),1,axis=0); Z = np.diag([1,w,w**2])
def Wop(a,b):  # Weyl operator, odd d: tau^{ab} X^a Z^b with tau = w^{2^{-1}} = w^2
    return (w**(2*a*b))*np.linalg.matrix_power(X,a)@np.linalg.matrix_power(Z,b)
A0 = sum(Wop(a,b) for a in range(3) for b in range(3))/3
def Aop(a,b): return Wop(a,b)@A0@Wop(a,b).conj().T
ops = {(a,b):Aop(a,b) for a in range(3) for b in range(3)}
print("  phase-point operators: Hermitian", all(np.allclose(o,o.conj().T) for o in ops.values()), " trace 1", all(abs(np.trace(o)-1)<1e-9 for o in ops.values()))
def rho(S): return sum(ops[s] for s in S)/len(S)
for name,S in (("affine line {(0,0),(0,1),(0,2)}",[(0,0),(0,1),(0,2)]),("non-affine {(0,0),(1,0),(0,1)}",[(0,0),(1,0),(0,1)])):
    ev = np.linalg.eigvalsh(rho(S)); print(f"  {name:34s} eigenvalues {np.round(ev,4)}")
print("== 6. zeta for laws on a q x q phase space with point mass at most 1/q")
for q in (2,3,5,7):
    # maximise P(c=0)+P(p=0) subject to mass<=1/q per point: fill (0,0) then row/column points
    best = (1 + 1/q)/2
    print(f"  q={q}: classical-epistemic ceiling {(best):.4f}   conjugate-basis quantum value {(1+1/math.sqrt(q))/2:.4f}")
print("== 7. current-value records are isotropic under the additive step")
q=3; L=4
Aadj = np.zeros((L,L),int)
for i in range(L): Aadj[i,(i+1)%L]=1; Aadj[i,(i-1)%L]=1
M = np.block([[np.zeros((L,L),int), np.eye(L,dtype=int)],[-np.eye(L,dtype=int), Aadj]])%q   # (p,c)->(c,Ac-p)
Om = np.block([[np.zeros((L,L),int), np.eye(L,dtype=int)],[-np.eye(L,dtype=int), np.zeros((L,L),int)]])
ok=True; Mt=np.eye(2*L,dtype=int)
for t in range(13):
    rows = Mt[L:,:]                      # functionals c_i(t) as rows on the time-0 state
    br = (rows@Om@rows.T)%q
    ok &= not br.any()
    cur_prev = np.vstack([Mt[L:,:], Mt[:L,:]])   # c_i(t) together with p_i(t)=c_i(t-1)
    Mt = (M@Mt)%q
print("  all brackets of same-time current values vanish for t=0..12:", ok)
print("  bracket of c_0(t) with c_0(t-1) (two-time record):", int((cur_prev[0]@Om@cur_prev[L])%q), "(non-zero => not isotropic)")
