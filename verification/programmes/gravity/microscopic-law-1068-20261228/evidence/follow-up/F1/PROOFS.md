# F1: table of principles, and proofs (one author, no critic yet)
Files quoted: M = Main, S = SM, B = Substratum, G = GR (section numbers).

---
## 0. Table of all principles
Verdicts: **D** demands waves far weaker damped than sound; **d** contains them only as an unproved assumption about the *observer's* level; **A** allows; **X** disfavours or contradicts (reason given). "Inherited" = Theorem 2 shows that a strongly fading law satisfies it as well.

| Principle | Source, decisive words | Verdict |
|---|---|---|
| Axioms 1, 2; (xv) finite visible capacity; (xvi) one map iterated | M 1.2, 4.5. (xv) "stipulated, not derived" | A. No number of digits is given |
| Finite total system | M 1.2: "No restriction is imposed on its cardinality" | A |
| A2 one-to-one, determinism | B 3.1 | A (inherited) |
| A3/(ix) bounded links, (x) nearest neighbours | "adopted as the minimal local branch", S 4.1 | A (inherited; moving gas has reach 1) |
| A4/(xi) no centre | B 3.1 | A |
| **A5 linear rule** | "a named conditional assumption ... nonlinear updates are admissible", B 3.1 | **X** with the even count (last round: no isotropic waves) |
| (xiii) second-order form | "a posit of the selected lattice model ... not an axiom of OI", M 4.5 | A; the only known weakly fading law hasn't got this form |
| A6/(xii) background independence | "imposes no restriction on such a rule", M 4.5 | A |
| (vi)/E4 isotropy | "no spatial direction is preferred", B 3.1 | A; the known gas has direction-dependent *loss* (1 : 1/4 : 0) |
| **(iv) maximal entropy** | "the maximal-entropy invariant measure compatible with the observer's records", M 4.5 | **X** for plain alphabets in the class of section 2 (Theorem 3) |
| (v) hidden mixing, (EM), uniform erosion, (GT) | M 2.3, 3.4, 4.6: "a physical hypothesis ... not derived" | A, if the mixing time may grow with the region (Prop. 6). X if one rate is to hold for all sizes, but this then also forbids ordinary sound |
| (viii) sites | M 4.5 | A |
| (xiv) measurement independence, H-Bell, M1-B | M 3.3 | A (says nothing) |
| C1, C3, M1-T, C4 | M 1.3 | A (see 1b) |
| C2 | "what is required is that records persist, not that the hidden sector evolve slowly", M 1.3 | A. Demands *something* lasting; a frozen label will do |
| Approximate unitarity | M 3.2: bath-motion term O((tau_S/tau_B)^2) ~ 1e-64, but the other term "awaits the substratum interaction structure" | A. The open term is the loss in question |
| S = D = Q_fb (Born form of every finite law) | M 3.4 "every finite stochastic law" | A: holds for fading waves too |
| E1 unitary quantum mechanics | "to the precision tested", B 3.1 | d: *input from observation*; taken as exact for single photons it means zero loss |
| E2, E6, E7 | B 3.1 | A (say nothing) |
| E5 gravitational waves observed | B 3.1 | A: ordinary sound with Planck cells would do (1e-22 of a decay length for 100 Hz over 450 Mly) |
| E3 area bound; H-count; sigma; S3 | B 3.1, G 2.3, 3.1, 4 | A only with cells of some 24 Planck lengths; **X** at sigma = 1 (section 4) |
| **Alphabet-size hypothesis** | "is not proved for every observable", S 2.7 | **X** (section 3) |
| "q is a resolution parameter, so a sensible q -> infinity limit is required" | S 6.5 | A: a limit with loss is sensible too (Theorem 3) |
| "the field occupies only some eight letters whatever q may be" | S 6.5 | X for the many-valued route, if this field is the gas's number: width of order 1 |
| Affine relabelling x -> lambda x + c | S 2.7, B 4: "warrant remains open" | A (section 5) |
| T-invariance, reciprocity, detailed balance | S 5.1, 5.3; G 2.3 | A (inherited: Theorem 2) |
| Theorem 1's observer operator; H-hop, H-blind | S 4.1: "an operator whose relation to phi is assumed rather than derived" | d: zero loss is written in. No local quantity with finitely many values can obey it exactly (last round) |
| H-weight | "named, not adopted", S 3.1 | d at most |
| H-Hawking (ii) ground state, (iv) stable branch; H-spectrum, H-state | G 8.5, 2.3 | d: a *cold* state and lossless waves for the observer. (ii) is "open" |
| H-slope, H-balance, H-shell, H-energy, H-frame, H-orientation | G 2.3, 3.3 | A: statements on ratios of rates and on frames |
| H-BD, (FVB), (D1)-(D5), S1, S2, S4, H-local-lift, H-BG | G 3.2, 8.5, App. B | A (say nothing on loss) |
| H-scramble, H-decouple | G A.7 | A; formal conditions on a black hole's orbit |
| H-link, H-cust, H-spin', H-chi', H-top, H-det, H-observer-bundle, H-Y-vertex, baryon flow | S 4-8 | A (say nothing) |
| (NR), (REV), (IP), (IL), (T), (G1)-(G4), (R1)-(R6) | M 1.2-3.2 | A; "not adopted" or outside the ledger |
| State-dependent links | S 3.1 | A |
| Open coupling step G3 (gravity's equations) | G 6.2, 8.7 | A; not fixed |
| "Unified naturalness pattern" | S 8.8: small numbers should come from "a substratum symmetry, conservation law or geometric constraint" | X in spirit: a loss of 1e-27 from a table is a further unexplained small number |
| "solution-specific" values | S 8.3, 8.8 | A, but this is the opposite of a demand |
| Minimality | M 1.2 "minimal mathematical structure", S 4.1 "minimal local branch"; in no ledger | X (section 6) |

I searched the four papers with the filter (wording and all named hypotheses H-...). I didn't read every proof in them line by line. Lines removed by the filter weren't seen.

---
## 1. No structural principle demands waves at all
**Theorem 1.** Let Sigma be the set A2-A6, (iv), (viii)-(xiii), (xvi), cubic symmetry, T-invariance. Sigma doesn't imply that any local reading at two moments shows a wave with one speed in all directions, let alone a weakly fading one.
*Proof.* A model is enough. The basic rule x' = Sx - x_before mod q with the counting measure is OI's own instance of Sigma (B 3.1, S 4.1, 5.1; link data trivial for A6). For it no such wave exists (last round, Lean plus paper). QED
**1b.** C1-C4 don't help. C1 holds in both models below. C2-structural and C3 hold in every bijective faithful realisation (M 1.3). For C4 join the exactly decoupled swap (v,h) -> (h,v) to observer and hidden part: it satisfies C4 (M 1.3: memory of 1 bit) and changes nothing else. So no combination of C1-C4 with Sigma demands waves.
*Not covered:* E1 and the observer-level assumptions marked d. They contain the waves; they don't select a law that has them.

## 2. Even among laws that do have waves, nothing selects the weak ones
**Class K.** d >= 2. Cell state c in a finite set C (labels allowed), whole numbers n_a(c), a = +-1..+-d. A_i = n_i + n_-i, P_i = n_i - n_-i, E = sum A_i. A tick: a one-to-one table T on C that keeps E and all P_i; then slot a moves one cell along a. All states count equally. q_i = d A_i - E, q = (q_i), M = |C|.
Notation: E[...] with brackets, or in front of a square, is the average over states; E alone is the cell's sum.
**One-tick imperfection:** eta(T) = sum_c |q(Tc)+q(c)|^2 / (2 sum_c |q(c)|^2). It is 1 + <q,q.T>/<q,q>: 0 for perfect reversal, 1 for complete forgetting.
*Link to the loss (heuristic, from S3 and K3, there supported by simulation): nu(axis) = eta/(d(2-eta)).* It assumes that memory is lost by the same factor at every tick. **All theorems below are about eta.**

**Theorem 2 (coin).** Let F in K have a table T that is its own inverse and commutes with the cell's cube group. Give every slot one more bit that travels with the slot; let b be the parity of the 2d bits in the cell. New table: T if b = 0, nothing if b = 1. The new law F' is one-to-one, local, homogeneous, cubic, keeps E and P, keeps the even count, needs 2d more bits per cell, is T-invariant if F is, and eta' = 1 + eta/2 >= 1.
*Proof.* T' keeps b, so T'^2 = 1; b is symmetric in the slots, so T' commutes with the cube group. Half of the states do nothing and contribute |2q|^2, half contribute as before: eta' = (1/2)*2 + (1/2)*eta. *T-invariance:* let S be streaming and R the cell-wise exchange n_a <-> n_-a (central inversion, an element of the cube group), also on labels and register. RSR = S^-1, RTR = T. Theta = RT is an involution and Theta(ST)Theta = RT.ST.RT = R.T.S.R = T S^-1 = (ST)^-1. The same for T'. QED (Identity also checked on 3 random tables.)
**Corollary 2a.** No symmetry that commutes separately with T and with S and leaves added bits alone, and no quantity kept separately by T and S, can protect weak fading: F' has it as well. This covers sum, momenta and their diagonal sums, translations, cube group, T-invariance.
*Gap:* a principle that forbids added bits, or that acts only on the whole law, isn't covered.

## 3. Large q alone isn't enough
**Lemma 3a (Jensen).** For every table: eta >= 2 E|qbar|^2 / E|q|^2, qbar = E[q | E,P]. *Proof.* T permutes the states of each sector (E,P). So the average of q+q.T over a sector is 2 qbar. Jensen. QED
**Lemma 3b (fourth cumulant).** Let the numbers in the slots be independent, equally and symmetrically distributed about their mean, with central moments m2, m4, m6; k4 = m4 - 3 m2^2. Then
 eta >= 4 (1-1/d) k4^2 / { m2 [ 2m6 - 2m4m2 + 2(d-1) m2 (2m4 + 6m2^2) ] }.
*Proof.* q doesn't notice a common shift of all numbers, so centre them. Q = A_1 - E/d, phi = E P_1^2. E[phi Q] = (1-1/d)(E[A_1^2 P_1^2] - E A_1^2 E P_1^2) = (1-1/d)(2m4 - 2m2^2 - 4m2^2) = 2(1-1/d)k4. E Q^2 = 2(1-1/d)m2. E phi^2 = E[A_1^2P_1^4] + (d-1) 2m2 E P_1^4, which is the bracket. phi depends on (E,P) only, so E|E[Q|E,P]|^2 >= (E phi Q)^2/E phi^2 (Cauchy-Schwarz). All axes contribute equally. Insert in 3a. QED
**Theorem 3 (plain alphabet).** Every value 0..m-1 counts equally (OI's Z/q with the even count, or any number of labels that is the same for every value). Then **for every table and every m >= 2: eta >= 0.107 (d = 2), >= 0.083 (d = 3).**
*Proof.* m4/m2^2 = (3/5)(3m^2-7)/(m^2-1) <= 9/5, so |k4| >= 1.2 m2^2; m6/m2^3 = (9/7)(3m^4-18m^2+31)/(m^2-1)^2 <= 27/7 for m >= 2. Drop -2m4m2. Bracket <= m2^3 (54/7 + 19.2(d-1)). QED
**Exact optimum over all tables, d = 2, m -> infinity: eta_min = 2/5.** *Proof.* In a sector, Q is uniform on an interval with midpoint mu, up to sign min(|a-b|/2,|e|), with a = 2-|P_1|, b = 2-|P_2|, e = E/2 for numbers uniform on [-1,1]. The best one-to-one table sorts in opposite order (rearrangement inequality), Q -> 2mu - Q. So eta = 2E mu^2/E Q^2, E Q^2 = 1/3. For a > b: E[min(a-b,|2e|)^2 | a,b] = (a-b)^3/(3a) + (a-b)^2 b/a; a, b have density a/2 on [0,2]. Integration gives E mu^2 = 1/15. QED (discrete case converges: Riemann sums in 3a from below, sorting from above; not written out in detail.)
*Computed exactly:* m = 2, 3, 4, 8, 16, 32: 1.0000, 0.6667, 0.5500, 0.4375, 0.4094, 0.4023. d = 3, lower bound 3a: m = 2: 0.75, 4: 0.354, 15: 0.259. *Control:* bell-shaped weights: bound 2e-3, 2e-8, 4e-12 at s = 1, 1.5, 2 (d = 2).
**Meaning.** Weak fading needs unequal label numbers that make the distribution bell-shaped. For a target eta <= 4e-27 in d = 3 the bound (m4 -> 3m2^2, m6 -> 15m2^3) becomes eta >= k^2/27, k = k4/m2^2: **|k| <= 3e-13.** That is the tuning, in one number. In the ideal limit of real numbers zero imperfection forces exactly a bell curve: qbar = 0 makes A and P independent in each pair, and then Kac-Bernstein applies (*from memory, to be checked; nothing rests on it*).

**Theorem 4 (finite capacity has a price).** In K let the slots be independent with largest value N and next value N-g. (i) eta > 0 for every table. (ii) eta >= 1/(M max|q|^2).
*Proof.* (i) Sector E = 2dN - g, P_1 = -g, other P_i = 0: only slot +1 is below N. So all states of the sector have q_1 = d(2N-g) - (2dN-g) = (1-d)g != 0, and T can't reverse it. (ii) Some state has q+q.T != 0; it is a vector of whole numbers with sum 0, so |.|^2 >= 2. Divide by 2 sum|q|^2 <= 2M max|q|^2. QED
*Numbers, d = 3:* m states per slot, consecutive values: |q|^2 <= 96N^2 <= 24m^2, M = 48 m^6 (48 = register for the cube group). So eta >= 1/(1152 m^8). Target eta <= 4e-27 (cells of one Planck length) needs **m >= 830, about 10 binary digits per number.** This is a necessary condition only; the known law needs about 135.

**Theorem 5 (alphabet-size hypothesis).** Take it as a principle for a family in K with plain alphabets q = 2, 3, ..., and let eta (or a loss that depends on eta alone) count as an observable. Then eta(q) = eta(2) for all q; exactly eta >= 1 in d = 2 and >= 0.75 in d = 3. So the loss is that of ordinary sound. *Proof.* 3a at q = 2 (values above). QED
More generally, for any class: if the loss is an observable and doesn't depend on q, then it is either non-zero and the same for all q, so that capacity can't weaken it, or zero for every q. The first is ordinary sound or an unexplained pure number, the second is excluded in K by Theorem 4. A fixed alphabet and reach admit finitely many laws, so a common loss must belong to the finite set of values possible at q = 2.
*Laws with q-independent loss exist:* any law with inert added labels; plain alphabets for large q (eta -> 2/5). They fade like sound. The known weakly fading gas violates the hypothesis if its different widths s count as one "dynamics class". OI doesn't define that term, so one can evade the conflict by definition.

## 4. Capacity and GR's area law
**What the papers say.** "The count does not fix sigma: a mode with q internal states carries at most ln q" (G 3.1). epsilon = 2 sqrt(sigma) l_p, lattice spacing a = sqrt(6 sigma) l_p. "Every value quoted here and in the companion papers assumes sigma = 1 ... an assumption" (G 3.1). So the area law fixes the entropy per *area* (1/4 nat per l_p^2), not per cell.
**Assumptions.** (a) One gas slot = one boundary mode (single-link reading). (b) sigma = ln(states per slot), i.e. even count; labels included. (c) K3's formulas in d = 3: nu = 0.037/s^2, label loss 1/K (better table: not simulated). (d) 1 TeV, 450 million light years; the needed nu falls like 1/a.
| Case | Result |
|---|---|
| a = l_p | nu <= 6.5e-28; 43 + 90 digits, about 134 per number, 806 per cell |
| Area bound on one cube of side a: 6a^2/(4 l_p^2) nats | a = l_p: **2.2 digits**; a = 2.45 l_p (sigma = 1): **13 digits** |
| sigma = 1 without labels, bell shape | s = 0.66, nu about 0.09: too large by 26 powers of ten |
| sigma = 1, any table in K (Thm 4, m = e) | eta >= 3e-7, nu >= 5e-8: too large by 20 powers of ten |
| Self-consistent with the area law | sigma = 98, **a = 24 l_p**, 141 digits per number, 848 per cell |
So the many-valued route contradicts Planck-size cells and sigma = 1, **not** the area law itself. If (b) is dropped (labels carry no area entropy: an energy-independent constant is allowed in H-count, G 2.3), sigma can be smaller; E3 read as a bound on the *number of states* (B 4, Corollary (i)) doesn't allow that.
**Second pressure, from OI's own text.** The lattice coefficient of direction-averaged Lorentz violation is -0.133 sigma; quoted bound for cosmic-ray protons: 1e-3 (S 3.1, "under their assumptions"; the interacting theory isn't decided). It needs sigma <= 0.0075. sigma = 98 exceeds the bound by a factor 13,000; sigma = 1 already by 130.
**By-product (independent of fading).** Read literally for every region, E3 conflicts with the even count for every q: entropy grows with volume, R^3 against R^2. The papers apply E3 to the horizon.
**Which observations need weak fading?** Loss exponent for nu = 1, a = l_p: 100 Hz gravitational waves 3e-22; background radiation 0.02; green light over 450 Mly 9,000.

## 5. Symmetry and conservation
- Conservation of E and P gives gapless sound. Theorem 2 shows that it doesn't protect from fading.
- T-invariance: same.
- Shift symmetry x -> x + c (S 2.7, warrant open): the linear basic rule has the largest one possible, adding *any* of its solutions. In the even count it still has no isotropic waves. In an even or warm state shift symmetry protects gaplessness, not lifetime.
- The basic rule has very many exact quadratic invariants (S 4.2). They come with linearity, hence without isotropic waves.
**So OI has none that is known to protect.** Weakest kind known to me elsewhere (*from memory, to be checked; no recommendation*): a broken continuous (shift) symmetry **together with a state of lowest energy**, i.e. an exactly kept energy that is never negative and almost no heat. Phonons in a cold superfluid then fade like k^5 in d = 3 (Beliaev), beyond the 3.6 needed. Lorentz invariance of the ground state does more: no loss at all. Both need a cold state, against posit (iv) unless the observer's records restrict the energy.
**Proposition 5a (exact squares don't replace the table; d = 2).** If a law in K keeps E, P and the sum of all n_a^2 in each cell, then for any invariant weights eta >= 2 E[Q^2; E odd]/E Q^2, which tends to 1 for wide smooth weights. *Proof.* sum n^2 = (A_1^2+A_2^2+P_1^2+P_2^2)/2, so Q^2 is kept and Q -> +-Q. -Q means exchanging A_1 and A_2; A_i has the parity of P_i, and for odd E these differ. So Q stays. QED (Computed: 1.0000 at s = 2.) So energy with single-cell steps gives the bell curve but spoils the reversal.

**Proposition 6 (fast mixing against lasting waves).** Let u be a local density with u.F - u = -sum D_i J_i, J local, even count, E u = 0 and non-zero variance per volume. For a box Sigma of side l let K be Main's compressed one-tick map. Then (EM) needs N >= c l, c > 0 independent of l.
*Proof.* g = sum_x f(x/l) u(x), f smooth, vanishing near the edge, so that g depends on Sigma only; Kg = P(g.F) with P the averaging onto Sigma, so |Kg - g| <= |g.F - g|. |g|^2 is of order l^d. g.F - g = sum (D_i f)J_i has squared norm of order l^(d-2) (finite range of correlations). K is a contraction, so |K^N g - g| <= N|Kg - g| <= (N C/l)|g|. (EM) requires |K^N g| <= |g|/e, hence N >= l(1-1/e)/C. QED
So mixing at one rate for *all* region sizes contradicts every conserved local density, ordinary sound included. Mixing with a time growing at least like l is compatible with both. (EM) notices what leaves the region, not what fades; it doesn't separate weak from ordinary fading. If a global rate 1/tau_B is assumed for all hidden modes with tau_B ~ 1e17 s (M 1.3), waves may live that long; 450 million years are 1.4e16 s.

## 6. Minimality
No minimality principle stands in the posit ledger. If "simplest" means fewest states, it selects q = 2 or little more, hence strong fading (Theorem 3), and in any case fewer than Theorem 4 requires. If it means shortest description, the table isn't costly: "bell-shaped label numbers, s = 2^43" is a short program. This reading doesn't exclude the table, but it doesn't prefer it to s = 1 either.
