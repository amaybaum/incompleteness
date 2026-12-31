# K1 OWN (written before opening L, R1, C; T18 taken as given)
Notation: T=SO(d)xSO(d), G0 = identity component, readings M*=(1+V1)(1+V2), V1,V2 vector reps.
Lemma A (no T18): state with both marginals pure (u,v) is the product. P(-u,w)=0 gives C(u,w)=v.w, likewise C(w,v)=u.w; for x=C(u',v'):
(1-cos s)(1+cos t)+x sin s sin t>=0 for all s,t forces x=0. So a law on M that keeps all marginals fixes all products, hence is the identity.
**1.1 TRUE (mod T18).** If Lie(G)>so+so apply T18 to G0 (E empty kills d=2) => d=3 complex, body = two-qubit body; symmetries of it = (anti)unitary.
Else g normalises T. d>=3: g permutes V1,V2 (dims), after exchange/O(d)xO(d) it is a sign on each; Lemma A => identity. d=2: weights
(+-1,0),(0,+-1),(+-1,+-1), only signed permutations keep the set; then phases on V1,V2 are turns; Lemma A. So g would be local/exchange. Contradiction.
CHANGE: g t g^-1 is non-local for SOME turn (of either cell), not for every t: CNOT (Z x 1) CNOT = Z x 1. For either cell some axis works, because
if g SO(3)_1 g^-1 were local then so would its centraliser's image, g would normalise T. Premise silently used: g affine; body preserved by turns.
**1.2 TRUE (mod T18).** W = smallest G0-invariant space containing M*; T18 to G0 on W: local, real (d=2), complex (d=3).
Local: G0=T x K, K trivial on M* => by NC trivial => G0=T, G normalises T, keeps the T-nontrivial part, so M* invariant, V*=M*, 1.1 argument => every law local. Contradiction.
Real: X x 1 in G0 is a one-cell reflection on M*, flips JxJ. Contradiction with the reflection clause.
Complex: W=1+15. If gW!=W, T is trivial on gW, normal closure of T gives PU(4) on W alone, conjugate gives laws acting on gW alone: against NC. So V*=W=M*.
REMARKS: (i) NC contains C* as its special case (a turn is a law that looks like a turn), so "NC instead of C*" is wrong: it is C* extended to all laws. (ii) The word
REFLECTION does precisely the job of the energy/odd-d condition; without it: real or complex. It is tailor-made: in the real pair the flip of JxJ is the natural action of a genuine one-cell reflection.
(iii) under "a non-local law exists", NC <=> nothing hidden matters, i.e. equals local tomography of the relevant numbers a posteriori.
**1.3 TRUE.** exp(t XxJ) at pi/2 = XxJ; (XxJ)(1xJ) = -Xx1; conj: Z->-Z, X->X on cell 1, JxJ -> -JxJ.
**1.4 TRUE (mod T18).** pages = distinct gW. All-or-nothing: G0=TxK in the local case; T1^g, T2^g ideals of G0, V1V2 is moved by both, so either both stay in T or both in K
(d=2: weight gchi1+gchi2 would have T- and K-part, impossible; d=4 ok since V1V2 involves all four su(2)). Real/complex: W=1+irreducible. T^g acts on page g only => pages independent.
Second page costs at least (d+1)^2-1 = d^2+2d. n=1 + local page => no non-local law. "matter" must mean: smallest G-invariant space containing M*.
**1.5 TRUE.** C_N=Phi^N(C) decreasing, limit D contains all products (Lemma A), Phi(D)=D, D full-dimensional => |det|=1 => Phi(C)=C. Converse trivially true: the premise is EQUIVALENT
to reversibility (given local tomography), so "derived" = an operational restatement.
Eigenvalue: f eigenfunctional, |lam|^N sup_C|f| >= sup_products|f|; ratio <= |c|+... : |c|+||M||<=1, |a|+|b|<=1, ||T||<=1 => <= d+1 <= d+2. OK, d+2 not sharp.
Robust: limit states s_uv for 36 axis pairs; they lie in D; need them affinely spanning. Deviations: a_perp,b_perp<=2 sqrt e; T_u'v=a_u'+-4e, T_uv'=b_v'+-4e,
|T_u'.|<=2 sqrt2 sqrt e (conditional states). Largest coefficient of a vanishing functional: 1-4e <= (8 sqrt2+8)sqrt e+O(e) impossible for e<~1/400. So 1/2100 is safe, not sharp.
**1.6 TRUE (1.5+1.1).** Built in: turns are reversible AND continuous on the linked pair; Phi affine, the same each time, closed pair; "for ever"; local tomography; ball. "Reversibility not assumed" is formally right, but the
sharpness premise is equivalent to it. "Not trivial" must exclude turns, reflections, exchange AND their products (not e.g. an irreversible non-local contact: that is excluded by sharpness).
**1.7 TRUE.** H^2=C^4 quaternionic, C^4xC^4 = complexified R^16; Sym^2(16)=136=6*6+10*10; body = real 16x16 densities, SO(16) irreducible on traceless part so all 100 matter; turns act on 10x10 = adj x adj, against C*.
Product states exist (rank 4 projector /4), not pure.
