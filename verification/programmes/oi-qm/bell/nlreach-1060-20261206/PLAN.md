# Unit plan, lane 5: non-additive native updates, native record reach and the CHSH value (NLREACH-1060)

Planning only; nothing is executed, adopted or authorized. Pins: `main` at `2f8544bbd`; NPREP-1060 at `6dbe6c5b` (#1060 comment 7464848836). Owner directions applied: #1060 comments 7465023796 (benchmarks; explicit conditions) and 7465079605 (Lean-driven discovery as the default).

## 1. Goal link (§A.47)

Items: #1060 (BELL-SEL, BELL-QSET), #868; the owner's Q2 (limitations that follow from embedding) and Q3 (whether they explain quantum structure), #914 comment 7463668990. Main §3.3: option (a) needs a non-linear update, and what remains is response dependence with operational no-signalling. The unit decides whether a general theorem bounds |S_CHSH| at 2 for every neighbour-reading update of ledger form (xiii) under N-PREP with native-record no-signalling, which of its hypotheses are necessary, and, where a hypothesis is dropped, where the value falls against 2, 2√2 and 4.

## 2. Why this escape

Of NPREP's five escapes, measurement dependence and a non-canonical measure change posits (xiv) and (iv) (§A.50 item 6); a law arranged non-uniformly on the wings, as C3's, builds in the statistics (criterion (c), #914 comment 7463632907), while arranging a wing uniformly on a coset is allowed; non-kick settings keep the additive update. A restricted record class appears to collapse into the non-additive case: under criterion (a) every located datum of an additive update is additive, so any per-run selection bit is an affine record and selects a coset law (NPREP §4, affine branch); a non-affine herald needs a non-additive read. Step 0 checks this. The non-additive update is the remaining escape that changes no premise; Main names it.

## 3. Prior work (§A.19)

- Corpus: NPREP (additive class closed, `herald_chsh_le_two`; C3 reaches 3 abstractly); PREP-SHAPE P-3 (a point mass of response tables is no-signalling iff local); Main §3.3 Theorem (Bell locality from the coupling-graph cone, (i)–(iv)); BELL-PHYS (`main`): the response-construction class realizes the PR box with signalling records, and Tsirelson selection by IC or macroscopic locality is not derived from OI; H-SDC (branch `research/hbell-persistent-adjacency-914-20261202`): one designed state-dependent rule, INCONCLUSIVE. No corpus unit states a general theorem, or enumerates, for non-additive (xiii) rules and Bell.
- Literature: no-signalling alone allows 4 (Popescu and Rohrlich 1994); deterministic nonlocal hidden-variable theories are no-signalling only at equilibrium, and finer knowledge of the hidden variable signals (Valentini 2002); causal explanations with remote influence need fine-tuning to hide signalling (Wood and Spekkens 2015); data rejection reaches any value (Pearle 1970). L-RC below is this mechanism in the unit's terms, not new. 't Hooft's cellular-automaton account reaches Bell violations by giving up (xiv) and is excluded here; Fine (1982) for L-RC.

## 4. Question

General form (the Lean target). Finite vertex set V with a symmetric neighbour relation; finite abelian site group G; second-order update x(t+1) = F(x(t)) − x(t−1), with F_i an arbitrary function of the current values at the neighbours of i (A4, A5: no read of the site's own value); disjoint wings A and B, kick settings on the wing pairs at the setting time t, readout k steps later inside the graph cone; initial law uniform on an arranged set. Does every native law whose every native refinement is no-signalling in complete readout states satisfy |S| ≤ 2, and which hypotheses does that need?

Finite instance (discovery aid and control): Z_2 ring, F_i a translation-invariant function of the two neighbours' current values (16 rules, 8 non-affine); S* = max |S| over the admitted native laws.

A native law is N-PREP's herald-selected law under the rule, t being the setting time and k the number of steps from setting to readout; a native refinement conditions on the complete state of a located region disjoint from both wings at a time t' ≤ t (pre-setting, hence outside both setting cones; records made after the settings are not treated). A mixture, with setting-independent weights, of no-signalling laws is no-signalling, so the binding refinement is the largest native region: every EXCEEDS witness is re-tested under refinement by the complete non-wing state at each t' ≤ t, and a witness that signals there is not counted.

## 5. Hypotheses

No posit-ledger entry changes, so §A.50 items 2 and 6 do not apply. A5 is a named conditional assumption, not a ledger item; the rules satisfy (viii), (ix), (xi) and (xiii); (x) holds for the ten rules reading both neighbours when the reference class is the uniform law's support (at the all-zero vacuum AND and NAND read no neighbour) and fails for the six constant and single-neighbour rules; l∧¬r, ¬l∧r, l∨¬r and ¬l∨r are not reflection-symmetric (the ring analogue of (vi)); the formalized form of (xii) covers additive link couplings only. S* is reported separately for the reflection-symmetric non-affine rules AND, OR, NAND and NOR; (iv) and (xiv) are used unchanged. The selected model's F is the nearest-neighbour sum; adopting a non-additive F would need §A.50 items 2 and 6 and is not proposed.

- **H-NL.** Physical property: a site responds to the joint configuration of its neighbours, not only to their sum. Mathematical: consistent (the second-order form is invertible for every F). Physical: motivated (Main §3.3 states that state-dependent dependences need a non-linear update; SM §3.1 permits a state-dependent graph). Empirical: none. Investigated provisionally.
- **H-REC-R.** Physical property: an observer may later compare a wing's complete readout with any native pre-setting record. Form: no-signalling under every native refinement. Mathematical: consistent. Physical: record-level relativity. Empirical: indirect.
- **Explicit conditions (owner direction, #1060 comment 7465023796).** (xiv) measurement independence: the kick values are independent of the initial law and of every native record; admissible settings (H-KICK): kicks of the wing pair at the setting time, reading and writing only the wing; complete detection records: every run yields both outcomes, and no run is selected on data after the settings. Each is carried into L-RC and every verdict line.
- **H-KICK, N-PREP, H-READ** as in NPREP. Outcomes: (O-all) arbitrary ±1 functions of the complete readout state; (O-site) one site's value, a native pointer.

## 6. Targets and Lean (§A.47 item 5)

- **T-NL (primary, Lean).** Under (xiv), H-KICK, complete detection records, N-PREP and H-REC-R, every admitted native law of every update in §4's general form has |S| ≤ 2. Candidate mechanism: under the second-order form, the wing's own pre-setting pair, reached by no native record disjoint from the wing, makes every response dependence that survives native refinement local. Formulated in Lean first, over arbitrary V, G and F, and explored before it is proved:
  - N1 necessity, one hypothesis at a time: which hypothesis, when dropped, lets |S| exceed 2, and to what value against 2√2 and 4. Expected counterexample sources: the unfiltered enumeration (H-REC-R dropped; reviewer probe: 3, 7/2 and 4 at size 6); C3 (uniform coset arrangement dropped); measurement dependence ((xiv) dropped); data rejection (complete detection dropped). Each counterexample is extracted as a finite law and kernel-checked (`decide`); a dropped hypothesis whose removal leaves the bound intact is removed from the statement.
  - N2 record reach: whether the bound needs N-PREP's single-time records. A two-time record of a wing's neighbours reaches the wing's pair under the sum rule, so the candidate mechanism is stated for single-time records, and L-RC covers any record that reaches the response table.
  - N3 A5 and the wing's own read: whether the bound survives F_i reading the site's own current value.
  - N4 sharpness: whether, with one hypothesis dropped, the supremum is attained, and whether any dropped hypothesis yields exactly 2√2.
  - Outcome: the strongest statement reached (necessary and sufficient conditions where found), or a kernel-checked counterexample to T-NL, or the gap named.
- L-A (step 0): under A5 and criterion (a), every native per-run selection is a coset; restricted records add no law beyond NPREP's affine branch. Paper, reusing `fibre_coset`.
- L-RC (step 0, Lean): for any finite state set and any update, if a native refinement determines the response table, its weights do not depend on the settings ((xiv)), and H-REC-R holds, then |S| ≤ 2 (Fine 1982 in substance) (P-3 and convexity, reusing `chsh_pointwise`). A known restatement, kept short as T-NL's base case. Consequence: |S| > 2 needs a response-relevant variable that no native record reaches.
- E-6 (step 1): S* at ring size 6 by exhaustive exact enumeration, as discovery aid for T-NL and as its control (a T-NL proof must agree with every size-6 entry).
- E-8: the size-8 sweep runs only if T-NL fails or is out of reach.
- Each EXCEEDS witness kernel-checked on its extracted finite law (`decide`).

## 7. Controls and countercontrols

Verdict code runs only over green controls.

- K1: each rule's update is a bijection and preserves the uniform law (exact).
- K2: the sum rule, run through this unit's evaluator in NPREP's S2 mode ((L, q, D, k) = (6,2,3,3), (6,2,2,2), (6,2,2,3), (6,2,1,1), (4,3,2,2), (4,3,1,1); single-site preparer P; arranged zero sets every subset of the sites other than P, wing sites included; S2's herald sets; all kick pairs; records of the pre-setting state; no-signalling tested on the components of P's complete record only), reproduces S2's totals (242112 laws; 216396 with every component no-signalling, max 2; 25716 with a signalling component, max 4; 1364 restricted-record laws, max 2); the other affine rules give S* = 2 (NPREP's bound, extended to affine updates by translation).
- K3: wings outside the graph cone ((D, k) = (2, 1), (3, 1), (3, 2) at size 6) give |S| ≤ 2 for every rule and every native law, with no no-signalling filter (Main §3.3 Theorem through the coupling-graph cone; the Corollary is stated for the sum rule only).
- K4 (countercontrol): C3's abstract law passes the evaluator as no-signalling with |S| = 3; a filter that rejects it is defective.
- K5 (countercontrol): the one-time-pad PR law (A = λ, B = λ ⊕ ab, records the outcome bits only) returns 4 and no-signalling; adding λ as a native pre-setting record must flag signalling.
- K6: P-3 re-derived (256 tables, 16 local).

## 8. Decision rule (preregistered)

Verdict lines carry "for the enumerated Z_2 neighbour-reading rules, ring sizes, kick settings and N-PREP, under (xiv) measurement independence, kick settings as the admissible settings and complete detection records" and are generated from the measurements. Benchmarks (#1060 comment 7465023796): 2, the local bound; 2√2, the quantum maximum; 4, the algebraic maximum. Comparisons use S*² against 8 and S* against 4, exactly.

T-NL is reported as the kernel statement proved (with its hypotheses as stated in Lean, each N1 removal recorded), as refuted by a kernel-checked counterexample, or as open with the gap named; its verdict is the theorem statement, not a paraphrase. The enumeration verdicts:

- VOID: any control fails.
- BOUNDED-2: S* = 2 under O-all. Template: "No native law in the enumerated class exceeds 2 under H-REC-R; the class gives no route past 2."
- EXCEEDS-WITHIN-TSIRELSON: 2 < S* and S*² ≤ 8. Template: "Non-additive native dynamics exceed 2 without native-record signalling, up to S* = ⟨value⟩, within 2√2."
- EXCEEDS-BEYOND-TSIRELSON: S*² > 8. Template: "... reach ⟨value⟩ > 2√2 (the algebraic maximum 4 when S* = 4); native-record no-signalling does not select the quantum bound, and the class then owes an account of why physically accessible correlations obey 2√2."
- UNDECIDED: the stalled step is named.

Every EXCEEDS line also states S* under O-site and the Step 3 outcome; a witness whose response table a native record determines contradicts L-RC and voids the run. Not established outside what T-NL proves: other update forms and other record classes, and, if T-NL is not proved, larger rings, other alphabets and higher dimensions.

## 9. First cheap check

L-RC on paper and in Lean (under 150 lines expected), with K4/K5, then E-6 (minutes) with K1–K3 and K6. If L-RC fails, the no-signalling standard is restated before enumeration. If the size-6 enumeration returns BOUNDED-2, the size-8 sweep is replaced by a Step-0′ target: the strongest general statement explaining it (candidate: under the second-order form, the wing's own pre-setting pair, reached by no native record disjoint from the wing, makes every response dependence that survives native refinement local), attempted in Lean (§A.47 item 5); the size-8 enumeration runs only if that statement fails or is out of reach. A reviewer probe (size 6, single-site refinements, t ∈ {1, 2}, all 16 rules and four (D, k)) found S* = 2 with an unfiltered maximum of 4. If the size-6 enumeration returns an EXCEEDS witness that survives the full non-wing refinement, T-NL is false as stated; the witness is kernel-checked and the Lean target becomes the condition that separates it from the bounded rules.

## 10. Method

Step 0: L-A, L-RC. Step 1 (E-6): enumerate 16 rules × ring size 6 × (wing distance D, readout steps k) in {(1,1), (2,2), (2,3), (3,3)} × setting time t ∈ {1, 2} × arranged sets (all subsets of non-wing sites) × located regions of up to two sites at t' ≤ t; outcome functions optimized exactly. Step 2: T-NL in Lean, with N1–N4, its counterexamples extracted from Step 1's unfiltered laws. Step 3: repeat each EXCEEDS witness at the next ring size with two added arranged recorder sites. Step 4, only if T-NL fails or is out of reach: E-8, the same grid at size 8 (at size 8, every subset of the non-wing sites within distance 1 of either wing). Exact integers throughout. Herald sets are enumerated over single-site values only; for larger regions the region-value components are enumerated, since for fixed outcome functions a herald mixture's CHSH value does not exceed its largest component's. The size-8 cost is estimated from a timed size-6 run before launch.

## 11. Stops

A failed control; L-RC false; local computation beyond one hour (CI under §A.40, or stop with the partial table); Lean beyond 600 lines for T-NL (paper, gap named, strongest proved statement kept); a case outside the class.

## 12. Scope

CHSH; T-NL's stated hypotheses and the enumerated rules, sizes and arrangements; no claim about other update forms, SM §3.1's state-dependent graph, physical realization or the quantum set Q. No manuscript, ledger, registry or CI change.

## 13. Off-`main` dependencies (§A.42 item 8)

- NPREP (`research/nprep-1060-20261206`, `6dbe6c5b`): `fibre_coset`, `herald_chsh_le_two`, C3 and the S2 counts are support. They are restated and re-proved in the unit, or NPREP lands on `main` no later than this record.
- PREP-SHAPE P-3: re-derived (K6).
- H-SDC branch: provenance only.
- `chsh_pointwise` (COMPOSE-868, `verification/programmes/oi-qm/reconstruction/compose-868-20261206/lean/ClassicalComposition.lean`) and BELL-PHYS: on `main`.

## 14. Resources

One writer, one independent non-author reviewer; exact Python; standalone Lean against Mathlib; ordinary CI. Execution needs owner authorization.

## 15. Assumption most likely wrong

That H-REC-R's binding refinement, the complete non-wing state at a single pre-setting time, is the right standard. It quantifies over records no finite observer holds, and it excludes multi-time records, which can reach a wing's pair (N2). If T-NL holds only under that refinement, the bound rests on an idealized record class. Adding multi-time records only strengthens the filter, but where they reach the wing's pair the candidate mechanism does not apply and L-RC must carry the bound. A second risk: six-site rings leave little room for recorders, so an EXCEEDS witness may be a finite-size effect; Step 3 tests this.
