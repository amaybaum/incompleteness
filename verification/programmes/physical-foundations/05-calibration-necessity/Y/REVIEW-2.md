# Critic Y, phase 3. E/DEEP, D/FIRST, X/PROOFS-2, D/DEEP
H holds / N narrower / F fails / K known. Computing: chk3.py, 0.03 s. [Main] not read; points that hang on it are named.

## Summary
| Item | Verdict |
|---|---|
| E A1-A3 (premise W) | H as mathematics; W is the conclusion plus stationarity; "necessary" N |
| E A4 | H for finite one-to-one laws |
| E B1, B2 | H; B2's law keeps the weight. B2 is not an energy-exchange example |
| E "mixture of shells has ratio 1" | H |
| E "the missing step is fixing the total energy" | N: one of several routes, and largely named in GR (K) |
| D master formula | algebra H; incomplete: contradicts D's own P4 |
| D P1, P3, P5, P6 | H (P5 with REVIEW-1's conditions) |
| D P2 (tree) | N: only for two levels, or for one microscopic step |
| D P4 | H in equilibrium; GR's 1-delta is another case, not wrong |
| D P7 | H, but empty beyond "limits exist" |
| D P8 | H in its model |
| D P9 | first case H; second case N (consistent rewriting, needs composition) |
| X7 | N; D's threshold correction is right |
| D three rotations | Lean H; its "cleanest case" has only two horizons |
| D DEEP section 4, moving-hole row | F where it uses E4's v^2 |

## 1. E/DEEP
**W.** Two clauses: P is stationary; the probe's odds in P are the wanted number. For a two-state cut stationarity makes ratio = odds. So W's second clause IS the ratio for any stationary weight; A2 is that identity read back. E says so in "Attempts" 1, yet "one premise does the work of five" sounds like more. Fair wording: five premises were one route to the odds; W names the odds.
**Not necessary in general.** *Counterexample (computed):* hidden states 1,2,3 with fixed prior 1/4,1/2,1/4; moves D1->U3, U3->U2, U2->D1, rest fixed. One-to-one, one-step ratio 1/2, but no product weight p x mu is kept (D1->U3 needs odds 1, U2->D1 needs 1/2, and U3->U2 needs equal priors). So a thermal ratio under a fixed prior doesn't imply that this prior belongs to a kept weight. "Necessary" holds only among kept weights.
**A4.** Correct: invariance under a finite bijection is equality of weight along each move. Limits: finite, one-to-one, strictly positive. It doesn't cover B1/B2 (K is infinite there).
**B1.** Correct. **B2.** The swap of h1,h2 conditioned on h0 keeps independent equal-odds bits; dropping v and shifting gives the same product again. So the weight is kept: PROVED, and deep.py agrees on 4-site events. But v's energy is erased and h0 is copied in, whatever v was. No energy e passes between probe and horizon, so W's clause "odds = change of s_H" has no meaning in B2. It shows invertibility isn't needed for the RATIO, not for the CALIBRATION. The headline "neither finiteness, nor invertibility ... enters" should say this.
**B3.** Right and important; GR L104 says it in words (E concedes).
**Mixture of shells.** Correct for a product space with uniform weight.
**"Missing step: fix the total energy."**
- GR names most of it: L58 "restrict it to a conserved energy shell"; H-count includes finite total and shell; L102 says shell weight and fixed prior differ and need "a different projection theorem"; L104 leaves slope selection open; L160 puts the identification of transitions into H-slope. So it is an open point the text names, sharpened, NOT a new gap. What I don't find stated: L20(ii)'s uniqueness is for the maximal-entropy measure, so it doesn't automatically cover the shell-weighted description used for the thermal side. That sentence is worth proposing.
- L20 and the shell need not clash: a shell is itself a finite set the law maps to itself, and its maximal-entropy measure is uniform on the shell. The clash is between shell and PRODUCT structure (does [Main] allow a non-product space? open, depends on [Main]).
- Another route, ARGUED: at fixed Lambda the constraint ties horizon area to visible mass (GR L62). If the total states satisfy it, the space is not a product, and the UNIFORM weight on all allowed states gives visible state i the weight exp s(A(m_i)): thermal without knowing any energy. So "uniform-with-energy-unknown = infinite temperature" holds only without such a constraint. The constraint does what E asks of knowledge. This is J1 again, but it needs no observer who fixes the energy. (Uniform weight giving a thermal static patch: textbook idea.)
**Part d:** (a) H. The changed "gauge" statement for fixed energy is a good point; (b) is under its own reading.

## 2. D/FIRST
**Master formula.** Rederived; signs and all five compensating pairs right. **But it contradicts P4.** It says k (horizon's share of e) other than 1 changes a. P4 says an interior that takes a share in equilibrium changes nothing. *Computed:* horizon and interior both with curved entropies, interior share 0.255, k=0.745, total slope 1.8027 = s_B'. The formula lacks the interior's own entropy: right is
 beta_total = k beta_0 + ds_D/de, and the requirement is **k + (ds_D/de)/beta_0 = 1**, not k=1.
So the matrix entry "J1 first order: N for value and 1/4" is too strong in the sense m=e. What is necessary is that total hidden entropy falls by beta_0 e. J1 is one way; heat sharing at equal temperature is another.
**P1.** H; the example satisfies its hypotheses (checked: A, B are involutions, phi Theta phi = Theta).
**P2.** Tree argument H per step. But a detector acts over many steps, and phi^n doesn't keep the tree. *Counterexample (computed):* one 5-cycle through levels 1,2,3,2,2. One step: flows 1-2 and 2-3 balanced, 1-3 zero (a ladder). Two steps: 1->3 once, 3->1 never. So "ladder makes reversal redundant" holds for the one-step law only; for two levels it holds at every n. E's A3 has the same limit. Populations: H, and D's later exclusion for rotating holes is right.
**P3.** H; the kept class weight in the example is of the two classes, not of single states.
**P4.** H if there is a stable maximum and the interior equilibrates. GR L58: IF a share goes to the deep sector INSTEAD of the area, with the deep sector carrying no energy-dependent multiplicity, THEN 1-delta. That conditional is right. P4 replaces its antecedent. So "GR's factor needs a locked share" is a comment, not a correction. Price: the entropy that counts isn't sigma A/eps^2 alone, only its slope agrees; equilibrium at the horizon's temperature is a zeroth-law-type premise.
**P5.** H for one function s(A) on a connected family; at fixed mass alone it fails (REVIEW-1).
**P7.** H and honest. Taking limits excludes exactly the case that would fail (Phi ~ a power of n). Nothing more in it; agrees with my T3.
**P8.** H. The common slope of two mode kinds includes their mixing entropy, so sigma isn't one mode's entropy. Needs strict ordering, which GR doesn't have.
**P9.** Case 1 = my T6 (H). Case 2: d ln R = -tau(m)d omega describes infinitely small transitions starting at each m. For ONE finite quantum it needs that the levels are joined by many small steps, with additive ln R and additive omega. Then E = hbar omega is exact, as the solution of ln R = s(E-hbar omega)-s(E). For a two-level probe with one gap it says nothing. So: a running period makes E=hbar omega CONSISTENT at all orders; it doesn't derive it from slopes at omega->0. Also below one mode (P8) "exact" is lost.
**Lean (Rev.lean):** pairing only; equal measure of the flows is a paper step.

## 3. Rotation
**X7.** Algebra H; "this is H-slope for a rotating horizon" is wrong: ln R=0 at omega=n Omega is an extra input. D's correction is right, and so is the one-horizon freedom e=a w+Omega q, l=a n+q (substituted). It is a consistency result: the response already uses the same rotation generator for wave and charge; what follows is that the SAME a multiplies both.
**D, three horizons.** Lean statement says what the text says; two_not_enough is right. Narrower in use:
- D's cleanest case, one rotating hole in de Sitter, offers TWO usable horizons. A third Omega must come from another hole or another spin value: then angles and clocks must be matched between backgrounds, a premise that enters l linearly (D's own "Frame" row). The usable form is two horizons + l=0 for n=0 (reflection symmetry). This gives a=b at once, then l=a n.
- "Portability implies equal eta": it gives equal a_i. Equal eta also needs the first law, k=1 and tau=2 pi c/kappa at each. If these vary, only the product is equal.
- Per-channel slopes are needed (a probe between two horizons sees both), as in REVIEW-1.
**D section 2.** Single-horizon statement H (first law). "s = eta A + const on each connected set" H, my T2'. Lattice remark ARGUED, fair.
**D section 3 table.** "Fixes s'(A) on (0,A_dS)" needs portability across masses. Rest agrees with T3.
**D section 4.** Uses -v^2/(3c^2) and derives a first-order v/(3c) effect from it. REVIEW-1: links per flat area change only at v^4; the v^2 is the flat area's own change. Both numbers need a lattice tied to far-frame coordinates; withdraw, with the "moving hole" row. The conclusion (one hbar doesn't clash with the lattice as such, only with literal link counting) stands on l=4.

## Required corrections
1. Master formula and matrix: add the interior term; J1 is sufficient, not necessary, for the value.
2. Tree claim: "one step, or two levels". 3. W: "names the odds", necessary only among kept weights; B2 not a calibration example.
4. "Missing step" = named open point, sharpened; mention the constraint route as ARGUED. 5. P9 case 2: consistency plus composition.
6. Three-horizon theorem: name frame matching; prefer two horizons + reflection. 7. Drop the v^2 and v/(3c) numbers.

**Best surviving results of this batch:** the corrected master formula with compensating pairs; P1; B3; l=a n rests on the threshold; two horizons + reflection fix one a for energy and angular momentum.
