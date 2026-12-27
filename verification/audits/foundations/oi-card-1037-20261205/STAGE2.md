# OI-CARD (#1037) Stage 2: rows K3, K5, K6

**Standing.** This is the Stage 2 result of the accepted paper-only plan `verification/audits/foundations/oi-card-1037-20261205/PLAN.md@cd1afc9753a8c02ee5658232a0067da37fb19f3c` (§7, Stage 2). It is executed under the owner decision (`amaybaum`, 2026-12-05, WP-2 writer session; no GitHub comment): "Continue #1037 and the existing merge queue. Leave #1723 deferred." That decision continues the authorization of #914 comment 7439048549 (`amaybaum`, 2026-12-05): "#1037: technical law-level, cardinality and intervention questions." It builds on Stage 1 as reviewed and corrected, `verification/audits/foundations/oi-card-1037-20261205/STAGE1.md@3679761aca30bf619fda59dda9f1ea2959181d6b` (cited below as Stage 1), and does not re-derive it. This record is paper-only: no computation, no enumeration, no Lean build, no manuscript change. It was written by a model; one independent non-author review returned CONFIRMED WITH CORRECTIONS, and this revision applies them (§8). It adopts no premise. Every hypothesis below is either a class attribute from plan §3 or a labelled antecedent. Stages 3 and 4 are not executed.

**Goal link (§A.47).** #1037 (OI-CARD). This stage decides, for K3, K5 and K6 at both horizons, whether the complete passive law fixes an upper bound on hidden capacity, only a lower bound, or neither, and which hypothesis carries each verdict.

**Pin.** Sources are read at `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`, or at the branch commits named above.

**Notation.** The notation is Stage 1's (`STAGE1.md@3679761aca30bf619fda59dda9f1ea2959181d6b:9`): `κ_car = |Ω|`, `W_{K+1}(L)`, `ρ(L)`, FS-Q, OC, H-IC. In addition:
- **Selected update.** This is the ledger's second-order form, `x(t+1) = F(x(t)) − x(t−1)` over a finite abelian group, with `F` the nearest-neighbour sum on `ℤ^d` (`papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:740`, items (viii), (xi), (xiii)); here it is taken over `ℤ/q`, `q ≥ 2`. Its phase-space map is a bijection.
- **K5 attributes.** These make plan §3's K5 row explicit and add no premise:
  - (K5a) the selected update, known;
  - (K5b) a product preparation of both slices `a = x(0)`, `b = x(−1)`, whose single-site marginal of `a` has support of size `s ≥ 2`;
  - (K5c) a fixed finite window `W` of ℓ1-radius `w`, read at every tick;
  - (K5d) members `ℤ^d` and the cubic tori `(ℤ/L)^d`.
- **`ρ_K(L)`.** This is the rank of the Hankel block `[s(uv)]` with `|u| + |v| ≤ K+1`. It is a function of `L_K`.

***

## 1. Controls

| Control | Result | Basis | Dependents |
|---|---|---|---|
| **C-L (lower bound, Main:526)** | **PASS (reused)** | Stage 1's C-L, on identical sources at the same pin (§A.41 reuse). The K5 and K6 tori are finite deterministic bijections with product interface, so they fall in its scope. K3 is outside it, because its hidden dynamics is not deterministic. | LOWER-ONLY cells of K5, K6 |
| **C-dB (countermodel)** | **PASS (reused)** | Stage 1's C-dB. The horizon-column countermodels of this stage are the light-cone family (argument E) and A1-04's `F_q` family. | horizon column |
| **C-H (positive control)** | **PASS (reused), with a cross-check** | Stage 1's K1-min `ℕ` cell. Cross-check: A1-04's `F_q` is itinerary-separating (`b_0, …, b_q` fix `b_0` and every cell) and carries a uniform prior. Stage 1 therefore gives `κ_car = ρ(L) = 2^{q+1}`. Argument G reaches the same separation of sizes by a different route. | K5 `ℕ` |
| **C-N (identity rule, NONE)** | **PASS** | Under the identity update every read equals the time-zero window. The law at every horizon is the window marginal of the product preparation. It is shared by `ℤ^d` and by every torus whose side exceeds the window's diameter. The only law-level lower bound, `W_{K+1}`, is the window's own value count, so the law implies no hidden capacity; a nontrivial bound here means one beyond the window's own value count. Nothing bounds `κ_car` above. Verdict NONE, as required. The frontier hypothesis of argument F fails here, as it must. | K5, K6 |
| **C-E (extension)** | **PASS** | K3 is extension-closed by plan §3: an independent decoupled factor leaves the visible law unchanged. Its `κ_car` cells are therefore non-UPPER-BOUND, which is definitional. K5 is not closed. K6 is settled in argument H. | K3 `κ_car` |
| **C-D (directional, §A.34)** | **PASS** | Each verdict is a one-way statement with its own witness. No equivalence is displayed. The K5 upper bound is (K5a–d) ∧ `H = ℕ` ⇒ finite fibre. Its failure modes are separate countermodels: E at finite horizon, H for K6 without item (x), and C-N. | all |
| **C-Q (quantifier)** | **PASS** | Main:530 and Main:578–588 are not used. | — |

***

## 2. Arguments

All five arguments are paper arguments from §1.2 sources and standard mathematics. They are model-written and unreviewed.

**E (light cone; finite horizon).** Under (K5a–c), the window record through read `K` is a fixed polynomial in `a|_{B_{w+K}}` and `b|_{B_{w+K−1}}`. If `2(w+K) < L`, reduction mod `L` is injective on `B_{w+K}`, so the torus carries the same input patch, with the same product law and the same formula. This is #1478's argument (`verification/audits/foundations/local-observer-infinite-lattice-1478-20261205/RESULT.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:14`) at general `K`. The finite-step transfer of Corollary (iii) is the `T_ij` form of the same fact (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:268`). So `ℤ^d` and every torus of side `L > 2(w+K)` share `L_K`. The argument uses only finite range, so it holds for any finite-range rule in the same class.

**F (frontier growth).** Fix a window site `i*` with maximal first coordinate.
- Write `u_t = P_t(D)a − P_{t−1}(D)b`, with `P_0 = 1`, `P_1 = D` and `P_{t+1} = D P_t − P_{t−1}`. The coefficient of `a_{i*+te_1}` in `u_t(i*)` comes from `D^t` alone. It equals the number of nearest-neighbour walks of length `t` from `i*` to `i* + te_1`, which is 1.
- It is at ℓ1-distance `≥ t` from every window site, so it enters no earlier read.
- It enters no other window site's read at time `t`: every other site is at ℓ1-distance greater than `t` from it, by the choice of `i*`.
- Given the past record and every other entry of `X_t`, the entry `X_t(i*)` therefore ranges over a translate of the support of `a`'s marginal, so it takes at least `s` values.
- Hence `W_{K+1}(L(ℤ^d)) ≥ s^{K+1}`. By E, the same bound holds on every torus of side `L > 2(w+K)`.

**G (size separation at `ℕ`).** Let tori of sides `L` and `L'` have equal `L_ℕ`.
- A finite deterministic member produces at most one word per supported state (Stage 1 argument C, `STAGE1.md@3679761aca30bf619fda59dda9f1ea2959181d6b:37`). So `W_{K+1} ≤ |supp μ_L| ≤ q^{2L^d}` at every `K`.
- By F at `K = ⌈L'/2⌉ − w − 1`, we get `s^{⌈L'/2⌉ − w} ≤ q^{2L^d}`. So `L'` is bounded by a function of `L`, and the fibre of every torus within K5 is a finite set of tori.
- `ℤ^d` has unbounded `W_{K+1}`, so its law equals no torus law. Its fibre within K5 is `{ℤ^d}`.
- Applied to A1-04's model, a periodicity argument gives `q` as the least `p` with `b_{t+p+1} ⊕ b_{t+p} = b_{t+1} ⊕ b_t` almost surely (`verification/audits/foundations/a1-04-finite-infinite-discrimination/PROTOCOL.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:46`, `:48`, `:53`). `I_R` has no such `p`. So `F_q`'s fibre in the family `{F_{q'}, I_R}` is `{F_q}`.

**H (K6: what the ledger admits).**
- *Without item (x).* Items (viii), (ix), (xi) and (xiii) admit the rule `F_i(x) = x_{i+me_1} + x_{i−me_1}` for `m ≥ 3`. It commutes with translations, contains no copy of `x_i`, has degree 2 and is of the second-order form. Its coupling graph splits into chains `{i + kme_1}`, and only those chains that meet the window are observed. On the torus of side `L = mc`, with `c ≥ 3` fixed and `m ≥ max(3, 2w+1)`, the window sites lie in distinct chains, each an isomorphic `c`-cycle with independent product preparation. The window law at every horizon is therefore independent of `m`, while `κ_car = q^{2(mc)^d}` is unbounded. These chains are decoupled sublattices of the kind plan §3 names. The family uses unbounded range, which (viii)–(ix), (xi), (xiii) admit; under a uniform range bound the `ℕ` cell is OPEN.
- *With item (x).* Item (x) fixes the coupling graph on the reference uniform class as the simple-cubic graph, which is connected. That excludes this family and any decoupled sublattice.

**J (K3 against K2).** An HMM with `m` hidden states yields a linear word realization of dimension `m`. Then `m ≥ ρ(L)` by the Hankel factorization `H = O·R` (standard), and `m ≥ ρ_K(L)` from any finite Hankel block. One stochastic state emitting fair bits reproduces the law of `I_R`, with `ρ = 1`. So in K3 a non-periodic law does not force an infinite carrier. Stage 1 argument D (`STAGE1.md@3679761aca30bf619fda59dda9f1ea2959181d6b:39`) needs deterministic hidden dynamics.

***

## 3. Per-cell table

| Class | H | Target | Verdict | Lower: support (layer) | Upper / non-upper: support (layer) | Hypotheses | Inherited status |
|---|---|---|---|---|---|---|---|
| K3 | `{0..K}` | `κ_car` | LOWER-ONLY | `≥ ρ_K(L)` (J; standard) | extension closure, definitional (C-E) | comparison class, not an OI posit | — |
| K3 | `ℕ` | `κ_car` | LOWER-ONLY | `≥ ρ(L)` (J); unlike K2, non-periodic does not force infinitude (J) | extension closure, definitional | as above | — |
| K3 | both | `κ_pred` | OPEN | — | — | the future-trace quotient of Prop 24.4 is defined for deterministic dynamics only; first missing step: a stochastic predictive quotient (Stage 4 attribution) | — |
| K3 | both | `κ_min` | fixed by the law; `≥ ρ_K` resp. `≥ ρ`; equality open | J | — | positive-realization question (Stage 4 attribution) | — |
| K5 | `{0..K}` | `κ_car` | LOWER-ONLY | `≥ W_{K+1} ≥ s^{K+1}` (F; paper) | tori of every side `> 2(w+K)` and `ℤ^d` share `L_K` (E; paper) | K5a–d | #1478 RESULT: one independent review, preservation pending |
| K5 | `{0..K}` | `κ_pred` | LOWER-ONLY | `≥ W_{K+1}` (Stage 1 C) | `|Q_L| ≥ W_{K'+1}(L_L) ≥ s^{K'+1}` for all `K' < L/2 − w`, unbounded in the E family (F) | K5a–d | as above |
| K5 | `{0..K}` | `κ_min` | fixed by `L_K`; `s^{K+1} ≤ W_{K+1} ≤ κ_min ≤ q^{2L_0^d}`, `L_0 = 2(w+K)+1` | F; Stage 1 C | E: the torus of side `L_0` is in the fibre | K5a–d | model-written |
| K5 | `ℕ` | `κ_car` | **UPPER-BOUND** for torus members (finite fibre, explicit bound from G); `ℤ^d`: fibre `{ℤ^d}` | F, G (paper) | G (paper) | **K5a–d jointly, including `s ≥ 2` and cubic tori; the rule known** | model-written; pressure-tested (§4) |
| K5 | `ℕ` | `κ_pred`, `κ_min` | torus members: UPPER-BOUND (fibre finite; `κ_pred ≤ κ_car`); `κ_min` fixed | Stage 1 A | G | K5a–d | as above |
| plan-directed instance (A1-04 rule) | `{0..K}` | `κ_car` | LOWER-ONLY | `≥ 2^{K+1}` (fair words; Stage 1 C) | `F_q` (`q ≥ K`) and `I_R` share the complete law (PROTOCOL:48) | the A1-04 model | A1-04: one focused non-author review; owner questions open (#1330) |
| plan-directed instance (A1-04 rule) | `ℕ` | `κ_car` | size separated: fibre `{F_q}` or `{I_R}` | G; C-H cross-check | G | A1-04 model, uniform preparation | as above |
| K5, #1478 pair | — | horizon | equality is horizon-limited: its proof covers exactly `t ≤ 2` (`2(1+t) < 8`), and by G side 8 and `ℤ^3` differ at some finite horizon; the first differing horizon lies in `[3, 1024]` (E gives equality for `K ≤ 2`; F gives `W_{K+1} ≥ 3^{K+1}` on `ℤ^3`, against `W ≤ 3^{2·8^3} = 3^{1024}` on side 8, so equality fails by `K = 1024`); its exact value is OPEN | F, G | — | #1478 model | #1478 status carried |
| K6 without (x) | both | `κ_car` | LOWER-ONLY | `W_{K+1}`; Stage 1 lower bounds for finite members | chain family H (paper) at every horizon; E at finite horizon | items (viii), (ix), (xi), (xiii); unbounded range admitted (`c ≥ 3`); under a uniform range bound the `ℕ` cell is OPEN | model-written |
| K6 without (x) | `ℕ` | `κ_pred` | UPPER-BOUND (exact `= ρ`) on finite members under FS-Q | Stage 1 K2 `ℕ` `κ_pred` cell | same | FS-Q (uniform single-site law) | Stage 1 |
| K6 | `{0..K}` | `κ_pred` | LOWER-ONLY | `≥ W_{K+1}` (Stage 1 C) | K6 admits the selected update, so E's family applies (F gives unbounded `|Q_L|`) | items (viii)–(xiii) as stated per row | model-written |
| K6 | both | `κ_min` | fixed by the law; `W_{K+1} ≤ κ_min ≤ κ_car(R)` for any finite member `R` of the fibre; exact value OPEN (needs a minimization over the admitted rules, not given by Stage 1 §4 or E–H) | Stage 1 C | trivial (`R` is in its fibre) | as per row | — |
| K6 with (x) | `{0..K}` | `κ_car` | LOWER-ONLY | `W_{K+1}` | E (any finite-range rule) | items (viii)–(xiii) | — |
| K6 with (x) | `ℕ` | `κ_pred` | UPPER-BOUND (exact `= ρ`) on finite members under FS-Q, as without (x) | Stage 1 K2 `ℕ` `κ_pred` cell | same | FS-Q | Stage 1 |
| K6 with (x) | `ℕ` | `κ_car` | OPEN | Stage 1 lower bounds | — | first missing step: a frontier lemma (F) for every rule with simple-cubic coupling graph, or a law-equal unbounded family; F uses linearity and the extreme-walk coefficient | — |

***

## 4. Pressure test of the K5 upper bound (§A.31)

The K5 `ℕ` cell favours an upper bound, so it was tested against each hypothesis.
1. **Known rule.** If the rule is unknown, as in K6 without (x), the chain family H keeps the law fixed while size grows. The bound is therefore a property of a known rule, not of locality alone.
2. **Leakage.** F needs fresh initial data to reach the window at a positive rate, which here means a nonzero extreme-walk coefficient and `s ≥ 2`. Under the identity rule (C-N), or with a point-mass preparation of both slices, no data leaks: every horizon's law is the same for every size, and the verdict is NONE.
3. **Carrier shapes.** Anisotropic tori are outside K5d and are not examined (OPEN). Adding decoupled factors would reopen Stage 1's definitional failure, and K5 excludes them.
4. **All horizons.** The separating horizon grows with the side (`K ≈ L'/2`). At any fixed horizon, E restores the asymmetry. The bound is a property of the all-time law and gives no finite-budget test, which is A1-04's question and is not entered here.
5. **Status.** The favourable reading survives these tests under K5a–d. It rests on a model-written argument and needs independent review before it is used anywhere.

***

## 5. Conditions under which the asymmetry holds or fails on these rows

- **Holds at every finite horizon** in K5 and K6, for every rule of finite range (E), and in K3 by closure.
- **Holds at `ℕ`** in K3 (closure) and in K6 without item (x) (chain family H). In K3 the law's lower bound weakens to `ρ`, because stochastic hidden dynamics breaks Stage 1's periodicity bound (J).
- **Fails at `ℕ`** for `κ_car` on the torus members of K5 under (K5a–d) (F, G); for other leaking rules this is not shown. The A1-04 family is an instance. The identity rule, which leaks nothing, gives NONE.
- **OPEN:** K6 with item (x) at `ℕ`; `κ_pred` in K3; anisotropic tori; the first differing horizon of the #1478 pair.

***

## 6. Stops and productivity

- **Stops (§8):** none triggered. No enumeration or computation was used; the bounds are closed-form. A1-04's bounded-budget question, #1634, #1723 and Theorem 24 completeness are not entered. No finding contradicts a manuscript statement. #1478's result concerns three reads and is not contradicted. The controls passed.
- **Productivity:**
  - F and G: NEW candidate. They are strictly stronger than restatements of Main:526, Substratum:268 or Prop 24.4. They constrain the K5 cell and expose that the K5 bound rests on a known, leaking rule rather than on locality.
  - H: NEW candidate. It exposes that items (viii), (ix), (xi) and (xiii) without (x) admit decoupled sublattices.
  - E: ELABORATING (#1478 at general horizon).
  - J: CONFIRMING (HMM realization theory, for Stage 4 attribution).

***

## 7. What follows under the plan

- **Stage 3 (K4, interventions)** and **Stage 4 (literature attribution)** are not started. Each proceeds only on owner authorization.
- **Carried open items:**
  - K6 with (x) at `ℕ`;
  - `κ_pred` and `κ_min` in K3;
  - anisotropic tori;
  - the first differing horizon of the #1478 pair, which this stage does not compute.

***

## 8. Review

One independent non-author review of `11cf6c297846e67989849cf3cd19b5e3b28fd4fe` returned CONFIRMED WITH CORRECTIONS (1 blocking, 10 non-blocking). This revision applies all eleven. The reviewer found no prior torus-versus-`ℤ^d` all-horizon size result, so the novelty classification of §6 stands pending Stage 4.
