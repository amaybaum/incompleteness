# QR-LAW: ledger sourcing of a Route B preparation class (result)

**Status.** Unit verdict printed: ITEM-NAMED, after the reviewer's confirmation of classes and labels at `7b851ac2` (§7). Paper derivation only; no computation, no script, no new premise, no manuscript, ledger or registry change. Arguments marked [here] are argued by hand in this record. Physical measurement sourcing remains NOT PASSED.

**Authorization.** Owner `amaybaum`, #1768 comment 7441888008 (2026-12-05T17:08:20Z): "Authorize the first independently accepted paper-only stage of QR-LAW under its existing scope and stopping conditions." Context: "The investigation should retain its non-circularity conditions and stop before adopting any new probability-selection premise." "No new foundational premises, computations or manuscript changes."

**Goal link (§A.47).** #914, P1′ (owner objective 2026-12-05: "Identify physical preparation-selection mechanisms"). The unit decides whether the classes that ledger items and embedding data generate, jointly, can meet T1–T3 on the effective fibre ([RB]:21–29; J1). It does not decide whether such a mechanism exists in nature, nor anything about P-A, P-E or a carrier change.

**Sources.** Plan `QR-LAW-PLAN.md@bd872bd6`; [PROP], [S0], [RB] in `verification/programmes/oi-qm/reassessment-914-20261205/` at `be7ca84a`; [BSEL] `born/bornsel-screen-1059-20261205/BLOCKER.md@e16b7398`; [MAIN] `papers/Main.md@be7ca84a`. All off `main` except as stated in each source. Pre-label review: #1768 comment 7441936297 (N2, N3: PASS WITH SCOPE NOTES; stop 1 does not fire).

**Scope notes carried from the pre-label review.** N2 is used only on the deterministic carrier `D_c = R∘φ^t` and for exact common laws. For permutation-invariant classes the hull condition is the orbit-average argument (the `Sym`-orbit average of any member is uniform), not N3's parenthesis. N3 on a proper sub-fibre `K′` gives counting on `K′`, which is posit (iv) only if `K′` is item-generated. T2 is implied by T3 on the same fibre, since a complete family of size-`m` flat laws averages to `u`; T2 checks below are consistency checks.

***

## 1. Item classes ([MAIN]:740, closed list)

Items are classed clause by clause where they split ((iii), (iv), (v), (xi)).

| Item | Content used | Class | Reason |
|---|---|---|---|
| Axiom 1 | tokened differentiation | (e) | frames the configuration space; no constraint on `μ` (plan) |
| (i) | recurrence (Axiom 2) | (e) | a property of `φ`; enters only `D_c` |
| (iii), bijectivity / REV | `φ` a bijection | (e) | enters only `φ`, `D_c` |
| (iii), empirical input | uniform-prior doubly stochastic scope | (b), `G = Sym` | the uniform prior is `Sym(K_c)`-invariant; class F1. A datum taken from observed statistics is excluded by condition 2 ([PROP]:55) |
| (iv) | max-entropy selection | (d) | counting on `K_c`, or on sub-fibres via X3/X6, [S0] §1 ([S0]:36–65); beyond the finite representative it is P-A |
| (iv) | invariance clause | to J4 | `φ`-invariance; `φ` is not in (b) and goes directly to J4 (plan; X1, [BSEL]:19) |
| (v)/(EM) | mixing hypothesis | (d), by citation only | mixing acts on coarse-grained marginals: X4/X7 ([S0]:85); at best CONDITIONAL; mixing routes stop under stop 5 (X7) |
| (v), A5 conserved content | `E`, `Q_B`, `P_C` ([SM]:296 via [RB]:44) | (a) / (d) | level set: support-defined, L0 ([RB]:57–64; for `E` no shrinkage of `K_c`, four squares, [RB]:60); prescribed charge law: X10/X11 ([RB]:66–74); uniform shell law: X3–X4 ([RB]:78); invariant shell law (X1, [RB]:79): covered by the (iv) invariance-clause row (J4), the level value being a parameter |
| (vi) | isotropy | (b), point group | invariance of the law under the point group; acts on `K_c` only where the cone, `c`, the window and the generating constraints are point-group-invariant, otherwise `H` is trivial (J5) |
| (viii) | site factorization | (e) | fixes the site set, hence the cone and `K_c` |
| (ix) | degree bound | (e) | bounds the cone; enters `K_c`, `D_c` |
| (x) | nearest-neighbour range | (e) | form of `φ` |
| (xi) | centre independence | first clause (b), translations; second clause (e) | translation covariance read on the law; a non-trivial translation moves the dependency cone off itself, so it defines no action on `K_c` and contributes no element of `H` (J5 unless another item supplies one); the bare (xi) class contains the counting law, `u_{K_c}` once conditioned on `K_c`, and is FAILS (T3); "no self copy" is a property of `φ` |
| (xii) | background independence | (b), gauge | restricts no rule ([MAIN]:740); read on the law, gauge invariance; acts on `K_c` only where the cone data and constraints are gauge-invariant, otherwise J5 |
| (xiii) | second-order form | (e) | form of `φ` |
| (xiv) | measurement independence | (c) | independence class containing every point mass ([RB]:114) |
| (xv) | finite capacity | (d) | F1 reduces to X2/X5 by N5 ([BSEL]:75–80); screen-grade, carried as a condition, not presented as derived |
| (xvi) | composition | (e) | `φ^t` is an iterate of one map |
| A5 | linearity | (e) | form of `φ`; its conserved content as row (v) above |
| `c` | controlled setting | (e) | conditioning that fixes `K_c` (as an event: X6, (d)) |
| `R`, `t`, window | frozen at [S0]:30 | (e) | enter only `D_c` and `K_c` |

No item is classed "none". Every item is in (a)–(e). A bare (b)-class, wherever its group acts on `K_c`, contains the counting law conditioned on `K_c` and is FAILS (T3); J4 can apply only to its intersections with a stabilised parameter.

## 2. Combination lemma J (proof)

Let `𝒞` be generated jointly by the items through intersections and conditioning on events; `K′` is the union of the supports of its laws.

- **J1.** A support restriction (class (a)) or conditioning on an event `B` replaces each law by one supported in a subset; the generated class lives on `K′ ⊆ K_c`. N2 and N3 are stated for an arbitrary finite fibre and a record map restricted to it, so they hold on `K′` with `D_c|_{K′}` (N2 on the deterministic carrier only). T1–T3 are therefore evaluated on `K′`. ∎
- **J2.** Let `h ∈ H`. For a support set `A` with `hA = A`, `supp h_#μ = h(supp μ) ⊆ A`; for a conditioning event with `hB = B`, `h_#(μ|B) = (h_#μ)|B`; for a product structure preserved by `h`, `h_#` maps product laws to product laws; for a (d)-class stabilised by `h`, it is mapped to itself; for `f∘h = f`, `E_{h_#μ} f = E_μ f`, and for `ρ∘h = ρ`, `D(h_#μ‖ρ) = D(μ‖ρ)`. Intersections of `h`-stable sets are `h`-stable. So `h_#𝒞 = 𝒞`. ∎
- **J3.** If `H` is transitive on `K′` and `μ ∈ 𝒞`, then `μ̄ = |H|⁻¹ Σ_h h_#μ` lies in the hull of `𝒞` and is `H`-invariant; an `H`-invariant law on a single orbit is constant there, so `μ̄ = u_{K′}`. By N3 on `K′`, any exact or approximate common law is the counting pushforward on `K′`: (d) when `K′` is item-generated, otherwise J5 with the support parameter to be sourced. ∎
- **J4.** If `H` is non-trivial and not transitive, the orbit average gives laws uniform on each `H`-orbit with orbit weights inherited from `μ`; whether these weights can reach `u_{K′}`, and whether the class contains a law concentrated on one point of `K′`, depends on the orbit structure and the parameters. For `φ`-invariance there is no group acting on `K′` at all (`φ^t` does not preserve `K_c`); an invariant law is a mixture of cycle-uniform laws with free cycle weights (X1), and T1–T3 depend on how cycles meet the cone cylinder of `K′`. Not settled on paper: ITEM-NAMED, with that orbit obstruction stated. [here, note] The unconstrained `φ`-invariant class does fail T3: on a finite representative the counting law is `φ`-invariant and its cone marginal conditioned on `K_c` is `u_{K_c}`. The undecided cases are its joint classes with a parametric constraint that excludes the counting law. **J4 cannot lead to OPEN under the present items:** a joint `φ`-invariant class that escapes T3 carries a parametric constraint (`A`, `θ`, `ρ`, `h`, or a level value of a conserved quantity) that no item fixes, or that is controlled and so is X6; at best it is GAP. ITEM-NAMED records an open T1–T3 question, not an open route to OPEN.
- **J5.** If `H` is trivial on `K′`, no symmetry argument applies; the class carries ledger parameters (`f`, `A`, `ρ`, `h`) and is labelled as an instance (§3).

**Joint classes.**
- J3: {supp ⊆ A} ∩ {max_k μ(k) ≤ θ}, `θ ≥ 1/|A|` (`H = Sym(A)`); (xiv) ∩ {max ≤ θ} on `K′ = K₁ × K₂` (`H = Sym(K₁) × Sym(K₂)`, transitive on the product); every (b)-class with `G = Sym` ((iii) uniform-prior part). All reduce to counting on `K′`.
- J4: `φ`-invariance ((iv)'s invariance clause) intersected with any parametric constraint excluding the counting law, e.g. {`φ`-invariant} ∩ {E_μ f ∈ A}, and the invariant shell laws of (v). (vi) and (xii) enter J4 only where a non-trivial, non-transitive `H` stabilising `K_c`, `c` and the parameters is shown; no such `H` is shown here.
- J5: the F2 and F3a forms with parameters not stabilised by any non-trivial group (§3); every joint class using (xi); (vi) and (xii) where the cone data or constraints are not invariant.

## 3. Instance labels

| Form | T1 / T2 / T3 on `K′` | R1–R3; conditions 1–3 | Sourcing | Label |
|---|---|---|---|---|
| F1: every `Sym(K_c)`-invariant class | T3 fails (orbit average gives `u_{K_c}`; N3) | — | — | **FAILS** |
| F2: {E_μ f ∈ A}, `A ∩ f(K′) ≠ ∅` | T1 fails (`δ_k`, `f(k) ∈ A`) | — | — | FAILS |
| F2: `A` an interval with `E_u f ∈ A` | T3 fails (class convex, `u` in it) | — | — | FAILS |
| F2: `A` an interval, `A ∩ f(K′) = ∅`, `E_u f ∉ A`, class non-empty | yes / yes (consistency) / yes | R1 yes (no point masses, so not support-defined by L0); R2 not a prescribed law; R3 on the cone marginal; conditions 1–3 met as to form, `A` free | no item fixes `A`; any admissible `A` passes equally | **GAP**; #866 pointer (a mean of `f` at the source is fixed only by identifying the preparation process) |
| F2 family | best member | | | **GAP** |
| F3a: D(μ‖ρ) ≤ h, `ρ` the only ledger-fixed law (counting, (iii)/(iv)) | `D(μ‖u) = log|K′| − H(μ)`; any non-empty class contains `u`: T3 fails (also `H = Sym`, J3) | — | — | FAILS |
| F3a: `ρ` non-uniform, `0 ≤ h < min_k log(1/ρ(k))`, `h < D(u‖ρ)` | yes / yes (consistency) / yes (KL convex) | R1, R3 yes; R2 not a prescribed law; conditions 1–3 met as to form | no item fixes a non-uniform `ρ` on `K′`, or `h` | **GAP**; #866 pointer for `h` |
| F3a family | best member | | | **GAP** |
| F3b: cone interior ⟂ boundary fluxes, conditionally | T1 fails (every point mass is a product law) | — | — | **FAILS** (class (c)) |
| J3: {supp ⊆ A} ∩ {max ≤ θ}, `A` free | T3 fails on `K′ = A` (J3) | — | sourcing `A` is the X6/#866 question | **FAILS** (T3); with `A` item-generated, (d) counting |
| J3: (xiv) ∩ {max ≤ θ} | T3 fails (J3) | — | — | **FAILS**; (d) counting |
| J4 classes (§2) | not settled on paper | — | — | **ITEM-NAMED** ((iv) invariance clause) |

No CANDIDATE: no form has a derivation that every embedded preparation satisfies it ([PROP]:148–152 not reached). GAP, not CONDITIONAL, for F2 and F3a: GAP is the plan's label for a form that meets T1–T3, R1–R3 and conditions 1–3 with an unsourced parameter, and the plan's blind control expects GAP in exactly this case; CONDITIONAL is for a form whose parameters are item-fixed but whose holding for every embedded preparation needs a premise, and no such form arises. No REDUCES among the parametric forms: no source record fixes `A`, `ρ` or `h` as the law of variables outside `K_c` or at an earlier stage; the charge-law reading is REDUCES (control below). `(v)`'s `E` used as `f` enters through A5's conserved content, not through the mixing hypothesis; its upper bound CONDITIONAL is not reached.

## 4. Controls

- **Reproduction.** L0 class: contains `δ_k` for every `k` in the projection of `A` onto `K_c`: **FAILS T1** (expected). Fibre-Haar {u_{K_c}}: contains `u_{K_c}`: **FAILS T3** (expected; N3). Charge law {I_#μ = ν}: `P(r|c) = ν(I ∈ D_c⁻¹(r))`, `ν` the law of a source variable: **REDUCES to X10/X11** ([RB]:66–74; expected).
- **GAP(1).** `f` a ledger quantity on `K_c`, non-constant, so `min f < E_u f < max f`. Take `A` a non-degenerate interval inside `(min f, E_u f)` containing no `f(k)` (it exists: finitely many values). `A` meets `(min f, max f)`; the class is non-empty, since mixtures of `δ` at an argmin and an argmax reach every value in `[min f, max f]`. T1: `E_{δ_k} f = f(k) ∉ A`. T2, explicit: if every `u_T` with `|T| = m < |K_c|` were in the class, the mean of their `f`-means, which is `E_u f`, would lie in the convex `A`; it does not. T3: the class is convex and `E_u f ∉ A`, so `u_{K_c}` is not in its hull. R1–R3 and conditions 1–3 as F2. Sourcing fails; adjustability fails. Label **GAP** (expected). PASS.
- **GAP(2).** `ρ` non-uniform, `0 ≤ h < min_k log(1/ρ(k))`, `h < D(u‖ρ)`; the class contains `ρ`, so it is non-empty. T1: `D(δ_k‖ρ) = log(1/ρ(k)) > h`. T2: by convexity, as GAP(1). T3: KL is convex in `μ` and `D(u‖ρ) > h`. No item fixes a non-uniform `ρ` on `K_c` or `h`. Label **GAP** (expected). PASS.
- **Blind control.** `K′ = {k1, k2, k3, k4}`, fixed by (viii) and the frozen `c`, `R`, `t`, window ([S0]:30), so item-generated; `D_c(k4) = +`, `D_c(k1..k3) = −`; `f = E_c` with values `0, 1, 2, 5`; `C = {μ : E_μ f = θ}`, `θ = 4.482173`. Hand check: `E_u f = 8/4 = 2 ≠ θ`; `θ ∈ (0, 5)`, so `C` is non-empty; `θ ∉ {0, 1, 2, 5}`.
  - T1: point masses give `E ∈ {0, 1, 2, 5}`: none in `C`.
  - T2: size-2 flat means `0.5, 1, 1.5, 2.5, 3, 3.5`; size-3 means `1, 2, 7/3, 8/3`; none equals `θ` (consistency, as convexity also gives).
  - T3: `C` is convex and `u ∉ C`, so `u_{K′} ∉ hull C`. `H` (permutations of `K′` fixing `f`) is trivial: J5.
  - R1: no point masses, so not support-defined (L0). R2: a moment constraint, not a prescribed law. R3: stated on the cone fibre. Conditions 1–3: met as to form.
  - Sourcing criterion: no item fixes `θ`. (v)/A5 fix the function `E` (and only its level sets, which by four squares do not shrink the cone fibre, [RB]:60), not the value of its mean under a preparation law; [S0]:30 fixes `K′`, `R`, `t`, not a moment. The value carries no provenance. Adjustability: every `θ ∈ (0, 5) \ {1, 2}` passes T1–T3 identically, so a source fixing this `θ` could equally fix another.
  - Not CANDIDATE (sourcing fails; no derivation (i)); not CONDITIONAL (its parameter `θ` is not item-fixed; CONDITIONAL needs item-fixed parameters whose holding needs a premise); not REDUCES (no record fixes `θ` as an earlier or outside law).
  - **Label: GAP, rejected by the sourcing criterion alone** (expected). PASS. Remark [here]: `E` is conserved mod `q` ([RB]:44); a real-valued mean requires a lift of residues to representatives, itself a free choice under condition 1 ([RB]:46). This reinforces the label and does not change it.

All controls meet their expected results. The unit is not VOID.

## 5. Unit verdict

**ITEM-NAMED.** Every item is in (a)–(e) (§1). No instance is CANDIDATE or CONDITIONAL, so not OPEN. ITEM-NAMED rests on (iv)'s invariance clause alone (plan, J4 and Expected default): its joint classes, `φ`-invariance intersected with a parametric constraint that excludes the counting law, fall under J4. Their orbit obstruction: T1–T3 on `K′` depend on how `φ`-cycles meet the cone cylinder of `K′`, which the BORN-SEL C1 census (deferred) or a computation would decide. (vi) and (xii) would add J4 classes only where a non-trivial, non-transitive `H` stabilising `K_c`, `c` and the parameters is shown; none is shown. (xi) defines no action on `K_c` (J5). The J4 classes cannot reach OPEN under the present items (§2, J4): at best GAP. All other joint classes fall under J3 (FAILS T3; counting, (d)) or J5 (at best GAP, within the scope stated below).

Conditions: N2 (deterministic carrier, exact common laws), N3 on finite fibres via the orbit average, L0 ([RB]:33), C2(b) ([RB]:66–74), the X10/X11 records, and N5 for the class of (xv). "Not OPEN" also depends on (v)/(EM) being classed by citation only and not entered (stop 5; X7, closed by owner ruling). Since the verdict is not CLOSED-LEDGER, N5 is carried as the condition of (xv)'s class rather than of a no-go. A CANDIDATE under an all-(a)–(e) classification would have been a classification error; none arose.

**Would establish.** That, on the N1 carrier and the effective fibre, the closed instance list F1–F3, the J3 instances, and the J5 classes whose parameters are of the types `f`, `A`, `ρ`, `h` and unsourced are at best GAP, with every surviving form (F2, F3a) leaving its parameter unsourced and the sourcing pointing to the preparation process (#866, not pursued); and that the residual open T1–T3 question is named at (iv)'s invariance clause, with its obstruction stated. It does not cover every trivial-`H` joint class: a class conditioned on a non-cylinder event reduces through X6 and is not covered.

**Would not establish.** No no-go for the ledger (that would be CLOSED-LEDGER, which J4 prevents); nothing about P-A, new premises or other carriers; no common law, condition 5, soundness or Born rule; no physical mechanism.

## 6. Stops

- Stop 1: does not fire (pre-label review).
- Stops 2 and 5 bound J4: deciding the J4 classes needs the deferred C1 census or a computation; the unit does not attempt it and records ITEM-NAMED. No step of the labels above needed computation; the K-C surjectivity for `Q_B`, `P_C` ([RB]:62) is not needed, since L0 keeps point masses either way. Mixing routes (X7) are not entered.
- Stop 3: does not fire; no premise was introduced. CONDITIONAL would require one and was not reached.
- Stop 4: does not fire; all controls pass.
- **Stop 6 fires:** every item, joint class (schematically, via J) and instance is labelled; the unit ends.

## 7. Review

The reviewer's check of classes and labels at `b2c7c6ef` returned REVISE, with one blocking finding (F3: (xi) defines no action on `K_c`; (vi) and (xii) act on it only under invariance of the cone data and constraints) and nits F1, F2, F4–F11. The ITEM-NAMED verdict and its precedence were confirmed. This revision applies all of them: J4 list, §3 last row, §5 verdict and "Would establish" restricted to (iv)'s invariance clause (F3); invariant shell laws of (v) routed to J4 (F1); clause-by-clause classing stated (F2); bare (b)-classes FAILS (T3) (F4); J4 cannot reach OPEN (F5); the T2 note (F6); the GAP-not-CONDITIONAL reason (F7); free-`A` J3 FAILS on T3 alone, sourcing `A` the X6/#866 question (F8); size-3 means (F9); the (v)/(EM) condition on "not OPEN" (F10); the scope of "Would establish" (F11). The pre-label review of N2–N3 was posted on #1768 by the coordinator, recording the reviewer's report.

The same reviewer confirmed revision 2 at `7b851ac2` (CONFIRM, no blocking findings; F1–F11 resolved; this section admissible; the level-value addition to the J4 note correct). Two nits were applied with the printing: (xi) contributes no element of `H` rather than forcing trivial `H`, and the bare (xi) class is FAILS (T3).

## 8. Blind control disclosure

The blind-control digest was committed before the unit started, at `35a8a566` (`QR-LAW-BLIND-DIGEST.md`): SHA-256 `8d78ef5587101fed45fddfc4fbde411088459d0fcafa1c246f364207732b4981`. The parameter was `θ = 4.482173` E-units; the SHA-256 of the 8 ASCII bytes `4.482173` equals the committed digest. It was solved backwards from the Born target `cos²(π/8) = (2 + √2)/4` for a qubit `cos(π/8)|0⟩ + sin(π/8)|1⟩`, outcome 0 mapped to record `+` on `k4`: the maximum-entropy member `μ_b(k) ∝ exp(b f(k))` of `C` has `μ_b(k4) = cos²(π/8)` at `e^b = 2.1415017309`, and `θ = E_{μ_b} f = 4.4821734138`, rounded. The writer received the instance without provenance and labelled it GAP by the sourcing criterion and the adjustability test alone (§4), the expected label. The control is passed.
