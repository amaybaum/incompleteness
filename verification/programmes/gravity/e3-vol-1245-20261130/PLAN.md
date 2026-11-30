# #1245 E3-VOL correction: bounded plan

## Status

- **Authorization of this plan.** Planning only. Owner `amaybaum`, 2026-11-30, verbatim: "Prepare bounded plans for the E3-VOL correction, nonequilibrium record formation and targeted mathematical verification. Coordinate A3-law with record formation. This authorizes planning only, not scientific execution or manuscript changes."
- **What executing it would need.** Each stage below needs its own recorded owner authorization (§A.45 rule 3), a designated writer and an independent non-author plan review before it starts. E3-VOL is owner-deferred (#1245 comment 7272956920, "Keep E3-VOL deferred"); this plan does not lift the deferral.
- **Evidence.** EVIDENCE.md (same directory): the defect, the 428-hit consumer list with provisional codes, the deferred status, the reading choices and the prior record. Pin: `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`.
- **Register.** The plan adds no physical postulate and adopts no premise. A reading of E3 chosen by the owner is a decision about what an existing input means and how far it is justified; it is not a new premise. A change to E3's content, or to the posits that fix the model's visible count, is a Layer-0 revision under §A.29 and is outside this plan.

## Goal link (§A.47)

- **Item served.** #1245 (tier High, owner 2026-11-25).
- **What the work would decide for it.** What E3 physically states and how far that is justified; which corpus statements consume E3, and in which reading; the status each keeps (SURVIVES, NARROWS, WITHDRAWN, NEEDS-DERIVATION); whether the ħ and S_BH calibration needs a state count, and of what. It is not revised once results are in. As a correction of an existing inconsistency, it is not displaced by ranking (§A.47 item 2).

## Three distinctions kept throughout

- **Mathematical possibility.** Whether a statement holds in the stated model: for example, whether $\|\mathcal C_V\times\mathcal C_B\|\le e^{A/4}$ can hold at ledger (viii) and (xiii) at a scale of order $l_p$.
- **Physical selection.** Whether nature, or a principle the corpus states and justifies, selects that statement: for example, whether the holographic bounds cited for E3 establish a count, an entropy of a law, or a correlation bound, and under which assumptions.
- **Operational realization.** Whether an embedded observer can access or test the quantity: for example, "effectively distinguishable" states, or the observer's accessible information.

Each stage records which of the three its finding concerns. A finding of one kind is not reported as a finding of another.

***

## Stage 0. The owner question (decided first)

Nothing in Stages 1 to 6 starts before the owner answers Q-E3.

### Q-E3

> **What does E3 state, physically, and for which object is that statement justified?** Choose one of R-C, R-E (with its law named), R-E′ (with "effectively distinguishable" defined), R-I, R-M, a combination with each part's object named, or N (no reading is currently sufficient for E3's stated role). Each option is judged on two counts only: (1) its physical meaning — which quantity of which object it bounds; and (2) its justification — what the cited sources [Bousso 2002; Bao-Carroll-Singh 2017] establish, under which assumptions, and whether those assumptions apply to the cosmological horizon and to the selected model.

**Rule (owner safeguard, 2026-11-30).** That a reading preserves more existing conclusions is not a criterion and is not weighed. Neither the number of consumers a reading keeps, nor the standing of the ħ and S_BH headline, nor any statement that "the framework needs" a reading (§A.29) enters the answer. The classification of consumers (Stage 2) and its decision rule follow from the reading the owner chooses and from that reading's justification; they are not used to choose it.

**Optional preparation, before the answer.** If the owner wants it, a bounded paper-only memo (Stage 0′) sets out for each reading its meaning and its justification and nothing else: what each cited source proves and under which assumptions (Step 4 literature search: Bousso's review for the covariant entropy bound's light-sheet setting; Bao-Carroll-Singh for the dimension reading; the Cohen-Kaplan-Nelson infrared-ultraviolet bound for the volume-versus-area tension; Harlow-Usatyuk-Zhao and Akers et al. on what fixes the Hilbert-space dimension); whether "effectively distinguishable" is defined anywhere in the corpus (§A.19 search); and which object of the model each reading would apply to. The memo classifies no consumer and makes no recommendation framed by consequences. It needs its own authorization.

### The options and what each would mean

The consequences listed are those that follow from the reading itself and from evidence already on `main`; Stage 2 verifies them. They are stated so that the owner sees them, not as reasons for or against.

| Option | Physical meaning | Justification to be assessed | What follows, on the evidence already on `main` |
|---|---|---|---|
| R-C | E3 caps the number of configurations of V and B, or the emergent Hilbert-space dimension, at $e^{A/4}$ | Whether the cited bounds establish a dimension cap (Bao-Carroll-Singh argue for local finite-dimensionality), and whether such a cap applies to a classical substratum's configuration set rather than to a quantum-gravity Hilbert space | For the selected model the cap is contradicted by $\ln\|\mathcal C_V\|\approx3.6e183$ against $A/4\approx2.3e122$ (REPORT-r5). Every consumer asserting the cap for the selected model is then contradicted unless the model or E3 is changed, which is a §A.29 Layer-0 question outside this plan. |
| R-E | E3 bounds the entropy of a named probability law on the region's configurations | Which law (Lemma 3's canonical law, a preparation law, a coarse-grained law), and whether the cited bounds concern that law's entropy | Under Lemma 3's canonical law, uniform on a finite representative (Main:60), the entropy equals the logarithm of the support size (control C1), so R-E with that law gives R-C's figure. A smaller figure needs a non-uniform normalized law: L10's territory, open and not adopted. |
| R-E′ | E3 bounds the number of states an embedded observer can effectively distinguish | A definition of "effectively distinguishable" (operational realization) and its justification | appendix-c:106 uses the term without a definition at the site. Without one this option is not yet a statement. |
| R-I | E3 bounds correlation (mutual information or entanglement entropy) across the boundary by its area | Whether the cited bounds are of this kind (Bousso's light-sheet entropy is not a mutual information), and the hypotheses under which the model satisfies it | SM's area-law lemma proves $I(V;V^c)\le\|\partial V\|\log_2 q$ for the mod-q wave equation in the uniform state class, under the hypothesis H-$\mu(\varphi,\Theta)$ (assumed, not adopted). It bounds no cardinality and no $H(V)$. |
| R-M | E3 is the boundary mode count $A/\epsilon^2$ with its energy slope | Already a named hypothesis (H-count); whether E3 adds anything to it | E3 and H-count would coincide in content; GR:58 states that S1–S4 do not supply H-count. |
| N | No reading is currently sufficient for E3's stated role | — | The answer names what is missing in each reading: for R-C, consistency with the selected model; for R-E, a specified law and a justification that the cited bounds concern it; for R-E′, a definition; for R-I, a justification that E3's sources are correlation bounds, and the hypothesis H-$\mu(\varphi,\Theta)$; for R-M, independent content beyond H-count. E3 then stands as an input whose content is open, and Stage 2 classifies consumers against the reading-independent core. |

The owner's 2026-11-25 questions (#1245 comment 7166798992) are answered within this frame: "which interpretation ... OI's foundational results actually require" is Stage 2's output, not Stage 0's input; "which is compatible with the lattice model" is part of the justification count; "whether the entropy interpretation can replace the cardinality interpretation without weakening existing theorems" is answered by Stage 2 after the choice and is not a criterion for it; "whether retiring A1 affects the distinction" has the recorded answer that the A1 retirement classified the E3 bound as A1-independent and left Sub:268(i) unedited (EVIDENCE §2), which Stage 2 re-checks.

***

## Stage 1. Fixing the decision rule (before any classification)

Once the owner has answered Q-E3, and before any consumer is read for classification, the writer commits to `main`-reachable text: the chosen reading R* with its object and justification as the owner stated them; the decision rule below with R* substituted; and the controls. The rule is not changed after the first consumer is classified.

### Decision rule

For each consumer site (Stage 2 inventory):

1. State the site's claim as written and the object it names.
2. Identify which reading the claim uses, from its text alone.
3. Trace its support across the corpus (§A.19, the code-review whole-framework rules): proofs, Lean modules, verification records. Classify the support layer (kernel, exact algebra, exhaustive finite computation, paper derivation, numerical, conjecture) and its conditions.
4. Assign one label:
   - **SURVIVES** iff the claim as written is true under R* for the object it names, with its support on `main` and every condition stated at the site.
   - **NARROWS** iff the claim as written is false or unsupported under R*, and a strictly weaker statement is true under R* with support on `main`. The weaker statement is written out.
   - **NEEDS-DERIVATION** iff the claim is not refuted under R* but its support lacks a step. The missing step is named. The claim is not presented as established until the step is supplied (Stage 5).
   - **WITHDRAWN** iff the claim is refuted under R* (a counterexample or a contradiction with an established statement on `main`, such as REPORT-r5's arithmetic) and no weaker statement with a role in the corpus survives.
5. Precedence when two labels seem to apply: a refutation decides between NARROWS and WITHDRAWN, never NEEDS-DERIVATION; an unrefuted claim is never WITHDRAWN without Stage 5.
6. Under outcome N, R* is replaced in steps 4 and 5 by "no reading of E3": a claim SURVIVES only if it holds without E3.

### Controls (answers known independently of this unit)

| Control | Known answer | Its source |
|---|---|---|
| C1 | The Shannon entropy of the uniform law on a finite set X is $\ln\|X\|$ | Elementary identity |
| C2 | Recomputed from the stated inputs, $\ln\|\mathcal C_V\|\approx3.5e183$ at $q=2$, $\epsilon=l_p$, against $A/(4l_p^2)\approx2.3e122$; ratio about 1.6e61 (within a factor 2 of REPORT-r5's figures) | REPORT-r5; EVIDENCE §1 recheck |
| C3 (positive) | GR §3.2's deep-sector cardinality corollary in its exact cone form (GR:132–:138 with Appendix B) uses no reading of E3, so it receives SURVIVES under every option, N included | Appendix B proof; h-bd-derive record |
| C4 (negative) | The statement "$\|\mathcal C_V\times\mathcal C_B\|\le e^{A/4}$ for the selected model at ledger (viii) and (xiii), with $\epsilon$ of order $l_p$" is refuted, so under R-C it receives NARROWS or WITHDRAWN, never SURVIVES | C2 |
| C5 (positive) | SM's area-law lemma, as a statement of $I(V;V^c)\le\|\partial V\|\log_2 q$ under its stated hypotheses, receives SURVIVES under every option | Its own proof (range-1 Markov property and chain rule) |
| C6 (mechanical) | Each of the 125 FULL hits receives the label of its byte-identical chapter line | EVIDENCE §3.1 |

A verdict is void if any control fails or is vacuous (§A.29; code-review rules on controls). Labels are generated from the per-site records, not drafted in advance.

***

## Stage 2. Classification of consumers under R*

**Inventory.** Every site coded A1, A2, D, T, B, V, M or C in EVIDENCE §3, with their FULL mirrors; every F or K site that also carries pattern P05, P06 or P12, re-read to confirm it is outside the question; and the five E3-coupled H-BD clauses of the derive record (U1, U3a, U5a, U10a, U12g), whose GAP verdict is conditional on the cardinality reading.

**Items with a specific question.**

- Sub:129 (code T): which step of Theorem 23 Stage 1 uses E3 in deriving C1 and C4, and in which reading. If a step uses R-C, that step is classified like an A1 site.
- GR:589: the two finiteness clauses are classified separately: the cone clause ($\mathcal C_{B_n}$ a finite set of sites) and the holographic clause.
- ch18:178–179: the bound and the recurrence illustration are classified separately; the illustration is conditional on a stated magnitude.
- appendix-c:106: the internal tension between "read as a dimension cutoff" and "not a count of microscopic configurations".
- Main:226 (code V): the count of positions against the cardinality of the configuration space. Main is upstream of every companion paper; its correction cannot depend on a downstream result (code-review rules).
- Methodology:152 against Main:48: the ground of Lemma 1.
- SM:46 against GR:98 and ch07:61: whether the boundary count is defined (GR) or derived from the holographic bound (SM).
- Structure §7.7.1 (:451–:508, :881, :1030), ch14:144, ch07:61: claims that the framework produces or satisfies the holographic bound, under R*.
- Sub:48, ch02:24, ch03:212: the 10^122 ratio stated as a ratio of storage or capacities, against the visible capacity of EVIDENCE §1.
- Computation:120–:134 and ch14:272: the patch-budget hypothesis is a named hypothesis; the question is only whether its statement relies on E3's reading.
- appendix-a G2: whether the row's name "Bekenstein bound" states a bound under R*.

**Output.** One record per site: claim, reading used, support layer and conditions, label, the narrowed statement (NARROWS) or the missing step (NEEDS-DERIVATION), the stage of the three distinctions it concerns, and the control results. Independent non-author result review follows before any correction is proposed.

***

## Stage 3. Calibration chain: does the ħ and S_BH calibration need a state count?

**Question, fixed in advance.** For the chain H-count (GR:58), the rate ratio (GR:70), H-slope and $\hbar=\tau_K/\beta_E$ (GR:74–:86), the status statement (GR:88), $\epsilon^2=A/N_{\rm modes}$ (GR:98), §5 (GR:316–:318), U1–U3 and C1′–C3′ (GR:621–:633), S1–S4 (GR:663–:673), and Theorem 23 Stage 3 (Sub:216): does any step use (a) a counting measure, and if so on which set; (b) a bound on a total cardinality, $\|\mathcal C_V\times\mathcal C_B\|$, $\|\mathcal C_H\|$ or $\|S\|$, by $e^{A/4}$; (c) only the energy derivative of $\ln\Omega_H$?

The check is a step-by-step trace of each displayed equation and named condition, recording for each the set counted, the quantity consumed and its source. It does not evaluate whether H-count is true.

**Outcomes and what each means for the headline** (the relations $\hbar=c^3\epsilon^2/(4G\sigma)$, $\epsilon=2\sqrt\sigma\,l_p$ and the 1/4, GR:12, :24, :28):

| Outcome | Finding | Meaning for the headline |
|---|---|---|
| K0 | The chain uses a counting measure only on the hidden energy shell and consumes only $\partial_E\ln\Omega_H$; no step bounds a total cardinality by $e^{A/4}$ | The headline does not depend on E3's reading. Its stated conditions are unchanged. Sites that describe $S_{\rm dS}$ as an "information capacity" or "storage capacity" (S1 at GR:665; Sub:48) are classified in Stage 2 as wording, not as calibration. |
| K1 | As K0, and the chain's count is H-count's own: an energy-dependent multiplicity that scales with area, for a hidden sector of the selected model whose configuration count scales with volume | The headline stays conditional on H-count, as stated. The volume-versus-area question for H-count's energy-dependent multiplicity in the selected model is recorded as an assumption-watch marker for #1245 and is not resolved by this plan. |
| K2 | Some step needs a total cardinality bound by $e^{A/4}$ | The calibration is narrowed: it is stated as conditional on that count hypothesis, named; where the selected model violates the hypothesis (control C4), the calibration is stated as not established for that model. The headline sites (abstract, introduction, Tier 1, §5, §8.5(b), SM:1394, :1586, Structure:180, :184, book ch07 and ch09 mirrors) carry the condition. Withdrawal of any part follows Stage 5. |

Stage 3 runs after Stage 0 and may run in parallel with Stage 2. Its outcome does not feed back into Q-E3 (Stage 0 rule).

***

## Stage 4. Correction scope (sites only; executed later under separate approval)

The correction is the minimum change that each Stage 2 or Stage 3 label requires (§A.25), mapped site by site to its label before review. It is executed only under a separate owner authorization and an independent non-author review. Candidate sites, conditional on their labels:

- **E3 itself:** `papers/Substratum.md:82`, `:123`, `:216`, `:229`; `book/ch02-substratum.md:56`, `:62`, `:90`, `:120` and FULL:688, :694, :722, :752 (only if the owner's answer changes how E3 is stated).
- **A1 and A2:** `papers/Substratum.md:268` (i); `papers/GR.md:589` (holographic clause); `book/ch18-beyond.md:178`, `:179` and FULL:4913, :4914; `book/appendix-c-objections.md:106` and FULL:6265.
- **T:** `papers/Substratum.md:129`.
- **B:** `book/ch18-beyond.md:168` and FULL:4903; `book/appendix-c-objections.md:108` and FULL:6267; `book/ch02-substratum.md:24`, `:34` and FULL:656, :666; `book/ch01-observation.md:34` and FULL:367; `book/ch03-structural-realism.md:212` and FULL:1075; `book/ch07-gravity.md:61` and FULL:1928; `book/ch14-quantum-computing.md:144`, `:272` and FULL:3748, :3876; `book/appendix-a-prediction-status.md:106` and FULL:5557; `papers/Main.md:48`, `:714`; `papers/Methodology.md:152`; `papers/SM.md:46`; `papers/Structure.md:451`, `:453`, `:463`, `:497`, `:504`, `:506`, `:508`, `:534`, `:881`, `:1030`; `papers/Computation.md:120`, `:124`, `:134`; `papers/Substratum.md:48`.
- **V:** `papers/Main.md:226`.
- **M and C:** only where Stage 2 or Stage 3 assigns a label other than SURVIVES; under K2, the headline sites listed in Stage 3.
- **H-BD records:** none. Frozen and preserved records are not edited (§A.39, §A.42 item 6, §A.46); the derive record's open item for E3-VOL is answered in a new record.

**Propagation (§A.25).** Main first, since it is upstream; then companion papers, chapters and FULL together (§A.14); re-grep with EVIDENCE §3.1's pattern set plus the distinctive phrases of each changed sentence, with surviving counts stated; counts and tables (appendix-a) re-checked; `.tex` and `.pdf` regenerated with `sh ./build.sh` for each touched paper and with `--book`, with page-count and dropped-glyph checks; the census registry checked if a cited kernel identifier is touched (§A.35). Added lines are scanned for the §A.32 and §A.33 phrase families. No dated notes or self-narration (§A.27, §A.30).

***

## Stage 5. Theorem recovery before any withdrawal or substantive narrowing

Before a label of WITHDRAWN, or a NARROWS that removes an unrefuted mathematical claim, is accepted, the writer records a recovery attempt in the paper where the result belongs (code-review rules, "Theorem recovery before concession"):

- the strongest existing result on `main`, its hypotheses and dependencies;
- the proposed derivation or repair, for example a measure-form statement for a named law (L10 territory), or a correlation-form statement from SM's area-law lemma, where the claim's role allows it;
- the verification performed and its layer;
- the precise remaining gap.

A refuted claim (for example, one contradicted by control C4) is corrected without waiting for recovery; its weaker valid content is kept. Failure to recover is not disproof: an unrefuted claim whose recovery fails is NEEDS-DERIVATION, stated as open or conditional, not withdrawn. A recovery that needs a substantial derivation, including any work on L10, is scoped as its own unit under its own authorization and review, coordinated with the H-BD programme under #1245.

***

## Stop conditions

- The owner has not answered Q-E3: nothing after Stage 0 starts.
- A control fails or is vacuous: the stage's verdicts are void; stop and report.
- A stage would need a new physical postulate, a change to E3's content, a change to a posit that fixes the visible count, or a computation beyond hand-checkable arithmetic: stop and return to the owner (§A.29).
- A provenance anomaly (§A.26): sweep, then halt.
- The trace finds a consumer outside the inventory: record it, add it to the inventory under the fixed rule, and continue; if it changes Stage 3's outcome class, stop and report.

## What this plan and its stages do not establish

- Which reading is physically correct. The owner's answer to Q-E3 fixes the reading the corpus uses and records its justification; it does not establish the holographic bounds.
- Any result of L10, or any measure-form H-BD.
- Whether H-count is true, or whether the selected model's hidden sector satisfies it.
- Any correctness gain (§A.23): the work is on the consistency axis. A narrowing can hold or lower correctness, never raise it.
- Anything about the patch-budget hypothesis beyond whether its statement relies on E3's reading.
- Any change to frozen or preserved records, or to the H-BD verdicts.

## Sequence and reviews

1. Independent non-author review of this plan and EVIDENCE.md.
2. Owner answer to Q-E3 (optionally after a Stage 0′ memo under its own authorization).
3. Stage 1 commit of R*, the rule and the controls.
4. Stages 2 and 3 (paper-only), then Stage 5 for any candidate withdrawal; independent result review.
5. Owner decision on the correction; Stage 4 under its own authorization, writer and independent review; merge by separate owner decision.
