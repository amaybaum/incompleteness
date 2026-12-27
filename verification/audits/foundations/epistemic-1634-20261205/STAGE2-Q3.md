# OI-EPISTEMIC-1 (#1634): Stage 2 result, Q3 only

**Standing.** This is Stage 2, limited to Q3, of the plan `verification/audits/foundations/epistemic-1634-20261205/PLAN.md@acba4596830ecdcfa11096856cf324dac4359af7` (§2 Q3, §7 Stage 0 and Stage 2). It runs under the owner decision at #914 comment 7439184763 (`amaybaum`, 2026-12-05), "Proceed as suggested", which answered the proposal: "Authorize #1634 Stage 2 (Q3 only), paper-only, after the Stage 1 review confirms; Q3 confirmed as #1634's; quantum self-reference stays in #1723. If Q3 yields nothing beyond OVERLAP, close #1634." The standing constraints of #914 comment 7438942660 and #914 comment 7439048549 still apply: no new physical premises, computations or manuscript changes, and minimum-sufficient verification. The result is paper-only. It was written by a model. One independent non-author review is recorded in §6, and this revision applies its findings. It adopts no premise, runs no computation and proposes no manuscript edit. Stage 3 (literature attribution) is not run.

**Goal link (§A.47).** #1634. This stage decides whether the limits on an embedded observer's self-knowledge already follow from OI's observational incompleteness as established on `main`, or whether the existing results show an additional limit from self-reference. It also decides whether the GR:364 assertion about Wolpert and Breuer holds at its stated scope.

**Pin.** Sources are read at `main` `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (abbreviated `@M`). The #1723 comparison is read at `eaac62352200ec907c0ec18f656f173897d3527d`, which is an ancestor of `@M`. Abbreviations: **S** = `papers/Substratum.md@M`; **R** = `verification/audits/foundations/epistemic-1634-20261128/REPORT.md@M`; **H** = `verification/programmes/oi-qm/reconstruction/hobs-readiness-self-reference-914-20261202/2-H-SR-RESULT.md@eaac62352200ec907c0ec18f656f173897d3527d`.

**Hypotheses used.** Only the plan's §3 table: K-PASS, K-FIN and K-KNOW. No cell uses K-BND, K-SUPP, K-MENU or K-REAL. "Full admissible support" below is the specialization of K-KNOW in which the known support $A$ is the whole carrier.

**Literature access.** Breuer (1995) is read here only as the corpus records it: H:48, "proper inclusion and meshing conditions concern contemporaneous apparatus restrictions of global states"; R:77, "physical discrimination of present states when the apparatus is part of the system it measures"; and `book/ch03-structural-realism.md@M:214`, "no observer can perform an accurate measurement of the complete state of any system in which that observer is contained". The linked copy of the paper is a scanned image whose text could not be extracted without tooling this stage does not authorize. Every cell that matches Breuer's hypotheses to an OI setting is therefore conditional on this recorded reading. Wolpert (2008) is read as H:46 records it: Proposition 1(ii) and Theorem 1. Popper (1950) and Lloyd's self-prediction argument are unchecked references and are left to Stage 3.

***

## 1. Controls

| Control | Check | Result |
|---|---|---|
| Preserved: Prop 24.5(i), (ii) | S:348-357 re-read. Used unchanged in cells Q3-2 and Q3-3. | Pass |
| Preserved: #1634 report, instance and uniform directions, count bound | R:25-33 re-read. The proof "works with arbitrary case sets" (R:33), so it applies to a carrier that contains record registers. | Pass |
| Preserved: pigeonhole limit | S:361: "A stored record with only $R$ possible values cannot distinguish all $\lvert A\rvert>R$ admissible initial states." | Pass |
| Preserved: #1723 verdict | H:23 gives $r_p\oplus r_y=1$ for both source values and every fixed $f$. H:48 gives the verdict "known diagonalization in a bounded reversible model". Both are cited unchanged. Nothing from #1723's physical-admission scope (H:40-42) is used. | Pass |
| Positive: swap model | $\varphi(v,h)=(h,v)$. With the two readings retained outside $\Omega$, the current state is identified (S:359). Cell Q3-3 must preserve this, and it does: the readings are external to the carrier. | Pass |
| Negative: same swap model with records inside the carrier and full admissible support | The current visible coordinate is one bit and the global state has four values. Each readout value has a two-element preimage, so the complete state is not identified. Cell Q3-3 reproduces this. | Pass |
| Directional (§A.34) | Each row checks → (the OI result implies the barrier) and ← (the barrier implies the OI result) separately. A "neither" entry names the feature that blocks the implication. | Pass |
| Scope | Quantum self-reference and physical self-reference as a source of quantum structure belong to #1723. Cells that would enter them are marked STOP-SCOPE without argument. | Pass |

***

## 2. Directional table

Layers: P = paper proof; Rv = paper proof with independent model review, preserved but not established; I = interpretive prose.

| # | OI result | Self-reference barrier | → OI ⇒ barrier | ← barrier ⇒ OI | Hypotheses | Verdict |
|---|---|---|---|---|---|---|
| Q3-1 | Single-time incompleteness: $\varphi$ a bijection on $\mathcal C_V\times\mathcal C_H$, $r=\pi_V$, $\lvert\mathcal C_H\rvert\ge2$, every state admissible | Breuer, classical, as recorded: an apparatus properly contained in a system cannot distinguish all states of that system from its contemporaneous state | **Yes**: OI's model satisfies the barrier's conclusion under a product carrier, a bijective update, $r=\pi_V$ and full support (P, two lines; argument below). Conditional on the recorded reading of Breuer. | **No.** "Not all states are distinguished" says only that some fibre is non-singleton. That is weaker than the every-fibre ambiguity of Prop 24.5(ii), and Breuer's statement also carries no preparation support, no known dynamics and no multi-time record, so it yields neither the fibre criterion (S:350) nor the count bound for a general $A$ (R:33). R:77 already states that extending Breuer to inference "requires specifying the total accessible record and the warranted preparation and model class". | K-PASS, K-FIN; full admissible support | → SYNTHESIS; ← OVERLAP |
| Q3-2 | Prop 24.5: some passive records identify the current state, hidden coordinate included, given known $P$ and support $A$, with records retained outside $\Omega$ | Breuer, classical, as recorded | **Neither.** The two results are compatible because their hypotheses differ: Prop 24.5 restricts support and keeps its records outside the carrier ("supplies no physical record-storage … mechanism", S:361). | **Neither**, for the same reason. | K-KNOW, K-PASS | OVERLAP (S:361; R:77; `papers/Computation.md@M:72`) |
| Q3-3 | Plan question: Prop 24.5's setting with the observer's record registers inside $\Omega$. Does Breuer restrict instance identification, uniform identification, or neither? | Breuer, classical, as recorded | **Both are restricted, for the complete-state target only, at full admissible support.** With restricted support, **neither** is restricted beyond the count bound. Argument below (P). | — | K-KNOW, K-PASS, K-FIN | SYNTHESIS |
| Q3-4 | Trace-out: OI's reduced law is the marginal of a classical bijection (Main §3.4) | Breuer, quantum (meshing conditions on algebras of observables) | Not attempted. It needs an explicit formal map from the classical passive model to Breuer's operator-algebraic setting (compare Stage 1 cell 12), and it falls under quantum self-reference, which is #1723's. | Not attempted | — | STOP-SCOPE |
| Q3-5 | OI incompleteness as established: fibre non-identification (S:350, R:25-31) and the per-process capacity bound $m\ge2^{I^*}$ (`papers/Main.md@M:526`) | Wolpert Prop 1(ii): diagonal, the negation of the device's own conclusion (H:46) | **No.** In the #1723 circuit every state evolves to a definite record pair, and $r_p\oplus r_y=1$ holds for every $f$ and both source values (H:23). The obstruction comes "through delivery and the later complement action" (H:48), not from a non-singleton fibre. The diagonal limit is therefore not a consequence of limited access. | **No.** The diagonal argument uses no hidden sector and supplies no fibre, trace-out or capacity statement. It also assumes that the device's setups are available (H:46; `papers/GR.md@M:364` parenthetical), which OI's results do not assume. | — | OVERLAP (H:46-48; `papers/Methodology.md@M:469`; `book/ch00-introduction.md@M:67`, "parallel rather than identical") |
| Q3-6 | — | Wolpert Theorem 1: reciprocal inference between two devices | H:46 leaves its "reciprocal-device hypotheses … unevaluated". Evaluating them would be a new technical argument inside #1723. | — | — | STOP-SCOPE |
| Q3-7 | GR:364 factoring argument: an adjudication procedure is a function of the accessible data, and both descriptions are built from the same data | Breuer; Wolpert | **Neither.** See §3. | **Neither.** See §3. | — | Finding (§3) |

### Arguments

**Q3-1 →.** The hypotheses are a product carrier $\mathcal C_V\times\mathcal C_H$ with $\lvert\mathcal C_H\rvert\ge2$, a bijective update $\varphi$, the readout $r=\pi_V$, and full admissible support. Embeddedness alone does not give the result. Under these four hypotheses OI's model satisfies the barrier's conclusion. Fix a time $t$. The apparatus reading is $\pi_V(\varphi^t s)$. Because $\varphi^t$ is a bijection, the preimage of each visible value has exactly $\lvert\mathcal C_H\rvert\ge2$ elements. So no contemporaneous apparatus reading distinguishes all global states. The same holds with the apparatus's own record registers placed inside $\mathcal C_V$, since the readout still factors through the proper coordinate. Equivalently, this is the count bound (R:33) with $A=\Omega$ and $K\le\lvert\mathcal C_V\rvert<\lvert\Omega\rvert$. The argument uses the product carrier, the bijective update, the coordinate readout and full support, together with the embeddedness $V\subsetneq S$ of `papers/Main.md@M:36`. It does not use self-reference. Productivity test (plan §4): it fails, because it restates the pigeonhole limit (S:361). Verdict: SYNTHESIS.

**Q3-3.** Let the carrier be $\Omega'=\Omega\times\mathcal R$, with records written by the known bijection $P'$ and a contemporaneous readout $\pi'$ of the visible part, registers included. Apply R:25-33 with case set $A'$ and $\pi=\pi'\circ P'^k$.

(a) *Full admissible support*, $A'=\Omega'$, with the registers' initial contents unrestricted. Every fibre has $\lvert\mathcal C_H\rvert\ge2$ elements (Q3-1). So the complete current state fails at every record, which is the instance case, and also fails as a uniform target. A target constant on the fibres is still identified, for example the register's own value or $v_t$. Breuer's barrier, read this way, restricts complete-state self-knowledge, not partial targets.

(b) *Restricted support*, $A'=A\times\{\text{blank}\}$ under K-KNOW. The instance and uniform criteria of R:25-31 apply unchanged. Uniform recovery of the complete state requires $\lvert A\rvert\le K$, where $K$ is the number of attainable readings (R:33). A singleton fibre for a particular record is possible whenever Prop 24.5(i) gives one on the enlarged carrier. Part (b) partly overlaps `papers/Computation.md@M:72`, which already places Prop 24.5's identification with a specified preparation support beside Breuer's bound. SYNTHESIS rests on the instance/uniform split at full support in (a).

So the answer to the plan's question is: under Breuer's recorded hypotheses, both instance and uniform identification fail for the complete state; under a restricted preparation, Breuer adds nothing to the count bound. Both parts are instantiations of R and S:361. Productivity test: it fails. Verdict: SYNTHESIS.

***

## 3. The GR:364 check

The text at `papers/GR.md@M:364` reads: "Wolpert's limits of inference [9] and T. Breuer's self-measurement theorem [55] establish barriers of the same type for any embedded inference device under far weaker assumptions, corroborating that the limitation is device-general rather than model-specific (their results, unlike the factoring argument, do assume free availability of the device's setups)."

Each part of the sentence, checked against the sources:

1. **"Of the same type."**
   - *Breuer.* Partly supported. Breuer's barrier, as recorded, is a limit from proper inclusion and contemporaneous restriction. Like the factoring argument, it says that something not determined by the accessible data cannot be read from those data (Q3-1). The two have different targets, however. Breuer concerns distinguishing global states. The factoring argument concerns adjudication between two descriptions with identical observational content, where the target is not a function of the supported states at all.
   - *Wolpert.* Not supported. Prop 1(ii) is a diagonal limit that holds with no unread state and no limit on access (Q3-5; H:46-48).
2. **"Under far weaker assumptions."** Not supported as stated. The sentence's own parenthetical names an assumption that the factoring argument does not need: setup availability (Wolpert; H:46). Breuer's classical result needs proper inclusion. The meshing condition belongs to his quantum version (H:48). These assumptions differ from the factoring argument's rather than being uniformly weaker.
3. **"Corroborating that the limitation is device-general."** Not supported. Neither result implies the factoring limitation, and the factoring limitation implies neither result (Q3-7). The factoring argument is device-general by its own form, since any procedure is a function of the accessible data. It needs no corroboration from these results, and they supply none.

**Finding (for the owner; no edit).** GR:364 is stronger than its sources support. A form that the sources support: Breuer's self-measurement theorem gives a related limit from the apparatus's proper inclusion in the system it measures; Wolpert's inference limits are a diagonal limit of a different kind that assumes the availability of the device's setups; neither implies the factoring argument. The minimal narrowing is recorded here and not applied:
- "of the same type" → "related";
- "under far weaker assumptions" → "under different assumptions";
- the clause "corroborating that the limitation is device-general rather than model-specific" is deleted.

Under §A.25 the same correction reaches the mirrors `book/ch07-gravity.md@M:195` and `book/The-Incompleteness-of-Observation-FULL.md@M:2062`, and the derived files `papers/GR.tex@M:2497` and `book/The-Incompleteness-of-Observation-FULL.tex@M:9927`.

**Related finding.** `papers/Main.md@M:38` calls the embedded-representation limit "the same form of diagonal that limits formal systems (Gödel [49]) and embedded inference devices (Wolpert [50])".
- That wording identifies OI's argument with the Gödel/Wolpert diagonal, and no formal map establishes the identification. This conflicts with the bridge rule ("Do not promote a shared necessary ingredient into an identification … without an explicit formal map").
- On an infinite carrier, which `papers/Main.md@M:734` leaves open, the cardinality form of the proper-inclusion argument fails. A proper part can be equinumerous with the whole, so only the coordinate-readout form survives.
- The passage is interpretive and says these results "corroborate … rather than supply" it, so no proof in Main depends on it.
- It is in tension with `book/ch00-introduction.md@M:67` ("parallel rather than identical").

This is recorded as a scope finding for the owner. The minimal narrowing is recorded here and not applied: "This is the same form of diagonal that limits" → "This parallels the diagonal limits on". No proof in Main uses the sentence.

***

## 4. Verdict

| Verdict | Cells |
|---|---|
| OVERLAP | Q3-1 ←, Q3-2, Q3-5 |
| SYNTHESIS | Q3-1 →, Q3-3 (both fail the productivity test; both are conditional on the corpus's recorded reading of Breuer) |
| GEM | none |
| STOP-SCOPE | Q3-4 (formal map; quantum self-reference, #1723), Q3-6 (Wolpert Theorem 1, #1723) |
| REFUTED | none |

**Answer to Q3.** On the existing results:
- On a product carrier with a bijective update, the readout $\pi_V$ and full admissible support, OI's model satisfies the conclusion of the Breuer-type limit on complete-state self-measurement (Q3-1 →). It is a limited-access limit. Under a restricted, known preparation it adds nothing beyond the count bound (Q3-3).
- The diagonal limit (Wolpert Prop 1(ii), realized in the #1723 circuit) does not follow from OI's observational incompleteness. Neither does OI's incompleteness follow from it (Q3-5). This additional limit from self-reference is already stated on `main` (H:46-48).

Every control passes. One manuscript assertion (GR:364 and its two book mirrors) is stronger than its sources, and one interpretive passage (Main:38) has a scope tension. Both are reported to the owner without edits.

***

## 5. Implication under the owner's decision

The decision reads: "If Q3 yields nothing beyond OVERLAP, close #1634." In summary, Q3 yields no new result, plus two manuscript scope findings (GR:364 and Main:38). On the letter of the condition, its two SYNTHESIS cells go beyond OVERLAP. Two points bear on that reading:
- Both SYNTHESIS cells fail the productivity test. Each is a short instantiation of the pigeonhole limit (S:361) and the #1634 report's criterion (R:25-33).
- Both rest on a reading of Breuer that this stage could not check against the paper's text.

Whether to close #1634, or to keep it open for Stage 3 attribution of the SYNTHESIS cells (Stage 1's four and these two), is the owner's choice. Stage 3 is not authorized and was not run. Whatever the owner decides, the following hand-offs stand:
- the GR:364 and Main:38 findings, for an owner decision on a propagated correction;
- Q3-4 and Q3-6, to #1723;
- a check of the Breuer reading against Propositions 1–2 of the paper, which would be the first step of any Stage 3 work on Q3-1 and Q3-3.

The GR:364 and Main:38 corrections stand whether or not #1634 closes. Under §A.47 item 2 they are not delayed, and each needs its own accountable home.

***

## 6. Review

One independent non-author review of `6c625d9d1f04a05c91071b9c690e3aa12e5a8254` returned CONFIRMED WITH CORRECTIONS. None of its findings was blocking. This revision applies its findings 1–8 and its clarification of §5.
