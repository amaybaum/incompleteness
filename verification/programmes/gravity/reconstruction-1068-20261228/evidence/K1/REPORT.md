# Critic K1 on streams E and D

Programs: `k1.py`, `k2.py`, `k3.py` (1.3 s in total). "Paper" means derived by hand here.

| Claim | Verdict |
|---|---|
| E2 reach theorem | CORRECT WITH A CHANGED STATEMENT; can be made stronger |
| E2, horizons | CHANGED: strict support only; cubic case already in the corpus |
| D1 floor, D2 response | CORRECT |
| D3 fast-fading states | CORRECT once "nonzero density" is added |
| D5 transport | CORRECT as a count; nothing about entropy is shown |
| E5 one ratio | CORRECT, except its discrete-time point: CHANGED |
| E6 two ratios | CORRECT |

## 1. E2: reach theorem

**Steps 1–5 hold.**
**Step 6 holds.** It is Hopf's boundary lemma.
**Step 7 holds.** Use a disc in the upper half-plane away from discriminant zeros. Irreducibility then makes Q linear.
**"All but finitely many" holds.** The polytope contains the ball of radius c, so a touching point lies inside a facet. This needs c > 0 and d ≥ 2.

**Faults in the statement**
1. *The hypothesis excludes the reference law.* At k = 0 the cubic wave law has U = [[2,−1],[1,0]], a Jordan block. Its powers grow: 20 at t = 10, 200 at t = 100. So "bounded powers" fails for every scalar second-order law with ω = c|k|. The proof only needs "no eigenvalue of modulus above 1".
2. *R(n), read from the rule's neighbours, need not be the true reach.* Counterexample: U = [[0,W²],[1,0]], W a two-dimensional unitary walk. Along an axis R = 2, but true reach and wave speed are both 1. So "in every direction with c < R(n) influence outruns the waves" is false.
3. *"Branch smooth at zero" isn't needed.*

**Corrected, stronger statement (paper).** Let all eigenvalues of U(k) have modulus ≤ 1 for real k. Let p_j be the coefficients of det(z − U(k)), h_j the support function of the shifts in p_j, and V(n) = max_j h_j(n)/j. Then:
- the reach after t ticks is tV(n) up to a constant;
- an eigenvalue touching modulus 1 has group speed ≤ V(n) there;
- equality at one point means no dispersion on that line;
- if c > 0 is the same in all directions and d ≥ 2, then c < V(n) in all but finitely many directions.

*Proof changes.* Root bounds give |z| ≤ Ce^{κV}. Cayley–Hamilton bounds the reach above; growth of the largest root bounds it below. V is again the support function of a polytope. An eigenvalue 1 − ic|k| + o(|k|) has a Puiseux series starting at power 1. It continues to imaginary k, which is all step 6 needs.

*Check.* 4,000 random damped matrix laws obey the bound. Unstable laws exceed it by construction.

V(n) is the speed of a flat front, not the distance along a ray. The exceptional directions are the same for both.

**New?** For long waves, c ≤ R(n) is the Courant–Friedrichs–Lewy condition. The scalar case is Bernstein–Szegő. The cubic case is in *Main* line 457 and *GR* line 668 ("not on a generic horizon normal"). The strict matrix result is new to me: good, but modest.

**Horizons.** Strictly true for exact real values, but small. Plane kick along an axis:

| Ticks | Share of squared signal ahead of ct | Ahead of 1.05 ct |
|---|---|---|
| 100 | 4.8% | 6·10⁻⁴ |
| 1,000 | 1.7% | 7·10⁻¹⁷ |
| 10,000 | 0.85% | rounding level |

This is a thin leaking layer, not a sizeable failure. *GR*'s boundary lemma (line 128) already uses the graph cone. The theorem says nothing about finite alphabets.

## 2. D1 and D3

**D1: correct,** re-derived.
**D3: correct.** I checked the chain rule, the error ε(D), the edge terms, the second difference (range 2D) and the Dobrushin step.

*Change:* write "no isotropic **nonzero** density". A product state has density 0 in every direction.
*Wording:* what is necessary is a slow tail of a **worst-case** influence, not of ordinary correlations.

**Extension (paper; needs its own check).** Take independent random variables, each copied to a finite cluster of cells, of any size and with any tail. If the density is finite and nonzero, it's never isotropic. *Reason:* each cluster adds the width of a polytope. The operator (Laplacian + 2) on the sphere turns this into a positive measure on finitely many arcs. Countably many arcs have area zero; isotropy needs a uniform measure. So r⁻³ sketches built from shared bits can't work, however they're tuned.

**Importance:** the most useful negative result here.

## 3. D2: local response

**Correct.** For a generic normal the first-order change is exactly zero. Infinite size must come before small slope, as stated. Elementary, but it hits patch-by-patch arguments directly.

## 4. E5 and E6

**E5 (i)–(iii): correct,** short linear algebra. *Undeclared input:* each mode carries whole quanta of fixed energy. That is close to F4.

**E5, discrete time: wrong as worded.** Ticks define each frequency only up to 2π/τ. *Counterexample:* A + B → C with frequencies 0.8, 0.8, 0.6 in units of 2π/τ. Relabel C as 1.6. Frequency is then kept exactly, and e = aω works with a ≠ 0.

*Corrected:* a nonzero universal ratio is possible exactly when whole numbers m_x exist such that every process strictly keeps ω_x + 2πm_x/τ (not all zero). This fails for 2A → 2B with 2(ω_B − ω_A) = 2π/τ, and for such scattering inside one continuous band. So the worry survives there, not in general.

**E6: correct.** I rebuilt all 24,576 states: one-to-one, energy the only non-trivial additive kept function. But "frequency" is an inner clock rate that isn't exchanged. It refutes "a shared store is enough", not resonant exchange.

## 5. D5: transport density

**Metric: not smuggled in.** It comes from the steps. Isotropy follows because a symmetric 2-tensor with cubic symmetry is a multiple of the identity (textbook).
**Time: supplied.** t sets size and accuracy; nothing selects it. The report admits this.
**Entropy: not shown.** "Entropy per carrier" is put in by hand. For D's own untagged carriers I bounded the information that the outside at time t has about the inside at time 0.

*Bound (paper):* information ≤ −ln det(1 − K*K), K being the step law from inside to outside, whatever ρ is. Leading term: 1/(16π²σ²) per area, σ² = t/6.

| t | Carriers crossing / ρ | Leading term of bound (nats per area, axis) |
|---|---|---|
| 4 | 0.263 | 0.0063 |
| 64 | 1.290 | 0.00058 |
| 256 | 2.600 | 0.00015 |

The count grows like √t; the information **falls** at least like 1/t. So D5 gives an isotropic flux, and an entropy only for permanently labelled carriers. It doesn't support "a repair needs an entropy that is collected over many steps". An outside that keeps records at every tick isn't covered by my bound.

## 6. The rest, briefly

| Claim | Verdict |
|---|---|
| E1, E7 | CORRECT; elementary |
| E3 | CORRECT. Stability of the hiding law is provable without a grid: with u = 1 − cos k, D = Σu/4 + Σu²/32 − Σ_{i<j}u_iu_j/48, in [0, 1.625] |
| E4 | CORRECT in its class; 1/4, −1/5 and 12η(B_axis − B_body) re-derived |
| D4 | CORRECT; ratios reproduced by recursion at m = 1 and 0.1. The m² ln m² part: UNDECIDED, a fit only |
| D6 | Equal filling reproduced on two other grids; the rest not checked |
| D7 | CORRECT for one step and an independent inside |
| D8 | Formulas CORRECT; counts not rerun |
| Fluctuating boundary (P7) | CORRECT |
| Irregular networks | UNDECIDED; argued only |

## Biggest gap
Neither stream has an *entropy* that is isotropic and of a selected size. D has a flux, E a freedom.
