# Proofs, direction 4 (one author, unreviewed)
**Setting (S0).** Continuous space, d=3. Responding variables Z=(z,ζ) (canonical pairs), matter kinds a with own pairs. For each rate N(x), H[N]=∫N h generates the motion; h = h_R(Z)+Σ h_a(matter a; z). ζ_j below: Z_j := N∂_jM − M∂_jN. p_a[ξ]=∫ξ^i p_{ai} shifts matter a: {φ,p[ξ]}=ξ·∂φ. ≈ : on the allowed set.
**(U)** Matter reads only z, undifferentiated, and not ζ. h_R contains ζ undifferentiated and z with at most two derivatives.
**(M)** Cone per kind: {h_a[N],h_a[M]} = ∫γ_a^{ij}(z) p_{ai} Z_j. Example: h=½π²+½γ^{ij}∂φ∂φ (γ enters with its density factor). In words: energy flow = γ·momentum.
**(C)** Allowed set: h≈0 at every place, plus whatever its preservation for every N forces.
**(R)** Rich matter: each kind has the time-reversed of each state; given values of z, h, p at a place are compatible with an open set of stresses T^{ij} = −2∂h_m/∂g_ij/√g. (Several scalar fields with a potential do.) Allowed states exist for the matter used (solvability).

## 1. One cone (Theorem 1)
**Under S0, U, M, C, R: γ_a=γ_b for all kinds, at every reachable z.**
*Proof.* Cross terms: {h_R[N],h_a[M]} = −∫ N(∂h_R/∂ζ) M(∂h_a/∂z), no derivative on N or M by U. It is symmetric in N,M, so it cancels in {h[N],h[M]}. Kinds a,b share no variables. So
 {h[N],h[M]} = Q_Z[N,M] + Σ_a∫γ_a^{ij}p_{ai}Z_j, Q_Z:={h_R[N],h_R[M]}, a function of Z only. (1)
Take allowed Z with matter in a and b, p_a=f, p_b=−f (same profile, opposite rate; reversed state of b). Reverse both: h_a,h_b,Z unchanged, p_a+p_b=0 unchanged, so also allowed under h≈0. C needs (1)=0 in both, or a further constraint that removes one of them. In the first case Q_Z = −∫(γ_a−γ_b)fZ = +∫(γ_a−γ_b)fZ, so (γ_a−γ_b)^{ij}f_i=0 for all f. ∎
*The other case:* (1) as a new constraint would force ∫(γ_a−γ_b)fZ to a function of Z: relative energy flow between kinds is then fixed by the responding field. (R) is meant to exclude this: p_a isn't a function of Z on the allowed set.
**Necessary: U.** *Counterexample.* Take a law that doesn't depend on the choice of slices, with metric G and a responding clock field T, u=∂T/|∂T|. Kind 1 moves in G^{μν}, kind 2 in G^{μν}+(1−c₂²)u^μu^ν (signature −+++, up to a factor). General covariance gives h≈0, p≈0 with clocks freely movable, all energy its own source, two cones. u enters h₂ with derivatives or partners of T: U fails. (Known type: Einstein–aether, khronometric theories.) Two *fixed* unequal metrics fail by section 2.

## 2. The metric must respond (Theorem 2)
Let γ be the common cone, g its inverse (c=1). Q_Z is antisymmetric, linear in N, M with at most two derivatives, so after partial integration Q_Z=∫V^jZ_j, V=V(Z). Then (1) forces for all Z_j the **new constraint** P_i := p_{mi}+R_i ≈ 0, R_i=g_ijV^j. (Moncrief–Teitelboim 1972 in GR.)
**Claim.** If P≈0 and h≈0 are preserved without a further constraint on matter, then **{g_ij,R[ξ]} = £_ξ g_ij**. So g can't be fixed, nor a function of variables that commute with R.
*Proof.* Moving φ,π,g,N together changes nothing: {h_m[N],p_m[ξ]} = −∫N(∂h_m/∂g_ij)£_ξg_ij − h_m[£_ξN]. Also {h_m[N],R[ξ]} = ∫N(∂h_m/∂g_ij){g_ij,R[ξ]}; {h_R,p_m}=0. So
 {h[N],P[ξ]} = −½∫N√g T^{ij}({g_ij,R[ξ]} − £_ξg_ij) + (function of Z), using h_m≈−h_R.
By R, T^{ij}(x) varies in an open set at fixed Z. The bracket must vanish. ∎
*Fixed g:* then ∫N√gT^{ij}£_ξg_ij=0 for all N, ξ, i.e. all stresses vanish (or are frozen to given functions).
**Corollary (no free constant).** Under this algebra {h[N],P[ξ]}≈−h[£_ξN]. A start with h=c(x)≠0 isn't preserved as such: D1's free constant of the start is gone. A constant energy density must appear as a term Λ√g in h.
**Why U matters again: a trap.** Any ordinary relativistic field theory in flat space can be written with place variables X^A(x) and partners; h=h_m+Π_An^A, P=p_m+Π_A∂X^A. All clocks move separately, the algebra is the right one, one cone, h≈0. But there is no attraction and no curvature. The total energy is −∫Π·n, not a surface flux. Here g_ij=∂X·∂X contains *derivatives* of the variable: U fails. **So points (i)–(iii) of the coordinator alone don't force gravity. The metric itself must be the variable.** With X^0 only this is close to D1's offset field.

## 3. Form of h_R
**Textbook (provisional):** Hojman–Kuchař–Teitelboim 1976: if g_ij and its partner are the only responding variables and h_R, R satisfy this algebra, then h_R is that of GR with free G and Λ (d=3, conditions as in their paper).
**Proved here in a smaller class.** h_R = (a/√g)(π_ijπ^ij−λπ²)+√g f(R), f'≠0. Write ϖ^{ij}=π^{ij}−λπg^{ij}, F=f'. Terms without derivatives of N, M cancel.
Q_Z = 2a∫ϖ^{ij}[ (second-derivative part of N,(MF)) − swap ] with ND_iD_j(MF)−MD_iD_j(NF)=D_i(F Z_j)+Z_iD_jF, minus g_ij × trace. Result, up to total derivatives, with ϖ̃^{ij}=ϖ^{ij}−g^{ij}trϖ = π^{ij}+(2λ−1)πg^{ij}:
 |Q_Z| = 2a|∫Z_j(F D_iϖ̃^{ij} − ϖ̃^{ij}D_iF)|.
It is a multiple of D_iπ^{ij} alone (needed by section 2, since only −2D_jπ^{ij} shifts g by £_ξg, up to functions of g) iff λ=½ and F=b constant. Then {h_R[N],h_R[M]} = 2ab∫Z_jD_iπ^{ij} = −ab·R[Z], R_i=−2D_jπ^j_i. Matching (1): **ab=−c².** ∎
*Computed (br2.py, spectral, random fields):* ratio to ∫Z_jD_iπ^{ij}, a=b=1: 2.000000 five times for λ=½, f=R; spread 4.6–7.1 for λ=1; 1.2–1.5 for λ=1/3; 1.7–2.2 for f=R+0.3R².

## 4. First law from the generator (Theorem 3)
**Hypotheses.**
(a) H[N,N^i]=∫(Nh+N^iP_i)+outer term E generates the motion; E is what makes the variation well defined for N→1. (b) h=0=P. (c) *Settled:* N, N^i exist under which g,π and matter fields stand still (up to gauge of charges). (d) Inner edge where N=0, N^i=0 in the co-rotating frame, all fields and N smooth, ∂_nN=κ. (e) h = k(g,π)+b√gR+h_m, where **k is any function without derivatives**, matter reads g undifferentiated, constraints of charges as usual; P=−2Dπ+p_m.
**Claim.** For every small change that keeps (b): dE−ΩdJ−ΦdQ = Kκ dA, **K=−2b**, if κ is uniform (otherwise K∫κ d(dA)).
*Proof.* 0=δ∫(Nh+N^iP_i). By (c) all bulk terms vanish. Edge terms: k gives none. √gR gives ∮[N(D^jδg_ij−D_iδg) − (D^jN δg_ij − D_iN δg)]n^i. At the inner edge N=0, D_iN=κn_i, there remains κ∮q^{ij}δg_ij = 2κδA. The shift gives −2∮N^iδπ_i^jn_j: zero inside, −ΩδJ outside. Charge constraints ∂·𝓔=ρ give ΦδQ, Φ=potential difference between edge and far away. The outer edge is δE by definition. Hence δE−… = −2bκδA. ∎
*Checked (fl.py, sympy):* edge term 2κ d(area) with radial and angular changes; charged round family (m,q): dE−Φdq=κdA/8π in both directions, Φ=q/r₊ read from the electric field, not from the relation.
**Not used:** closing of the algebra, value of λ, sign or form of k, one cone, Einstein's evolution equations, F1, F3, F4, F7, F8. *Only the static part of h matters.* So for λ≠½ the relation holds too, for whatever settled states exist: **the first law of settled boundaries doesn't imply general relativity.**
**One cone enters through κ.** If kind a has speed c_aN, its e-folding rate is c_aκ, so it would read K/c_a. One K for all signals needs one cone.
**With sections 2–3:** K=−2b=2c²/a. The first-law constant and the inertia of space are one number, and K>0 ⇔ a>0. (GR: a=16πG, b=−1/16πG, c=1.)

**What is needed of h (converse part).** At a regular edge only terms with a *second* derivative in h contribute (coefficient of ∂_nN). General: dE−work = κ·Θ, Θ=∮θ_A(ψ)δψ^A, θ from the second-derivative terms.
- No second derivatives in h: **dE−work=0 for every regular causal boundary.** The boundary can't take up energy. This covers D1's vector law with regular fields; its own static boundaries are singular (D=∂u diverges), and there κ=0.
- √gF(ψ)R with a field ψ: Θ=−2bδ∮F dA. "Area" with one K fails unless F is constant on boundaries.
**Limits.** Needs an edge where the clock rests (N=0 with regular fields); boundaries formed late by collapse lack it, there one needs the focusing law. First order only.

## 5. Net with ticks
Rule x_n(t+1)=F(states at t within reach r). Heights τ_n; pushing n by one tick is allowed if the needed neighbour values are kept.
**Free (proved, known for asynchronous automata):** the pushed state is a piece of one history, fixed by the start. So the result depends only on the heights, not on the order: pushes commute.
**That is the wrong algebra.** Commuting pushes give no shift, no momentum constraint and no metric. The heights τ_n−τ_m are kept: the net itself is D1's offset field (or X^0 of section 2). By Theorem 2's trap this holds for worlds without gravity.
**Missing:** (1) a generator h_n with an additive conserved sum; (2) states that don't record heights and places on the net; (3) the distances as variables; (4) h with second differences of them. A shift by a fraction of a cell isn't a map of a fixed net, so the algebra of section 2 can hold at best for long waves *(argued)*.
