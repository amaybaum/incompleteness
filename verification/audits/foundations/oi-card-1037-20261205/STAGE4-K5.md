# OI-CARD (#1037) Stage 4: literature attribution of the K5 all-horizon upper bound

**Standing.** This is Stage 4 of the accepted paper-only plan `verification/audits/foundations/oi-card-1037-20261205/PLAN.md@cd1afc9753a8c02ee5658232a0067da37fb19f3c:142`, limited to one cell. It is executed under the owner decision (`amaybaum`, 2026-12-05, WP-2 writer session; no GitHub comment): "I authorize #1037 Stage 4, limited to the reviewed K5 result. Determine whether the result is already established in the literature, a new application of an existing theorem, or a genuinely new mathematical contribution. Compare exact assumptions, quantifiers and conclusions, particularly the known update rule, preparation law, observation interface and all-horizon requirement. Do not expand the mathematical result or generalize beyond its reviewed scope. Use one minimum-sufficient independent review. No computations, new premises or manuscript changes. Keep Stage 3 and the remaining open cells deferred until the literature assessment is complete." This record is paper-only: no computation, enumeration or Lean build, no manuscript change, no premise adopted. It was written by a model; one independent non-author review returned CONFIRMED WITH CORRECTIONS, and this revision applies them (§9).

**Goal link (§A.47).** #1037 (OI-CARD). This stage decides whether the K5 `ℕ` `κ_car` cell of Stage 2 is prior art, an application of a stated theorem, or new, which fixes how that cell may be attributed. It does not change the cell's mathematical content or status.

**Pin.** Repository sources are read at `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`, or at the branch commits named. External sources were searched on 2026-12-05.

***

## 1. Scope

- **In scope:** the K5 all-horizon upper-bound cell, arguments F and G, as recorded in `verification/audits/foundations/oi-card-1037-20261205/STAGE2.md@38efed46a0435c646876db2a510b59fbd0829d5f` (cited below as Stage 2).
- **Out of scope:** every other Stage 2 cell (E, H, J; K3, K6), Stage 1, Stage 3, and the open items of Stage 2 §7. Argument J was already marked CONFIRMING against HMM realization theory (Stage 2:57, :114) and is not re-attributed here.
- **Not done:** no strengthening, generalization or re-proof of F or G.

***

## 2. The result as reviewed

**Setting** (Stage 2:10–15). The selected update `x(t+1) = F(x(t)) − x(t−1)` over `ℤ/q`, `q ≥ 2`, `F` the nearest-neighbour sum, phase-space map a bijection; and:

> (K5a) the selected update, known;
> (K5b) a product preparation of both slices `a = x(0)`, `b = x(−1)`, whose single-site marginal of `a` has support of size `s ≥ 2`;
> (K5c) a fixed finite window `W` of ℓ1-radius `w`, read at every tick;
> (K5d) members `ℤ^d` and the cubic tori `(ℤ/L)^d`.

**Quantities** (plan §2, `PLAN.md@cd1afc9753a8c02ee5658232a0067da37fb19f3c:63–80`; Stage 1 notation, `verification/audits/foundations/oi-card-1037-20261205/STAGE1.md@3679761aca30bf619fda59dda9f1ea2959181d6b:9`). `L_H` is the complete passive law of the window records at horizons `H`; the fibre is the set of class members with the same `L_H`; `W_{K+1}` is the number of positive-probability record words of length `K+1`; `κ_car = |Ω|`.

**F** (Stage 2:40–45), quoted in its conclusion: "Hence `W_{K+1}(L(ℤ^d)) ≥ s^{K+1}`. By E, the same bound holds on every torus of side `L > 2(w+K)`."

**G** (Stage 2:47–50), quoted:

> "A finite deterministic member produces at most one word per supported state … So `W_{K+1} ≤ |supp μ_L| ≤ q^{2L^d}` at every `K`."
> "By F at `K = ⌈L'/2⌉ − w − 1`, we get `s^{⌈L'/2⌉ − w} ≤ q^{2L^d}`. So `L'` is bounded by a function of `L`, and the fibre of every torus within K5 is a finite set of tori."
> "`ℤ^d` has unbounded `W_{K+1}`, so its law equals no torus law. Its fibre within K5 is `{ℤ^d}`."

**Cell** (Stage 2:72): K5, `H = ℕ`, `κ_car`: "**UPPER-BOUND** for torus members (finite fibre, explicit bound from G); `ℤ^d`: fibre `{ℤ^d}`", hypotheses "**K5a–d jointly, including `s ≥ 2` and cubic tori; the rule known**".

**Quantifier structure** (from the quoted text; no strengthening). Under (K5a–d), for every torus member `R` of side `L`, and for the complete law at all horizons `ℕ`: every torus member `R'` of K5 with `L_ℕ(R') = L_ℕ(R)` has side `L'` bounded by a function of `L`; so `sup κ_car` over the fibre is finite. Stage 2 leaves the fibre's shared attributes implicit; G's argument uses a shared `q`, `d`, `w` and `W`, and `s′ ≥ 2` for `R′`. The separating horizon grows with the side (Stage 2:93), so the statement is about the all-time law and gives no finite-horizon test. Its failure modes are recorded separately: equality at every finite horizon (E), the identity rule and point-mass preparations (C-N, Stage 2:27, :91), and the unknown-rule chain family (H, Stage 2:90).

***

## 3. Search log

Web searches (2026-12-05); only abstracts, records and reference entries were read unless stated.

- S1 bipermutive CA and the full shift: Shereshevsky–Afraimovich, via its citation in Boyle–Maass, Trans. AMS 354 (2002).
- S2 Martin–Odlyzko–Wolfram: ADS 1984CMaPh..93..219M.
- S3 trace and column factors: arXiv math/0703241, 2208.13069, 1204.0949.
- S4 lattice-size identification from local CA observation: arXiv 1508.05752, 1911.03609, 1903.06011.
- S5 HMM identifiability: dblp record of Ito–Amari–Kobayashi; arXiv 1306.4657, 1305.0321; arXiv 2609.06735 (abstract fetched).
- S6, S8 entropy of linear CA in `d ≥ 2`: D'Amico–Manzini–Margara; Meyerovitch arXiv math/0703167; Morris–Ward record.
- S7 Pivato: encyclopedia entry outline; arXiv math.DS/0210241.
- S9, S10 linear CA over `ℤ/m` and finite abelian groups: Ito–Osato–Nasu and Jen records; Guan–He record; arXiv 2308.03064. Sato not located.

Items marked "memory" in §4 carry bibliographic data not checked online in this stage.

Not searched, and added to the "not exhausted" list of §5 item 6: (a) observability and reconstructibility of linear or affine CA on bounded lattices, including the Kalman-criterion work of Plénet and El Yacoubi (2022; HAL hal-03942814, hal.univ-reunion.fr, ESPACE-DEV; Int. J. Systems Science 53(14):2901–2917); (b) measure-theoretic versions of Shereshevsky's result for traces under Bernoulli measures; (c) the physics folklore that finite-size effects appear only after a time of about `L/2v`. None of them is likely to state K5.

**Corpus search (§A.19).** `git grep` over `papers/` and `verification/` at `47d61016` for torus/finite-infinite discrimination and size-separation phrases. Relevant hits:
- #1478 RESULT, finite-horizon (three-read) equality of `ℤ^3` and the side-8 torus (`verification/audits/foundations/local-observer-infinite-lattice-1478-20261205/RESULT.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:3`);
- NR-1, agreement of torus and infinite lattice before wraparound for a second-order update `F(u,v) = (αSu − v, u)` (`verification/audits/foundations/nr1-near-return-20261116/NR-1.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:69–75`; classified in `verification/audits/foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:26`);
- A1-04, the shift-XOR pair `F_q`, `I_R`: equality through horizon `q`, first disagreement at `q+1` (`verification/audits/foundations/a1-04-finite-infinite-discrimination/PROTOCOL.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:48`, `:53`);
- Stage 1 argument C, `W_{K+1} ≤ κ_car` for deterministic members (`STAGE1.md@3679761aca30bf619fda59dda9f1ea2959181d6b:37`).

None states an all-horizon size separation for the selected update; the first two are finite-horizon equalities (argument E's type), and A1-04 is a one-dimensional shift model outside K5.

***

## 4. Comparison

Legend: **R** = read in the source (abstract or record, as §3 says); **I** = my inference from the known content of the source or its title/abstract; **NA** = full text not accessed.

| Source | Rule | Preparation | Interface | Horizon / quantifier | Conclusion | Match with K5 |
|---|---|---|---|---|---|---|
| Moore 1956, "Gedanken-experiments on sequential machines", *Automata Studies*, Princeton UP, 129–153; Myhill 1957; Nerode 1958, Proc. AMS 9:541–544 (memory, NA) | unknown finite machine | initial state unknown, not probabilistic | output of a finite-state machine | all input words | minimal machine unique; state count of a given machine not identifiable (I) | Mismatch on every axis: rule unknown, no law, no lattice. Bounds the minimal machine, not the carrier (`κ_min`, not `κ_car`) (I). |
| Kalman 1963, SIAM J. Control 1:152–192; Ho–Kalman 1966, Regelungstechnik 14:545–548 (memory, NA) | unknown linear system | — | input-output map | all horizons (Hankel) | minimal order = Hankel rank; unobservable part invisible (I) | Mismatch: identifies minimal order, never the size of a non-minimal realization; rule unknown. Supports Stage 1 C-H, not K5 (I). |
| Heller 1965, Ann. Math. Stat. 36:1286–1291; Petrie 1969, Ann. Math. Stat. 40:97–115 (memory, NA); Ito–Amari–Kobayashi 1992, IEEE Trans. IT 38(2):324–333, doi 10.1109/18.119690 (R, abstract) | unknown hidden Markov chain | stationary | function of a Markov chain | full process law | when two chains give the same process; minimum degrees of freedom (R) | Mismatch: rule unknown, stochastic hidden dynamics, minimal-representation question. Relevant to Stage 2 J and K3, not K5 (I). |
| Benvenuti–Farina 2004, IEEE TAC 49:651–664, positive realization (memory, NA) | unknown | — | input-output | all horizons | existence and minimal dimension of positive realizations (I) | Mismatch: minimality, not carrier size (I). |
| Wieczyński 2026, arXiv 2609.06735 (R, abstract) | unknown finite ε-machine | stationary ergodic | block laws | finite block length | finite block law of stated length identifies the ε-machine up to isomorphism (R) | Mismatch: minimal predictive machine (`κ_pred`), rule unknown, no lattice (I). |
| Martin–Odlyzko–Wolfram 1984, CMP 93:219–258 (R, abstract; NA full) | known additive CA (rule 90 class), first order, over `ℤ/2` and `ℤ/k` | — (state-space structure) | full configuration | transients and cycles on a fixed ring of size `N` | cycle lengths depend irregularly on `N`; transients and attractors described (R, abstract and secondary) | Partial: rule known, finite tori of varying size. Mismatch: no preparation law, full-state not window, no comparison of window laws across sizes, first-order and one-dimensional in the main results (I). |
| Guan–He 1986, J. Stat. Phys. (May 1986), "Exact results for deterministic cellular automata with additive rules" (R, record); Jen 1988, CMP 118:569–590, doi 10.1007/bf01221109 (R, record; NA full); Ito–Osato–Nasu 1983, JCSS 27:125–140 (R, reference entry; NA) | known linear/additive CA, first order | — | full configuration | fixed finite ring, or `ℤ` | periods, transients, injectivity/surjectivity via circulant or polynomial algebra (R for Guan–He abstract; I otherwise) | Same mismatch as MOW: global orbit structure at a fixed size, no window law, no size identifiability. Sato (finite abelian groups) not located. |
| Hedlund 1969, Math. Syst. Theory 3:320–375 (memory, NA); Shereshevsky–Afraimovich 1992/93, Random Comput. Dynam. 1:91–98 (R, citation in Boyle–Maass, Trans. AMS 354 (2002); NA full) | known permutive / bipermutive CA on `ℤ`, first order | — (topological) | column (trace) of width set by the radius | all times | bipermutive CA topologically conjugate to the one-sided full shift (R, title) | Closest to F's mechanism: an extreme permutive coefficient injects a fresh free symbol each tick (I). Mismatch: `d = 1`, first order, topological (full alphabet) rather than support-`s` product law, fixed window width tied to radius, infinite lattice only, and no torus comparison (I). |
| Kůrka 2003, *Topological and Symbolic Dynamics*, SMF (memory, NA); trace subshift papers arXiv math/0703241, 2208.13069 (R, abstracts) | known CA | — | trace / column factor | all times | traces are factors; sofic/finite-type characterizations (R) | Mismatch: no measure, no torus-versus-lattice question (I). |
| Morris–Ward 1998, Israel J. Math. 106:1–12, doi 10.1007/bf02773458 (R, abstract); D'Amico–Manzini–Margara, ICALP 1998 / TCS 2003 (R, abstract); Meyerovitch, ETDS, arXiv math/0703167 (R, abstract) | mixing endomorphisms of compact abelian groups commuting with a completely-positive-entropy `ℤ²`-action (Morris–Ward); linear CA on `ℤ^d` with scalar coefficients over `ℤ_m` (DMM) | — (topological) | whole CA as a `ℤ`-action | all times | topological entropy of linear CA in `d ≥ 2` is zero or infinite; closed formula (DMM) (R via Meyerovitch summary) | Closest growth fact. It implies that, for a CA of infinite topological entropy, some window's word count grows faster than any exponential (I). Written as a first-order map on pairs, `((ℤ/q)^2)^{ℤ^d}`, the rule is an automorphism of the kind Morris–Ward treat, so the theorem's generality may include it, subject to mixing (not checked) (I). The mismatches are the fixed-window quantifier, the count of positive-probability words under a support-`s` product law, and the torus comparison (I). |
| Pivato, "Ergodic theory of cellular automata" (Encyclopedia of Complexity and Systems Science, Springer); "Linear cellular automata, asymptotic randomization, and entropy" (arXiv math.DS/0210241) (R, titles/outlines; NA full) | known linear CA | Bernoulli / product measures | full configuration, limits | `t → ∞` | invariant and limit measures, asymptotic randomization, entropy (R, outline) | Mismatch: limit laws on `ℤ^d`, not window-word counts or torus sizes (I). |
| CA identification from partial observations, arXiv 1508.05752; reversibility versus lattice size, arXiv 1911.03609, 1903.06011 (R, abstracts) | unknown rule (1508.05752); known rule (reversibility) | — | partial configurations | finite | rule identification by optimization; injectivity depends on size `n` (R) | Mismatch: no law-level identification of `n` (R for the summary's statement that `n` is not recovered). |
| Milnor 1964, PNAS 51:542; Kac 1966, Amer. Math. Monthly 73:1–23; Gordon–Webb–Wolpert 1992 (memory, NA) | — | — | Laplace spectrum | — | spectrum need not fix shape (I) | Analogy only: spectral data, not a window law (I). |
| Corpus: #1478 RESULT; NR-1; A1-04 PROTOCOL; Stage 1 C (§3) | known (selected or shift-XOR) | product / uniform | window or one bit | finite horizons | equality before wraparound; A1-04 pair first disagrees at `q+1` (R) | Finite-horizon equality (E's type) or a one-dimensional toy outside K5. Stage 1 C is G's first bullet and is cited by Stage 2 (R). |

***

## 5. Skeptical check before a favourable verdict (§A.31)

1. **Is G a trivial consequence of a known growth fact?** G is exactly the comparison the task names: a bounded word count on a finite deterministic member (Stage 1 C, elementary) against a lower bound `s^{K+1}` that survives on tori up to horizon about `L'/2` (F with E). The upper half is elementary and is not claimed as new. The question is whether the lower half, F, is a stated theorem at K5's scope.
2. **Does a stated entropy theorem give F?** The zero-or-infinite dichotomy (Morris–Ward; DMM) gives fast growth of some window's topological word count; written on pairs, the selected rule may fall within Morris–Ward's generality, subject to mixing (not checked). F needs, for every fixed window `W`, a word count of at least `s^{K+1}` among words of positive probability under a product preparation whose `a`-marginal has support `s` (possibly `< q`), for the second-order rule. Neither the fixed-window quantifier, nor the positive-probability count under the support restriction, nor the torus comparison is in the statements read. Inference from the abstracts only (NA for full texts).
3. **Does permutivity give F?** Hedlund's permutivity and Shereshevsky–Afraimovich's conjugacy carry F's mechanism (an extreme coefficient that is a unit injects one free symbol per tick) in one dimension, first order, topologically. F's extreme-walk argument is that mechanism transplanted to the second-order `d`-dimensional rule with a support-`s` product law. That is a short derivation, not a specialization of a stated theorem.
4. **Is the size-identifiability conclusion stated anywhere?** None of the sources found addresses recovering a torus side, or separating a torus from `ℤ^d`, from the all-horizon law of a fixed window under a known rule and a product preparation. The finite-size CA literature studies orbits at a fixed size; the realization and HMM literature identifies minimal representations with the rule unknown (`κ_min`, not `sup κ_car`).
5. **Is the `ℤ^d` clause known?** Stage 2 G reaches it by setting F's unbounded `W_{K+1}` on `ℤ^d` against the bounded `W_{K+1}` of every finite member (Stage 2:50). Stage 1 D, periodicity (finite bijections have finite order), gives the same conclusion independently. This half is an application of standard facts. The only part not found stated anywhere is the finitely-many-sides half: F's lower bound, for every fixed window under a support-`s` product law, holding on tori up to horizon about `L′/2` via E. Stage 1's Hankel rank is not a route to G.
6. **Coverage limits.** Full texts of MOW, Jen, Guan–He, Ito–Osato–Nasu, Shereshevsky–Afraimovich, Morris–Ward, DMM and Pivato were not read; Sato was not located; the inverse-problem and system-identification literature was sampled, not exhausted, and items (a)–(c) of §3 were not searched. A statement of K5's result inside one of these full texts cannot be excluded. The titles and abstracts read concern different questions.

***

## 6. Verdict

**NEW as a statement, provisional**: no source found states or specializes to the K5 finite-fibre result; its proof assembles standard ingredients (Stage 1 C; light cone; permutive injection), and the attribution rests on abstracts and records only. The scope is K5's (known second-order rule over `ℤ/q`, product preparation with `s ≥ 2`, fixed finite window, cubic tori and `ℤ^d`, all horizons, fibre supremum of `κ_car`).

Qualifications carried with the verdict:
- The method is elementary: G's upper half is a counting bound already in the corpus (Stage 1 C), and F's mechanism is the classical permutivity/light-cone injection (Hedlund; Shereshevsky–Afraimovich) carried to this rule. The novelty is the statement and the short derivation of F at K5's scope, not a new technique.
- It is not APPLICATION, because the nearest stated theorems (infinite topological entropy of linear CA in `d ≥ 2`; bipermutive conjugacy in `d = 1`) differ in the window quantifier, the preparation's support and the torus comparison (and, for the one-dimensional permutivity results, the rule's order and dimension), and bridging them needs F's own argument.
- Coverage is limited as §5 item 6 states. A full-text statement of the result in an unread source would change the verdict to KNOWN or APPLICATION.
- The three closest sources are Morris–Ward (1998) with DMM, Shereshevsky–Afraimovich (1992/93) with Hedlund (1969), and Martin–Odlyzko–Wolfram (1984).

The verdict concerns attribution only. It confers no status on F or G beyond Stage 2's (model-written, one independent review applied, Stage 2:72, :94, :131).

***

## 7. What follows

- The K5 `ℕ` `κ_car` cell keeps Stage 2's statement and hypotheses unchanged; this stage adds an attribution, not a strengthening.
- **Stage 3 (K4, interventions)** and the remaining open cells of Stage 2 §7 (K6 with (x) at `ℕ`; `κ_pred` and `κ_min` in K3; anisotropic tori; the first differing horizon of the #1478 pair) stay deferred, as the owner decision directs.
- Developing F and G into a formal theorem, in a paper or in Lean, needs a separate owner decision.

***

## 8. Stops

None triggered. No computation, enumeration or Lean build was used. No manuscript statement is contradicted. No premise was introduced.

***

## 9. Review

One independent non-author review of `e18de4e18ebd8a09d64991e7e6fa068cda535c1b` returned CONFIRMED WITH CORRECTIONS (1 blocking, 4 non-blocking). This revision applies all five. The review confirmed the record's faithfulness to Stage 2, its scope, and its citations (Morris–Ward, Israel J. Math. 106; Martin–Odlyzko–Wolfram, CMP 93:219; Shereshevsky–Afraimovich, Random Comput. Dynam. 1:91–98; arXiv 2609.06735). Its view: a new statement with an elementary proof; "NEW, provisional"; the `ℤ^d` clause is an application.
