# #1245 E3-VOL correction: bounded plan (rev2)

## Status

- **Revision.** rev2 answers the targeted re-review of rev1 (commit `f6f02018`: eleven of thirteen required changes and all ten nits met; two items and three nits open). rev1 answered the independent plan review of rev0 (commit `20857efd`, verdict REVISE: 13 required changes, 10 nits). The item-by-item maps supplied to the reviewers are provenance held off the repository. Nothing else is changed.
- **Authorization of this plan.** Planning only. Owner `amaybaum`, 2026-11-30, in the coordinating conversation, verbatim: "Prepare bounded plans for the E3-VOL correction, nonequilibrium record formation and targeted mathematical verification. Coordinate A3-law with record formation. This authorizes planning only, not scientific execution or manuscript changes." No GitHub record of it exists yet; the GitHub record is cited with author and time when the plan lands (EVIDENCE §7).
- **What executing it would need.** Each stage below needs its own recorded owner authorization (§A.45 rule 3), a designated writer and an independent non-author plan review before it starts. E3-VOL is owner-deferred (#1245 comment 7272956920, "Keep E3-VOL deferred"); this plan does not lift the deferral.
- **Evidence.** EVIDENCE.md (same directory): the defect, the 428-hit consumer list with provisional codes, the deferred status, the reading choices and the prior record. Pin: `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`.
- **Register.** The plan adds no physical postulate and adopts no premise. An owner answer that reads Sub:82 as written fixes what an existing input means and how far it is justified. An answer that changes E3's object or quantity (marked "content change" in Stage 0), or a change to the posits that fix the model's visible count, is a Layer-0 revision under §A.29: it is routed to that test (preserved results declared in advance as its controls, and at least one independent prediction or postdiction) and is outside this plan's execution stages.

## Goal link (§A.47)

- **Item served.** #1245 (tier High, owner 2026-11-25).
- **What the work would decide for it.** What E3 physically states and how far that is justified; which corpus statements consume E3, and in which reading; the status each keeps (SURVIVES, NARROWS, NEEDS-DERIVATION, WITHDRAWN); whether the ħ and S_BH calibration needs a state count, and of what. It is not revised once results are in. As a correction of an existing inconsistency, it is not displaced by ranking (§A.47 item 2).

## Three distinctions kept throughout

- **Mathematical possibility.** Whether a statement holds in the stated model: for example, whether $\|\mathcal C_V\times\mathcal C_B\|\le e^{A/4}$ can hold at ledger (viii) and (xiii) at a scale of order $l_p$.
- **Physical selection.** Whether nature, or a principle the corpus states and justifies, selects that statement: for example, whether the holographic bounds cited for E3 establish a count, an entropy of a law, or a correlation bound, and under which assumptions.
- **Operational realization.** Whether an embedded observer can access or test the quantity: for example, "effectively distinguishable" states, or the observer's accessible information.

Each stage records which of the three distinctions its finding concerns. A finding of one kind is not reported as a finding of another. In particular, a conflict between a reading and the selected model is a finding of mathematical possibility about their conjunction; it is not evidence about the reading's justification.

***

## Stage 0. The owner decisions (taken first)

Nothing in Stages 1 to 5 starts before the owner answers Q-E3. D-REF (below) is a separate decision and does not wait for Q-E3.

### Q-E3

> **What does E3 state, physically, and for which object is that statement justified?** Choose one option from the list below, a combination with each part's object named, another named object (judged the same way), or N (no reading is currently sufficient for E3's stated role). Each option is judged on two counts only: (1) its physical meaning — which quantity of which object it bounds; and (2) its justification — what the cited sources [Bousso 2002; Bao-Carroll-Singh 2017] establish, under which assumptions, and whether those assumptions apply to the cosmological horizon and to the object named. Whether the selected lattice model satisfies the reading is not part of its justification.

**Rule (owner safeguard).** Owner `amaybaum`, 2026-11-30, coordinating conversation, verbatim: "E3-VOL: Do not choose between state count and entropy merely because one interpretation preserves more existing conclusions. Determine what each interpretation physically means, which is justified, and what consequences follow. Allow the possibility that neither interpretation is currently sufficient." Accordingly, that a reading preserves more existing conclusions is not a criterion and is not weighed. Neither the number of consumers a reading keeps, nor the standing of the ħ and S_BH headline, nor the selected model's survival, nor any statement that "the framework needs" a reading (§A.29) enters the answer. The classification of consumers (Stage 2) and its decision rule follow from the reading the owner chooses and from that reading's justification; they are not used to choose it.

**What the answer records.** The chosen reading R*, with its object; for a combination, a map from each object to its reading; and R*'s status, following the code-review rule on conditional claims: **justified** (the cited evidence establishes it for that object), **posited** (adopted as a named hypothesis without that evidence), or **open**. The answer cites the evidence on which a status of justified relies.

**Stage 0′ (default).** Justification is an evidential question, so a bounded paper-only memo precedes the owner's answer unless the owner waives it on the record. The memo sets out, for each option, its meaning and its justification and nothing else: what each cited source proves and under which assumptions (Step 4 literature search: Bousso's review for the covariant entropy bound's light-sheet and energy conditions; Bao-Carroll-Singh for the dimension reading; the Cohen-Kaplan-Nelson infrared-ultraviolet bound for the volume-versus-area tension and its admissible-state restriction; Harlow-Usatyuk-Zhao and Akers et al. on what fixes the Hilbert-space dimension); whether "effectively distinguishable" or an admissibility criterion is defined anywhere in the corpus (§A.19 search); and which object of the model each option would apply to. The memo classifies no consumer, states no consequence for consumers and makes no recommendation. It needs its own authorization.

### The options

Each option is marked **reading** (a reading of Sub:82 as written: "The entropy of any bounded region is finite and scales as the area of its boundary") or **content change** (it changes E3's object or quantity, and goes to the §A.29 Layer-0 test).

| Option | Physical meaning | Mark | Justification to be assessed |
|---|---|---|---|
| R-Cs | The number of substratum configurations of V and B, $\|\mathcal C_V\times\mathcal C_B\|$, is at most $e^{A/4}$ | Reading, under the identification of entropy with the logarithm of a number of states, which is itself part of what is judged | Whether the cited bounds concern a count of a classical substratum's configurations |
| R-Cd | The dimension of a named Hilbert space is at most $e^{A/4}$ | Reading, under the same identification | Whether the cited bounds (Bao-Carroll-Singh argue for local finite-dimensionality) concern that Hilbert space; which Hilbert space is named |
| R-E | The entropy of a named probability law on the region's configurations is at most of order $A/4$ | Reading | Which law. The law is fixed by a physical criterion stated independently of whether the bound holds (for example Lemma 3's canonical law, or a preparation law specified on its own grounds); a law chosen so that the bound holds is not admissible (§A.29) |
| R-E′ | The number of states an embedded observer can effectively distinguish is at most $e^{A/4}$ | Reading | A definition of "effectively distinguishable", fixed by an operational criterion stated independently of whether the bound holds |
| R-A | A count or entropy over the gravitationally or energetically admissible states of the region is at most of order $A/4$ | Reading, if the admissibility criterion is taken from the cited bounds' own hypotheses; otherwise content change | Which admissibility criterion (light-sheet and energy conditions; exclusion of black-hole-forming states), fixed independently of whether the bound holds |
| R-I | Correlation across the boundary (mutual information or entanglement entropy) is at most of order the boundary size | Content change (quantity) | Whether E3's sources are correlation bounds (Bousso's light-sheet entropy is not a mutual information), and the hypotheses under which the model would satisfy it |
| R-B | The boundary layer alone has $\ln\|\mathcal C_B\| \sim A/4$ | Content change (object) | Whether the cited bounds concern a boundary layer's count |
| R-M | E3 is the boundary mode count $A/\epsilon^2$ with its energy slope | Content change (object and quantity) | Whether E3 adds anything to the named hypothesis H-count |
| Other | Any other named object and quantity | Marked when named | The same two counts |
| N | No option is currently sufficient for E3's stated role | — | The answer names what is missing in each option considered |

The list is not exhaustive; "Other" keeps it open.

### Outcomes of Q-E3

| Outcome | Meaning | Route |
|---|---|---|
| O-J | A reading is chosen with status justified | Stages 1–5 |
| O-P | A reading is chosen with status posited or open | Stages 1–5; every SURVIVES label carries R* as a named condition at its site |
| O-JV | A reading is chosen, whatever its status (recorded separately under O-J or O-P), and the selected model violates it (for R-Cs, by REPORT-r5's arithmetic) | Applies together with O-J or O-P. Stages 1–5 run; the conflict goes to the owner and to §A.29 posit review of (viii), (xiii) and a scale of order $l_p$, as hypotheses; Stage 2 does not decide which conjunct fails (Stage 1, step 7) |
| O-C | A content change is chosen | Routed to the §A.29 Layer-0 test before Stage 1; Stages 1–5 wait for its outcome |
| O-N | No option is currently sufficient | The answer names what is missing in each option: for R-Cs and R-Cd, a justification that the cited bounds concern that object (separately from the recorded conflict of R-Cs with the model, a consistency finding); for R-E, a law fixed independently and a justification that the bounds concern its entropy; for R-E′, an operational definition; for R-A, an admissibility criterion; for R-I, R-B and R-M, the Layer-0 justification a content change needs. Stages 1–5 run with "no reading of E3" in place of R* |

### Consequences the owner sees (not criteria)

Stated after the question so that they do not stand beside the options; Stage 2 verifies them.

- R-Cs: section 1 of EVIDENCE records that the selected model's count contradicts it at ledger (viii) and (xiii) and a scale of order $l_p$ (outcome O-JV, whatever R-Cs's status).
- R-Cd: for the fixed-basis Hilbert space of Main:270, whose dimension is $\|\mathcal C_V\|$, it has R-Cs's figure; for a Hilbert space fixed otherwise the arithmetic says nothing.
- R-E: under Lemma 3's canonical law on the product bijective carrier (Main:60), with (viii), the marginal on $\mathcal C_V\times\mathcal C_B$ is uniform and the entropy equals R-Cs's figure. A smaller figure needs a non-uniform law on $\mathcal C_V\times\mathcal C_B$ itself.
- L10: it concerns the deep law (REMAINDER:89, :165) and does not lower $H(V,B)$, so it supplies no smaller R-E figure. The owner reassessment's phrase "under the entropy reading (measure-form H-BD, L10)" does not match L10's content; the owner is asked to restate which route that phrase intends.
- R-E′ and R-A: neither a definition of "effectively distinguishable" nor an admissibility criterion is stated at the sites that use them.
- R-I: SM's area-law lemma proves $I(V;V^c)\le\|\partial V\|\log_2 q$ for the mod-q wave equation in the uniform state class, under the hypothesis H-$\mu(\varphi,\Theta)$ (assumed, not adopted).
- R-B: GR:316–:318 uses the value $\sigma N_{\rm modes} = A/(4l_p^2)$ of a boundary count.
- R-M: E3 and H-count would coincide in content; GR:58 states that S1–S4 do not supply H-count.

The owner's 2026-11-25 questions (#1245 comment 7166798992) are answered within this frame: "which interpretation ... OI's foundational results actually require" is Stage 2's output, not Stage 0's input; "which is compatible with the lattice model" is a finding of mathematical possibility recorded beside the answer (outcome O-JV), not part of justification; "whether the entropy interpretation can replace the cardinality interpretation without weakening existing theorems" is answered by Stage 2 after the choice and is not a criterion for it; "whether retiring A1 affects the distinction" has the recorded answer that the A1 retirement classified the E3 bound as A1-independent and left Sub:268(i) unedited (EVIDENCE §2), which Stage 2 re-checks.

### D-REF: statements refuted whatever E3 means (separate decision)

The code-review rules require a refuted claim to be corrected "without delay", and §A.47 item 2 says ranking never delays such a correction; E3-VOL is owner-deferred. The plan does not lift the deferral; it puts the conflict to the owner. Two statements are refuted independently of any reading of E3:

- `book/ch18-beyond.md:178` / FULL:4913: "$\|\mathcal{C}_V \times \mathcal{C}_B\| \le e^{10^{122}}$", stated as the bound that [Substratum §4] places on the substratum's visible-plus-boundary sector in general, with no reading qualifier. It is a cardinality statement, contradicted for the selected model at ledger (viii) and (xiii) and a scale of order $l_p$ by REPORT-r5's arithmetic.
- `papers/Main.md:226`: "$\|\mathcal{C}_V\| \sim (L_H/\epsilon)^3 \sim 10^{183}$". The figure $(L_H/\epsilon)^3$ counts sites; the configuration count is $q$ raised to the number of site values (two per site under (xiii)), so the order-$10^{183}$ figure is that of $\ln\|\mathcal C_V\|$, not of $\|\mathcal C_V\|$. If "positions" is meant as the single-particle position space, of about $10^{183}$ points, the defect is instead the equation of that space with $\|\mathcal C_V\|$; either way the statement is wrong as written. This is a mathematical error that does not involve E3. Main is upstream of every companion paper.

Candidates checked and not listed: Sub:268(i) carries the qualifier "read as a Hilbert-space dimension cutoff", so its status depends on Q-E3; ch18:168 ("bounds the *accessible* information ... the capacity of the visible sector and the boundary layer") depends on what "accessible information" names; ch18:179 is explicitly conditional ("For illustration only, if ...").

> **D-REF.** Are the two listed statements corrected now, as a separate minimum-necessary correction under its own authorization and independent review, or held with E3-VOL? The plan proposes no text for either.

***

## Stage 1. The decision rule (frozen at plan acceptance)

The rule text below, the controls and the inventory are frozen when the plan is accepted: the accepted plan is an immutable SHA pushed to the guiding PR, and making it reachable from `main` needs its own owner merge authorization. After the owner answers Q-E3, only R* (with its object map and status) is substituted. Any other change is an owner-approved amendment, recorded with its reason before any consumer is classified.

### Decision rule

For each consumer site (Stage 2 inventory):

1. State the site's claim as written and the object it names.
2. Identify which reading the claim uses, from its text alone. For a combined R*, the claim is evaluated under the reading that R*'s object map assigns to the object the claim names.
3. Trace its support across the corpus (§A.19, the code-review whole-framework rules): proofs, Lean modules, verification records. Record the support layer (kernel, exact algebra, exhaustive finite computation, paper derivation, numerical, conjecture) and every condition.
4. Determine exactly one status, in this order:
   - **refuted**: a counterexample, or a contradiction with an established statement on `main` (such as REPORT-r5's arithmetic), under R*;
   - otherwise **supported**: under R*, the claim as written for the object it names is supported on `main` at a named layer, with every condition stated at the site ("true under R*" means this for a physical claim);
   - otherwise **unsupported**: neither refuted nor supported.
5. Assign the label by status (the labels are an exclusive partition):
   - supported → **SURVIVES**. Under O-P, and under O-N's replacement where relevant, the label carries R* as a named condition at the site.
   - unsupported → **NEEDS-DERIVATION**, with the missing step named. A strictly weaker statement that is supported is recorded beside it as the part that may be presented as established. Stage 5 applies.
   - refuted, and a strictly weaker statement is supported → **NARROWS**, with the weaker statement written out.
   - refuted, and no weaker statement with a role in the corpus is supported → **WITHDRAWN**.
6. Under outcome O-N, R* is replaced in steps 2 to 5 by "no reading of E3": a claim is supported only if it holds without E3.
7. Under outcome O-JV, whatever R*'s status, the labels state the conflict between R* and the posits as a conjunction; they do not decide which conjunct fails.

### Controls (answers known independently of this unit)

Arithmetic checks (inputs, each with a failure mode):

| Check | Known answer | Failure mode |
|---|---|---|
| AC1 | The Shannon entropy of the uniform law on a finite set X is $\ln\|X\|$ | A computed entropy for the canonical law that differs from the logarithm of its support's size: halt and report |
| AC2 | Recomputed from the stated inputs, $\ln\|\mathcal C_V\|\approx3.55e183$ at $q=2$, $\epsilon=l_p$, against $A/(4l_p^2)\approx2.26e122$; ratio about 1.6e61 | A recomputation that disagrees with REPORT-r5 by more than a factor 2: halt and report |

Procedure controls (each site is added to the Stage 2 inventory as a control site):

| Control | Site | Known answer | Source |
|---|---|---|---|
| C3 (positive) | GR §3.2's deep-sector cardinality corollary, the exact cone clause only (GR:132's first sentence, "No quantity determined by the visible transition data on $[0, n\,\Delta t]$ depends on the cardinality $\|\mathcal{C}_{D_n}\|$ of the hidden sector beyond the causal cone $B_n$ ...", with Appendix B), excluding the H-BD sentence U3a | SURVIVES under every option, O-N included | Appendix B proof; h-bd-derive record |
| C4 (negative) | The statement "$\|\mathcal C_V\times\mathcal C_B\|\le e^{A/4}$ for the selected model at ledger (viii) and (xiii), with $\epsilon$ of order $l_p$" | Under R-Cs: NARROWS or WITHDRAWN, never SURVIVES. Under R-E with Lemma 3's canonical law on the product carrier: the same, since the figure equals R-Cs's (AC1) | AC1, AC2 |
| C5 (positive) | SM:122, the area-law lemma as a statement of $I(V;V^c)\le\|\partial V\|\log_2 q$ under its stated hypotheses | SURVIVES under every option (it does not use E3) | Its own proof (range-1 Markov property and chain rule) |
| C7 (open) | The statement "for the selected update of Main §3.2 on $\mathbb Z^d$, some law not supported on periodic configurations satisfies (NR)" | NEEDS-DERIVATION under every option: it does not use E3, is not refuted, and is unsupported (GR:589 and Main:226: "no law that is not supported on periodic configurations is known to satisfy it") | GR:589; Main:226 |
| C6 (mechanical) | The 125 FULL hits | Each receives the label of its byte-identical chapter line | EVIDENCE §3.1 |

A verdict is void if any check or control fails or is vacuous (§A.29; code-review rules on controls). Labels are generated from the per-site records, not drafted in advance.

***

## Stage 2. Classification of consumers under R*

**Inventory.** Every site coded A1, A2, D, T, B, V, M or C in EVIDENCE §3, with their FULL mirrors; the control sites of Stage 1; every F or K site that also carries pattern P05, P06 or P12, re-read to confirm it is outside the question, together with GR:865 (code F), which identifies the remaining Bekenstein-Hawking entropy with the leading term of the island saddle and, through Appendix A, $\ln d_B$ with the black-hole entropy, a dimension reading applied to B; and the five E3-coupled H-BD clauses of the derive record (U1, U3a, U5a, U10a, U12g), whose GAP verdict is conditional on the cardinality reading.

**Items with a specific question.**

- Sub:129 (code T): which step of Theorem 23 Stage 1 uses E3 in deriving C1 and C4, and in which reading. If a step uses R-Cs or R-Cd, that step is classified like an A1 site.
- GR:589: the two finiteness clauses are classified separately: the cone clause ($\mathcal C_{B_n}$ a finite set of sites) and the holographic clause.
- ch18:178–179: the bound and the recurrence illustration are classified separately; the illustration is conditional on a stated magnitude. (If D-REF corrects :178 first, the classification records the corrected text.)
- appendix-c:106: the internal tension between "read as a dimension cutoff" and "not a count of microscopic configurations".
- Sub:268(i): it equates a Hilbert-space dimension cutoff with a bound on $\|\mathcal C_V\times\mathcal C_B\|$; the R-Cs and R-Cd parts are classified separately, with Main:270 as the link.
- Main:226 (code V), unless D-REF has corrected it: the count of positions against the cardinality of the configuration space. Main is upstream of every companion paper; its correction cannot depend on a downstream result (code-review rules).
- Methodology:152 against Main:48: the ground of Lemma 1.
- SM:46 against GR:98 and ch07:61: whether the boundary count is defined (GR) or derived from the holographic bound (SM).
- Structure §7.7.1 (:451–:508, :881, :1030), ch14:144, ch07:61: claims that the framework produces or satisfies the holographic bound, under R*.
- Sub:48, ch02:24, ch03:212: the 10^122 ratio stated as a ratio of storage or capacities, against the visible capacity of EVIDENCE §1.
- Computation:120–:134 and ch14:272: the patch-budget hypothesis is a named hypothesis; the question is only whether its statement relies on E3's reading.
- appendix-a G2: whether the row's name "Bekenstein bound" states a bound under R*.

**Output.** One record per site: claim, reading used, status and support layer, conditions, label, the narrowed statement (NARROWS), the missing step and any supported weaker part (NEEDS-DERIVATION), which of the three distinctions it concerns, and the control results. Independent non-author result review follows before any correction is proposed.

***

## Stage 3. Calibration chain: does the ħ and S_BH calibration need a state count?

**Question, fixed in advance.** The trace runs separately for the two headline relations:

- **ħ:** H-count (GR:58), the rate ratio (GR:70), H-slope and $\hbar=\tau_K/\beta_E$ (GR:74–:86), the status statement (GR:88), $\epsilon^2=A/N_{\rm modes}$ (GR:98), U1 and C1′–C2′ (GR:621, :629–:631), S1–S4 (GR:663–:673), and Theorem 23 Stage 3 (Sub:216);
- **S_BH and its 1/4:** §5 (GR:316–:318), U2 and C3′ (GR:623, :633), :657, and Appendix A, Theorems A.8–A.9 and the evaporation trajectory (GR:827–:861), where $d_B = q^{n_B}$ and $n_B(0) = S_{\rm BH}(0)/\sigma$.

For each displayed equation and named condition the trace records the set counted, the quantity consumed and its source. It does not evaluate whether H-count is true. Each relation is assigned the first of the following outcomes that applies; the full set of uses found is recorded beside it, so the outcomes are disjoint and exhaustive:

| Outcome | Finding | Meaning for that headline relation |
|---|---|---|
| K-CAP | Some step uses an upper bound on a total cardinality ($\|\mathcal C_V\times\mathcal C_B\|$, $\|\mathcal C_H\|$ or $\|S\|$) or a Hilbert-space dimension by $e^{A/4}$ | The relation is narrowed: stated as conditional on that count hypothesis, named; where the selected model violates the hypothesis (control C4), it is stated as not established for that model. The headline sites listed below carry the condition. Withdrawal of any part follows Stage 5. |
| K-VAL | No K-CAP; some step uses the value of a count (for example $\sigma N_{\rm modes} = A/(4l_p^2)$, or $\ln d_B = n_B\ln q$) | The relation depends on that count's object and value (a boundary-layer count, the object of R-B and R-M), not on a bound on the region. It keeps its stated conditions (H-count, U2), and the record names the count it uses; whether E3's reading bears on that count follows from R*'s object map. |
| K-FIN | Neither; some step uses finiteness of the total system (H-count's clause, GR:58, :88) without a bound | The relation keeps its stated finiteness condition; E3 does not establish finiteness of $S$ (Sub:216), so E3's reading does not bear on it. |
| K-LOW | None of the above; some step uses a lower bound on capacity (C3) | An upper-bound reading of E3 does not bear on the relation. |
| K-DER | None of the above; only $\partial_E\ln\Omega_H$ is consumed | The relation does not depend on E3's reading; its stated conditions are unchanged. |
| K-OTHER | None of the above (no count consumed, or a count over another set, or any other use) | The use is recorded; stop and report to the owner before any label is assigned for that relation. |

Independently of the outcome, the volume-versus-area question for H-count's energy-dependent multiplicity in the selected model (a hidden sector whose configuration count scales with volume) is recorded as an assumption-watch marker for #1245 and is not resolved by this plan. Sites that describe $S_{\rm dS}$ as an "information capacity" or "storage capacity" (S1 at GR:665; Sub:48) are classified in Stage 2.

**Headline sites** (carry a condition only under K-CAP, or under K-VAL if R*'s object map makes E3's reading bear on the count used): `papers/GR.md:12`, `:24`, `:28`, `:318`, `:320`, `:627`–`:633`, `:673`; `papers/SM.md:1394`, `:1586`; `papers/Structure.md:180`, `:184`; `papers/Substratum.md:22`, `:375`; `book/ch02-substratum.md:112`, `:190` (FULL:744, :822); `book/ch07-gravity.md:10`, `:12`, `:63`, `:90`, `:94`, `:96`, `:106` (FULL:1877, :1879, :1930, :1957, :1961, :1963, :1973); `book/ch09-universality.md:14`, `:48`, `:61`, `:88`, `:226` (FULL:2431, :2465, :2478, :2505, :2643); `book/appendix-a-prediction-status.md:117` (FULL:5568).

Stage 3 runs after Q-E3 and may run in parallel with Stage 2. Its outcome does not feed back into Q-E3 (Stage 0 rule).

***

## Stage 4. Correction scope (sites only; executed later under separate approval)

The correction is the minimum change that each Stage 2 or Stage 3 label requires (§A.25), mapped site by site to its label before review. It is executed only under a separate owner authorization and an independent non-author review. Candidate sites, conditional on their labels:

- **E3 itself:** `papers/Substratum.md:82`, `:123`, `:216`, `:229`; `book/ch02-substratum.md:56`, `:62`, `:90`, `:120` and FULL:688, :694, :722, :752 (only if the owner's answer changes how E3 is stated).
- **A1 and A2:** `papers/Substratum.md:268` (i); `papers/GR.md:589` (holographic clause); `book/ch18-beyond.md:178`, `:179` and FULL:4913, :4914; `book/appendix-c-objections.md:106` and FULL:6265.
- **E3-coupled H-BD clauses (U*):** `papers/GR.md:116`–`:126` (U1); `papers/GR.md:132`, `:134` with `book/appendix-b-derivations.md:194` and FULL:5875 (U3a); `papers/GR.md:589` (U5a); `papers/Substratum.md:268` (ii) (U10a); `book/ch18-beyond.md:170` and FULL:4905 (U12g).
- **T:** `papers/Substratum.md:129`.
- **B:** `book/ch18-beyond.md:168` and FULL:4903; `book/appendix-c-objections.md:108` and FULL:6267; `book/ch02-substratum.md:24`, `:34` and FULL:656, :666; `book/ch01-observation.md:34` and FULL:367; `book/ch03-structural-realism.md:212` and FULL:1075; `book/ch07-gravity.md:61` and FULL:1928; `book/ch14-quantum-computing.md:144`, `:272` and FULL:3748, :3876; `book/appendix-a-prediction-status.md:106` and FULL:5557; `papers/Main.md:48`, `:714`; `papers/Methodology.md:152`; `papers/SM.md:46`; `papers/Structure.md:451`, `:453`, `:463`, `:497`, `:504`, `:506`, `:508`, `:534`, `:881`, `:1030`; `papers/Computation.md:120`, `:124`, `:134`; `papers/Substratum.md:48`.
- **V:** `papers/Main.md:226` (unless corrected under D-REF).
- **M and C:** only where Stage 2 or Stage 3 assigns a label other than SURVIVES; under K-CAP, the headline sites of Stage 3.
- **H-BD records:** none. Frozen and preserved records are not edited (§A.39, §A.42 item 6, §A.46); the derive record's open item for E3-VOL is answered in a new record.

**Propagation (§A.25).** Main first, since it is upstream; then companion papers, chapters and FULL together (§A.14); re-grep with EVIDENCE §3.1's pattern set plus the distinctive phrases of each changed sentence, with surviving counts stated; counts and tables (appendix-a) re-checked; `.tex` and `.pdf` regenerated with `sh ./build.sh` for each touched paper and with `--book`, with page-count and dropped-glyph checks; the census registry checked if a cited kernel identifier is touched (§A.35). Added lines are scanned for the §A.32 and §A.33 phrase families. No dated notes or self-narration (§A.27, §A.30).

***

## Stage 5. Theorem recovery before any withdrawal or substantive narrowing

For every NEEDS-DERIVATION label, and before a NARROWS that removes an unrefuted part of a mathematical claim is accepted, the writer records a recovery attempt in the paper where the result belongs (code-review rules, "Theorem recovery before concession"):

- the strongest existing result on `main`, its hypotheses and dependencies;
- the proposed derivation or repair, for example an entropy statement for a non-uniform law on $\mathcal C_V\times\mathcal C_B$ fixed by an independent criterion, or a correlation-form statement from SM's area-law lemma, where the claim's role allows it;
- the verification performed and its layer;
- the precise remaining gap.

A refuted claim (for example, one contradicted by control C4) is corrected without waiting for recovery; its weaker valid content is kept. Failure to recover is not disproof: an unrefuted claim whose recovery fails keeps NEEDS-DERIVATION, stated as open or conditional; WITHDRAWN applies only to refuted claims (Stage 1, step 5). A recovery that needs a substantial derivation is scoped as its own unit under its own authorization and review, coordinated with the H-BD programme under #1245.

***

## Stop conditions

- The owner has not answered Q-E3: nothing after Stage 0 starts (D-REF excepted).
- A check or control fails or is vacuous: the stage's verdicts are void; stop and report.
- Outcome O-JV or O-C: the §A.29 route (posit review, or the Layer-0 test for a content change) is reported to the owner; Stages 1–5 proceed only as Stage 0 routes them.
- A stage would need a new physical postulate, a change to E3's content, a change to a posit that fixes the visible count, or a computation beyond hand-checkable arithmetic: stop and return to the owner (§A.29).
- A provenance anomaly (§A.26): sweep, then halt.
- The trace finds a consumer outside the inventory: record it, add it to the inventory under the frozen rule, and continue; if it changes a Stage 3 outcome, stop and report.

## What this plan and its stages do not establish

- Which reading is physically correct. The owner's answer to Q-E3 fixes the reading the corpus uses and records its status and justification; it does not establish the holographic bounds.
- The posits (viii) and (xiii), or a discreteness scale of order $l_p$: they are hypotheses, and a conflict with them is a finding about a conjunction.
- Any result of L10, or any measure-form H-BD.
- Whether H-count is true, or whether the selected model's hidden sector satisfies it.
- Any correctness gain (§A.23): the work is on the consistency axis. A narrowing can hold or lower correctness, never raise it.
- Anything about the patch-budget hypothesis beyond whether its statement relies on E3's reading.
- Any change to frozen or preserved records, or to the H-BD verdicts.

## Sequence and reviews

1. Independent non-author review of this plan and EVIDENCE.md; at acceptance the rule, controls and inventory are frozen (Stage 1).
2. Owner decision on D-REF (separate; may come at any time).
3. Stage 0′ memo under its own authorization, unless the owner waives it on the record; then the owner's answer to Q-E3, with R*'s object map and status.
4. Substitution of R* into the frozen rule; any O-JV or O-C routing.
5. Stages 2 and 3 (paper-only), then Stage 5; independent result review.
6. Owner decision on the correction; Stage 4 under its own authorization, writer and independent review; merge by separate owner decision.
