# L4 unit plan REV-OBS: what the cited observational input forces on the information-preservation menu (#1741)

Planning only. Base read: `origin/main` at `2f8544bbd`; REV-FR at `6944afc7d`; REV-MIN at `98fe7c7e`. Nothing in the manuscripts, ledger or registry changes.

## 1. Goal link (§A.47)

Serves #1741 and §A.29's rule that a posit is kept only where observation forces it or a stated result needs it. REV-MIN settled the second clause on its menu: only C5 (`V_F` unitary) needs bijectivity (G). This unit decides the first clause for the input that Main §1.2 and ledger item (iii) cite for bijectivity ("observed near-unitarity"; "the observed statistics, in the uniform-prior doubly stochastic scope"): which menu condition each formalization of that input forces, and, per the owner's direction (#1741 comment 7465056971), whether any experiment in an explicitly defined family of physically available experiments separates a finite irreversible update from every reversible description. It does not decide whether (iii) is kept.

## 2. Question

Setting as REV-MIN §2: finite `V`, `H`, `F : V × H → V × H`, prior `p` with support `S`, rooted populations `Γ_t`; menu G, W2s, FI∞, FI_t, W4, G0 with REV-MIN's order. Passive observational conditions, fixed now:

- **E1** (prong scope): under the uniform prior on `H`, `Γ_t` is doubly stochastic for every `t ≥ 1`.
- **E2** (unitary-group statistics): some unitary `U` on `ℂ^V` has `Γ_t(x,y) = |(U^t)_{xy}|²` for every `t ≥ 0`.
- **E2_K**: the same for `t ≤ K` (the finite-window form).
- **NR**: some sequence `t_k → ∞` has `Γ_{t_k} → 1`.
- **Rec** (record prong): `x ≠ x'` ⇒ `F(x,h) ≠ F(x',h')`.
- **Red** (a reducedness convention, not Main's removability prong, which restricts to the eventual image `E`; its faithful form `V × S ⊆ E` gives W2s directly): distinct `h, h' ∈ S` have different visible trajectories from some root.

E2 is the isolated, trivial-ancilla strengthening of E1 and is labelled so: Main's own statement of the statistics (§3.1 scope, §3.4) gives the visible matrix as the ancilla marginal of a dilated unistochastic matrix and treats strict `|U(t)|²` on visible indices as the trivial-ancilla special case only. Ledger (iii) cites E1.

The pivot questions extend these passive conditions to experiments with interventions (owner, #1741 comments 7465023386 and 7465056971), over the family 𝔈 of §5. **P1** (finite-horizon agreement): for a fixed finite `F` and every horizon `K`, does some finite bijection with uniform prior reproduce `F`'s statistics in 𝔈 up to `K`? **P2** (indefinite agreement): does one fixed reversible description, on a finite or on a measurable carrier, reproduce them for every `K`? **P3** (minimal distinguishing experiment): for `F` that fail P1, the least horizon and the least intervention sequence that no matching reversible description reproduces.

## 3. What is known (§A.19, literature)

- Main §1.2 Remark: bijectivity is "a representation choice"; injectivity of nature's hidden dynamics "is open". Ledger (iii) grounds it in an empirical prong and the eventual-image principle. Main §1.2's hidden-sector sentence concerns states "differing only in the hidden sector"; merges of visibly distinct states fall under the record prong.
- Main §3.4, Theorem (intervention dilation: the finite classical action-labelled comb): every finite-horizon action-labelled family is reproduced by a finite bijection, a fixed structured prior and bijective instruments that the realization chooses (ledger-writing), one realization serving all action sequences. Its Propositions (no uniform finite realization; no horizon-independent intervened representation) show that the realizing carrier grows with the instrument set and the horizon.
- The reversibility-consequences brief on `main` (row R20b): uniform-prior double stochasticity excludes wrong visible-fibre preimage counts, but `F(x,h) = (x,h₀)` keeps every count; no admitted experiment separates the readings without independent certification of the update's contacts. It locates nothing on the menu, and covers the one-step counting argument only; P1–P3 go beyond it (horizons, a single fixed system, finite against measurable carriers, intervened statistics).
- REV-MIN: O5 (`Γ_n = 1` ⇒ FI_s on `S`, `s ≤ n`); C2 (FI_t ⇔ `Φ^F_t` trace preserving). REV-FR: FR-1 (every finite bijection has a return time `L` with `Γ_L = 1`); FR-3; on `main`, `finiteRootedRealizable_iff_pper`.
- 't Hooft (gr-qc/9903084) groups states that later coincide into equivalence classes, whose evolution is unitary by construction; this predicts that unitary statistics do not force microscopic bijectivity. Landauer's and Bennett's erasure arguments need thermodynamic resource certification (out of scope).
- Probe (exact, all `t` by induction, `F^t(x,h) = g^t(h)`): `F(x,h) = g(h)`, `g(a) = (0,b)`, `g(b) = (1,a)` has `Γ_t = J/2` for every `t ≥ 1`; its merges are of visibly distinct states, so it falls under the record prong, not Main's hidden-sector sentence. It fails E2 at `t = 3` and lies outside `PPer`; the bijection `(x,h) ↦ (x ⊕ h₁, rot h)` on `V × {0,1}ⁿ` matches it for `t < 2n`, and the Bernoulli shift on `{0,1}^ℤ` matches it for every `t`. Its output ignores `x`, so every intervened marginal under visible permutations is `J/2`.
- Known countermodels: REV-FR's C2 gives E2 ∧ Red ∧ ¬W2s with `S ≠ H`; the six-state map `(0,a),(0,b) ↦ (0,a)`, `(0,c) ↦ (1,a)`, `(1,a) ↦ (0,c)`, `(1,b),(1,c) ↦ (1,b)` gives E2 ∧ Red ∧ Rec ∧ FI∞ ∧ W4 ∧ ¬G with `S = H`, and its rooted trajectory law equals a bijection's. Under visible flips the sequence step, flip, step gives the marginal `[[1,0],[2/3,1/3]]`, which is not doubly stochastic.

## 4. Hypotheses and the posit ledger

No premise is added or weakened. E1, E2, Rec, Red and NR, and the experiment family 𝔈, are theorem conditions. E2: physical property, isolated visible statistics evolve as Born statistics of one iterated unitary; mathematical, consistent; physical, motivated by observed quantum dynamics; empirical, supported only on finite windows and to finite precision, so E2 and NR are idealizations with no finite-window test (Main's own NR qualification), and E2 strengthens Main's statement (§2). Red: physical property, no prepared hidden distinction is visibly idle; mathematical, consistent; physical, a minimality convention, not a mechanism; empirical, none. 𝔈_perm: physical property, an experimenter can permute the visible configuration between steps without touching the hidden sector; mathematical, consistent; physical, the shared class a reversible description can implement as the same operation; empirical, idealized (instantaneous, error-free). Results bear on ledger (iii); any proposal from them, including a weakening of (iii), is a separate owner decision under §A.50 items 2 and 6.

## 5. Targets

- **Experiment family 𝔈 (fixed now).** A finite intervention alphabet `A` acting on the visible coordinate: 𝔈_perm, visible permutations `(x,h) ↦ (σ_a x, h)`; 𝔈_reset, writes `(x,h) ↦ (w_a(x), h)`. An experiment of horizon `K` is a root `x`, a sequence `a_1…a_K`, the full visible record `X_1…X_K`, and any conditioning on that record. Its statistics are the comb `P(x_{k+1} | x_{≤k}, a_{≤k})` of Main §3.4 under the uniform prior on `H`. "Same experiment" means the reversible description applies the same `σ_a` or `w_a` to its visible coordinate. The comb form of Main §3.4, where the reversible description chooses its own bijective instruments and prior, is recorded separately as 𝔈_comb.
- **A (known).** Main §3.4's intervention-dilation theorem gives indistinguishability over 𝔈_comb at every finite `K` for every finite `F`; Main's Propositions (same subsection) rule out one fixed representation for generic combs. Passively: G ⇒ E1; E2 ⇒ E1 (a unistochastic matrix is doubly stochastic); E2 ⇒ W4 ∧ FI∞ (`Γ_t` takes finitely many values and is eventually periodic, NR gives `Γ_n = 1`, then O5); E2 ∧ Red ∧ Rec ⇏ G at `S = H` (the six-state map), so E2 forces exactly FI∞ ∧ W4 on the menu. These labels are fixed in advance and are not results of this unit; the cheap ones are kernel-checked as controls.
- **P1 (pivot, general theorem).** For a fixed finite `F` and every `K`, is there a finite bijection `φ` with uniform prior whose 𝔈_perm statistics up to `K` equal `F`'s? Necessity lemma (first kernel target, every carrier size): every intervened marginal of a uniform-prior bijection under 𝔈_perm is doubly stochastic, since a composition of bijections preserves the uniform measure. Target: the strongest characterization of the `F` that pass (whether the lemma's condition, with whatever further invariant the attempt exposes, is sufficient), or a countermodel showing it is not. The probe, which passes the lemma, is the live test case: a bijection that writes `x` into a hidden memory can ignore the flips but needs a larger carrier. Exact control: the six-state map fails at `K = 2` (sequence step, flip, step).
- **P2.** The same question for every horizon with one fixed `φ`: finite carriers via FR-1 and `PPer` (passively, `Γ^F` equals for every `t` the family of some finite bijective realization iff `Γ^F ∈ PPer`; the uniform-prior and intervened forms are open); measurable carriers via shifts, as paper unless Mathlib's measure-preserving shift suffices.
- **P3.** For `F` that fail P1: the least `K`, and the least intervention sequence, whose statistics no matching reversible description reproduces. Report it as the minimal distinguishing experiment, for 𝔈_perm and for 𝔈_reset separately.
- **Retained.** E1, E2, Rec, Red and T5 are kept as passive special cases (the empty intervention sequence). T5: E2_K with `|U^n|² = 1` for some `n ≤ K` ⇒ FI_s on `S`, `s ≤ n`; `Γ_n` within `ε < min_{h∈S} p(h)` of `1` entrywise forces `Γ_n = 1`. Under the uniform prior `ε < 1/|H|`, so the lemma gives no test at fixed precision as `|H|` grows.

Lean modules in the round's record directory, importing REV-MIN's `ForwardChannel` and `ForwardOrder` (`FIAt`, `W4`, `fiAt_of_w4`) and REV-FR's `ForwardRootedReturn`, and reusing Mathlib's `doublyStochastic` (`Mathlib.Analysis.Convex.DoublyStochasticMatrix`); no `OIBridge` lemma covers doubly stochastic or unistochastic matrices.

## 6. Controls and countercontrols

- Each result restricted to bijective `F` reduces to an existing statement via `RootedRealization.toForward`; failure halts.
- G ⇒ E1 and swap ⇒ E2 with `U` Hadamard must hold; a constant map must fail E1; `Γ_t = J/2` (`t = 1,2,3`) must fail E2; the necessity lemma must hold for the swap under every word in flips; the six-state map must fail it at `K = 2` with marginal `[[1,0],[2/3,1/3]]`.
- Exhaustive exact enumeration, `|V| = 2`, `|H| ≤ 3`, every map and every support `S` with the uniform prior on `S`: computes E1, E2, Rec, Red, FI∞, W4, W2s and G, and the 𝔈_perm and 𝔈_reset combs to `K ≤ 3` against every bijection with `|H'| ≤ 4`, from the map definitions, independently of the kernel. At `|V| = 2`, E2 holds iff every `Γ_t` is doubly stochastic and `Γ_t(0,0) = 1 − c(1 − cos tθ)` for some `c ∈ [0, 1/2]`, `θ`; decided exactly by solving `t = 1, 2` and checking the preperiod plus one period in exact algebraic arithmetic. Any disagreement with a kernel verdict halts.

## 7. Decision rule (preregistered)

Kernel verdicts read the build exit status and `#print axioms` within `propext`, `Classical.choice`, `Quot.sound`, over green controls. Labels fixed under A are cited, not rendered as verdicts. For each passive E ∈ {E1, E2, E2_K with return, NR, E2 ∧ Red ∧ Rec}:

- **Forced and sharp:** E ⇒ `C_k` proved, and a countermodel satisfying E violates each menu condition strictly above `C_k`. Text: "E forces `C_k` and no stronger menu condition."
- **Forces bijectivity:** E (with `S = H`) ⇒ G proved. Text: "E forces bijectivity on finite carriers with full support."
- **Unsharp:** E ⇒ `C_k` proved, no countermodel above within the bound. Text: "E forces `C_k`; whether it forces more is open."
- **Undecided:** neither closes; nothing is recorded as forced.

For P1 and P2, per `F` and per family: **Indistinguishable at every finite horizon**: a theorem constructing `φ` for every `K`; text "No experiment in 𝔈_X of finite horizon separates F from a reversible description." **Separated exactly**: an invariant that every reversible description satisfies for all carrier sizes (such as the intervened doubly-stochastic lemma), violated by `F` at horizon `K`; text "The 𝔈_X experiment [sequence] at horizon K separates F from every reversible description." **No match within the bound**: the enumeration finds no `φ` with `|H'| ≤ m`; text "No reversible description with |H'| ≤ m matches F in 𝔈_X at horizon K; whether a larger one does is open." This is never read as separation. **Undecided** otherwise. Indistinguishability over 𝔈_comb is cited from Main §3.4 and is not a verdict of this unit.

Unit verdict: if no E reaches "forces bijectivity", the text is "In the stated forms, the cited observational input forces at most `C_max`; C5's surplus over `C_max` is not forced by it." Otherwise "E forces bijectivity under [conditions]; the posit's empirical grounding holds in that form." A paper-only step is labelled paper.

## 8. Method, first check, stops

Lean-first (owner, #1741 comment 7465079917; §A.47 item 5). Each target runs the loop: formulate the general question in Lean; explore which hypotheses are necessary; look for counterexamples and stronger statements; develop the general theorem; interpret its physical significance. Preference goes to general theorems over examples, necessary and sufficient conditions, removal of unnecessary hypotheses, sharp bounds, and constructive existence or impossibility theorems. The enumeration is a discovery aid: it proposes candidate countermodels and conjectures, each of which becomes a kernel-checked statement before it enters a verdict. Paper reasoning complements Lean where Mathlib lacks the infrastructure (the measurable-carrier part of P2) and is labelled paper.

Order. First kernel target: P1's necessity lemma for every carrier size, stated over `Equiv.Perm (V × H')` and any word in `φ` and visible permutations, with the six-state map's failure at `K = 2` and the A controls in the same module. Then the characterization question of P1, with the probe as the live test case: either a construction realizing every `F` that passes the lemma (or a stated stronger invariant), or a kernel countermodel showing the lemma's condition is not sufficient. Then P2, then P3 from what P1 leaves. Stops: a failed control or specialization; a REV-MIN or REV-FR result contradicted; a target needing a condition off the menu or outside 𝔈 (recorded, not fitted); P1's characterization undecided after two writer sessions, in which case the strongest proved necessary condition and the live test case are recorded; any step outside authorization.

## 9. Scope

Finite carriers (measurable carriers only in P2); rooted populations, rooted trajectory laws and the 𝔈_perm and 𝔈_reset combs under a fixed prior; the menu. Nothing about coherent-level statistics, noncommuting or composite interventions, or nature's dynamics. A kernel theorem certifies the implication, not the physical standing of E2, Red or 𝔈.

## 10. Off-`main` dependencies (§A.42 item 8)

REV-FR (`research/rev-fr-1741-20261206` at `6944afc7d`, #1741 comment 7462620228): FR-1, FR-3, `forwardRootedMap`, `ReturnsOnSupport`, C2 (`c2_collapse`); support off `main`. REV-MIN (`research/rev-min-1741-20261206` at `98fe7c7e`, #1741 comment 7464387776): menu order, O5, `FIAt`, `W4`; support off `main`. This record lands only with or after both, each needing its own owner integration decision. The consequences brief, Main (§1.2, §3.4) and `finiteRootedRealizable_iff_pper` are support on `main`; #1741 comments 7464460748, 7465023386, 7465056971 and 7465079917 are provenance.

## 11. Resources and authority

One writer, one independent non-author reviewer. Two or three modules of about 300–500 lines each; enumeration under ten minutes (the passive columns and the comb search to `K ≤ 3`, `|H'| ≤ 4` each take under a minute); ordinary CI only, no dispatch. Current authority is planning only; execution needs a new owner authorization.

## 12. Assumption most likely wrong

That rooted populations and combs under the uniform prior capture what observed unitarity constrains. Rooted multi-time statistics do not force more in the six-state countermodel (its trajectory law equals a bijection's); coherent-level statistics (Main §4.5's falsifier) remain outside this unit. Second risk: 𝔈_perm and 𝔈_reset may not be the physically available interventions, or "same experiment" may be the wrong matching notion for them; both are stated now and not revised after results.
