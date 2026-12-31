# D3 proofs
Places 1..d (d>=2 joined by junctions). phi, chi in C^d: one-carrier fields of two sources. P_kl = weight (rate) for clicks at k and l, k<=l; "weight" means before dividing by the total.

## X. One free number remains: exchange visibility v
Hypotheses.
X1 one carrier: field phi, junctions act by U(d), click weight |phi_k|^2 (complex case of H/H2, taken over).
X2 P_kl is a quadratic function of phi with chi fixed, and conversely (one-source pair rule, H2 T6, applied to each source separately); the phase of either source alone is irrelevant. NO rule for joint alternatives and no joint field is assumed.
X3 clicks don't say which carrier: a junction acts by the same U on both sources; P_kl is unchanged under phi<->chi; phase knobs right before the counters don't matter.
X4 sources placed at m,n give clicks at m,n only, weight 1 if m≠n; all P_kl>=0.
X5 two clicks are conserved: sum_{k<=l}P_kl is unchanged by every junction.
Claim. There is one real number v in [-1,1], the same for all places, with
  P_kl=|phi_k chi_l|^2+|phi_l chi_k|^2+2v Re(phi_k chi_l conj(phi_l chi_k)) (k<l),  P_kk=(1+v)|phi_k chi_k|^2,  total=|phi|^2|chi|^2+v|<phi,chi>|^2.
Proof. By X2 P_kl=<phi x chi|E_kl|phi x chi> with E_kl Hermitian (product vectors determine it). Phase knobs: E_kl links only |mn> with |nm>. X4 fixes the diagonal of E_kl (k<l): 1 on |kl>,|lk>, 0 elsewhere. If |mn>,|nm> have diagonal 0, positivity on products forces their link to be 0, since its phase can be chosen freely. The link v_kl of |kl>,|lk> is real by exchange symmetry, |v_kl|<=1 by positivity. E_kk is a multiple of |kk><kk|. X5: N=sum E_kl commutes with all UxU, so N=alpha+beta*SWAP (Schur-Weyl). Read off: alpha=1, beta=v_kl for every pair, and E_kk=1+v. Converse: the formula satisfies X1-X5 for each v. QED
So the pair rule holds for joint alternatives with amplitudes phi_k chi_l and phi_l chi_k, at visibility v: a fixed mixture, weights (1+v)/2 : (1-v)/2, of boson-like and fermion-like. v=0: separate carriers.
Corollary (strict independence). If the total is |phi|^2|chi|^2 for all pairs, i.e. each source always delivers whatever the other does, then v=0. Exchange IS the fact that sources feeding the same place change each other's success.

## Y. Exchange decides CHSH
Lab A has places A1,A2, lab B has B1,B2, each with its own junction and counters. phi=(A1+B1)/sqrt2, chi=(A2+B2)/sqrt2 (orthogonal: total 1). Outcome = which place clicked.
From X: one click in each lab with probability 1/2 for every setting; there the correlations have strengths (v,v,-1), so the largest CHSH of these runs is 2sqrt(1+v^2) <= 2sqrt2. The quantum bound here is just |v|<=1, i.e. counts >=0.
All runs: score +1 whenever a lab doesn't see exactly one carrier. The other half of the runs (two in one lab, none in the other) scores 1 always, so
   **S_all = 1+sqrt(1+v^2) > 2 exactly when v≠0**; 1+sqrt2 for v=±1; v=3/4 gives 5/2 and 9/4 exactly.
v=0: for ANY phi, chi, not only these, S<=2. Then P is the product rule for two separate carriers, and each carrier (weight |phi_A|^2 in A, the rest in B) has setting-independent lab and local statistics there. Mixture of products. QED

**Selection loophole.** Selected runs alone prove nothing in general: hidden strategies that click only for some settings reach 4 (C2, T4). Here: suppose a local hidden description with choice-independent start and n_A+n_B=2 in every run, for every setting pair. Then n_A(l,x)=2-n_B(l,y) for all x,y, so n_A doesn't depend on x: the selected ensemble is the same for all settings and S<=2 on it. [Lean: count_setting_free, selected_le_two for deterministic strategies.] So conserved total count closes the loophole. S_all needs no selection and no conservation [Lean: all_runs_le_two]. With losses only S_all is safe; for v=±1 and counter efficiency h, S_all=h^2(1+sqrt2)+2(1-h)^2, above 2 iff h>4/(3+sqrt2)=0.906 (this scoring; counters must tell 1 from 2).
Other assumptions of the Bell statement: separate regions, free choice, sources prepared before the choice.

## Z. UNEXPECTED: v=+1 follows from one-source facts plus graininess
Hypotheses.
Z1 steady sources: fields add, psi=phi+chi, junctions linear, click rate |psi_k|^2 (one-carrier rule).
Z2 the pair rate W_kl (k≠l) depends only on the total fields psi_k, psi_l at the two counters, not on phase knobs right before them.
Z3 two sources, one feeding only k, the other only l, give independent clicks.
Z4 grains: a weak source with random phase is, run by run, a mixture of definite numbers of carriers; numbers of the two sources are independent; the one-carrier part can be produced by itself and is described by the same phi.
Claim: "one carrier from each source" obeys X with v=+1. Hence (Y) CHSH>2 is attainable.
Proof. Z2+Z3: any values psi_k,psi_l occur in Z3's situation up to a relative phase that doesn't matter, so W_kl=|psi_k|^2|psi_l|^2 always. Give the sources scales s,t and average over their relative phase. By Z4 the coefficient of s^2 t^2 is the weight of one carrier from each: |phi_k chi_l|^2+|phi_l chi_k|^2+2Re(phi_k chi_l conj(phi_l chi_k)). That is v=+1. (check2.py; k=l gives (1+v)=2, with the analogous rule.) QED
No joint field is postulated. Z1-Z3 alone hold for classical waves, which are Bell-local; Z4 is what they lack: they can't deliver exactly one grain. Z4 alone holds for v=0 carriers; they lack Z2 (each source's carriers would have to be counted by separate fields). So wave addition and exact graininess together exclude every local hidden description (under Y's assumptions).
Fermion-like carriers violate Z1/Z2: no steady sources with adding fields.

## W. Exchange doesn't give full interaction
For v=±1, two independently emitted carriers have joint field phi_k chi_l ± phi_l chi_k, a matrix of rank <=2. Junctions act by M->U M U^T and keep the rank. A Bell pair with one carrier in each lab for certain is a 4x4 matrix with two invertible off-diagonal blocks: rank 4. So junctions alone never make it, and pair motions UxU are only the non-interacting ones. An extra process is needed.

## V. What selects v?
Not X. Worlds: v=0 (separate carriers, Bell-local); 0<v<1 (an unseen label agreeing with probability v). Candidate premise "certain counts are complete": all preparations with surely one carrier at k and one at l are the same accessible state. It excludes |v|<1 ONLY with a further premise: a count that checks "one at each" and leaves the two exchange parts otherwise alone. Then phi_k chi_l=phi_l chi_k yields the purely symmetric part, the opposite sign the antisymmetric part; both exist if |v|<1; a 50/50 junction gives coincidence 0 and 1 (and 1/2 for sources at k,l): different states with equal counts. Without that count (e.g. it absorbs and re-emits) every |v|<1 is consistent.
