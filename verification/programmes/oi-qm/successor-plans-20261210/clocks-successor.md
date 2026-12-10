# #1597 successor paper plan (Revision 1): does a gapped hidden sector change, cancel or unbound the native-clock O(v²) reading?

Draft successor plan. It is not preregistered and authorizes nothing. All SM line numbers are read at `origin/main` `675c55960a62`. The predecessor is read by commit at `23aed33f` (PR #1870, draft, unmerged): `verification/programmes/substratum/native-clock-equivalence-1597-20261210/{PLAN,PLAN-REVIEW,RESULT,RESULT-REVIEW}.md`. This plan uses that record's V2, V4, V11, (K1)–(K3) and its controls C1/C4, so either the record lands on `main` before preregistration, or each use of it is classified as support off `main` under §A.42 item 8. Revision 0 is kept at `an unretained planning file`. The Revision 1 response table is at the end. Physical measurement sourcing remains NOT PASSED.

**Disclosure.** At the planning stage the author made a leading-order hand sketch for member S of the class: `an unretained planning file`. It is not evidence, is not cited by any verdict, and fixes no expected number. Its content is stated in §2. Member T has not been worked out, and neither member's sign or null question is decided. The executor re-derives everything.

## 1. Goal link and accountable Issue

**Accountable Issue.** #1597 (OI-MM), tier Supporting by the owner's ranking (#914 c.7446188258).

**Goal link (§A.47).** This serves #1597's primary question: whether embedded observers can detect uniform motion relative to the update frame. It serves in particular the Issue's supporting questions 3 ("Is the cancellation a consequence of observational incompleteness or does it require additional physical assumptions?") and 4 ("What residual directional effects…?").

The predecessor found that free-block native clocks read the update frame at O(v²), with g₂ = 1 − tan m/m (V4). That coefficient is independent of the spatial kernel (V11). Observational incompleteness enters the observer-level response through memory: SM Lemma 1c's resummed Schur complement and Theorem 1a's memory kernels.

The work decides, for a named class of equivariant memory responses (SM `:226`), three things:
- whether the hidden sector changes the native O(v²) coefficient;
- whether it can cancel that coefficient for a stable member;
- whether its μ-derivative stays bounded on the massless shell, and under exactly which condition.

It does not decide:
- inter-species differential terms on this branch, which enter only through the induced gauge couplings at one loop (SM `:130`; unverified calculation, not used);
- any magnitude or bound confrontation;
- a Michelson–Morley fringe;
- P1, P2 or sourcing.

**Owner reason (§A.47 item 2).** Item B of #914 c.7578003806 records the reason for opening native clocks. Whether it covers this successor is for the owner to say. Execution needs a new owner authorization.

## 2. Question

**Preliminary reduction (Lemma R; restated, not a result).** On the linear real lift, a real-diagonalizable M decouples in its eigenbasis (SM Lemma 6a, `:390`). The component-complete observer σ-algebra is invariant under component rotations (Proposition 4b's setting, `:370–372`). So for any signed-permutation-equivariant memory extension, D_obs = diag(d(ω, **k**; μ_b)) over blocks b, for one scalar function d. The quantity the native readings O2/O3 depend on is therefore δr = r(μ_clock) − r(1) for a single function r(μ), where r(μ) is the block's cone ratio on its shell. This plan studies r for a named class. It is not a statement about interactions.

**Class 𝒞 (SM `:226`, studied as stated models, not adopted).** Each of the six components carries an identical copy of a hidden sector, so the extension is signed-permutation-equivariant and Proposition 4b holds at M = μI. Per component, in a translation-invariant Fourier fibre (Lemma 1c (ii), `:252`), with f(**k**) = (1/3)Σ cos k_j:
- **S (spatial-derivative coupling):** d = cos ω − μ f(**k**) − g² s(**k**) / (cos ω − cos Ω), with s(**k**) = 2(1 − f(**k**)), where g is the coupling and Ω ∈ (0, π) is the hidden gap.
- **T (time-derivative coupling):** d = cos ω − μ f(**k**) − 2g²(1 − cos ω) / (cos ω − cos Ω).
- **Rg (range-two kernel with a frequency-independent symbol):** d = cos ω − μ K̂(**k**), where K̂ is an O_h-invariant range-two symbol with K̂(0) = 1 and second moment a₂ > 0.

Member Rg is covered by V11 at O(k²) and serves as a reduction control. The executor confirms the S and T forms as Schur complements of an explicit two-field linear second-order update (exact algebra), or rejects a member whose form is not so realized. A rejected member is recorded and not replaced.

**Stability set 𝒮.** The parameters (g, Ω, μ) are in 𝒮 iff:
- the massless shell is real with c² > 0;
- the clock shell near ω = m′ (its rest frequency at **k** = 0) is a real simple zero of d, not degenerate with the hidden pole (cos m′ ≠ cos Ω);
- all frequencies are real at **k** = 0 (the reality criterion of SM `:230`, applied to the extended system).

**Q-NC2′.** For S and T, over 𝒮:
- **(i) Coefficient.** Give g₂(μ; g, Ω) = 1 − c²/c_clock² in closed form, and its leading term in 1 − μ.
- **(ii) Null.** Is there a member in 𝒮 with g₂ = 0 at leading order in 1 − μ (the O(v²) native reading removed), or is the leading coefficient sign-definite and nonzero on all of 𝒮?
- **(iii) Bound.** Is ∂_μ r bounded as μ → 1 and (ω, **k**) → (0, 0), and on which subset of the closure of 𝒮 does it diverge?

Because d lives in a translation-invariant fibre, the formula is the same for every periodic representative whose period lattice contains the needed **k**. Uniformity in representative size is therefore a stated lemma (Lemma U, from Lemma 1c (ii)), not an open node.

**Why this is the highest-yield next question.** The predecessor's coefficient tan m/m is fixed by m alone (V11). The free-branch result therefore makes a sharp claim: the frame reading is set by the clock's own mass, whatever the spatial kernel. Observational incompleteness generically adds memory, and SM `:226` names exactly these equivariant memory classes as moving a block's cone. Whether memory can change, cancel or unbound the reading is undecided in the corpus. It can be decided by exact algebra in a 2×2 fibre. Each outcome bears on #1597's supporting question 3: a null shows that a hidden-sector mechanism inside the class removes the frame reading at O(v²); sign-definiteness shows the reading is robust across the class. Candidates set aside in Revision 0 (P1/P2 closure; tree-level bound confrontation, already at SM `:368` and Substratum `:484`; free-block clock classes, closed by V4) stay set aside.

**Sketch content (disclosure, not evidence).** For S, at leading order: the hidden sector changes the O(m²) coefficient, it does not flip the sign for small coupling, and the coefficient diverges as the massless cone closes. T is not computed, and (ii) is undecided for both members.

## 3. Prior results and what is ruled out

| Source (at `675c55960a62` unless stated) | Establishes | Bearing |
|---|---|---|
| Predecessor V2, V4, V11, (K1)–(K3) (`23aed33f`) | O3 reads the clock/signal cone ratio; g₂ = 1 − tan m/m; kernel independence for frequency-independent kernels | Inputs; Rg reduction control; §A.42 item 8 |
| SM Lemma 6a `:390`; Prop. 4b `:370–372` | Eigenbasis decoupling; scalarity at M = μI | Lemma R |
| SM Lemma 1c `:252`, Thm 1a `:242` | Resummed Schur complement, fibre-wise rational; equivariant memory kernels | Form of d; Lemma U |
| SM `:226` | Range-two kernels keep the cone; a gapped hidden sector with derivative coupling lowers it by g²/gap; no cone moves relative to another without breaking signed permutations | Class 𝒞, stated as possibilities, not adopted |
| SM `:130`, `:374` | Inter-species differential terms need inter-component interactions, induced at one loop (unverified) | **Ruled out:** this plan does not address them |
| SM `:368`; Substratum `:484` | Tree-level and signal-anisotropy bound confrontations | **Ruled out:** repetition |
| #1782 and structures RESULTs (on `main`) | Substratum moving structures blocked | **Ruled out:** preparation work |

**Duplication search** (repeat under §A.19): "hidden sector", "memory kernel", "gapped", "derivative coupling", "cone", over `papers`, `book`, `verification`. SM `:226` is the only statement found. It gives the massless-cone shift qualitatively and nothing about massive-block cones or native readings.

## 4. Inputs and premises (no new premise adopted)

| ID | Content | Status | Scope |
|---|---|---|---|
| P1 | Factorized normalized branch | conditional; closure from φ open | SM `:354–368` |
| P2 | CI kernel f | conditional; not load-bearing at O(k²) for frequency-independent kernels (V11) | SM `:270–278` |
| L-lift | The observer-level linear real lift exists, and the response is the fibre Schur complement of an explicit linear update | conditional: the map φ → L_obs is not proved (SM `:232`) | **Differentiability in μ, ω, **k** is used only here: d is rational in cos ω, μ, f, g², cos Ω on the lift, so derivatives are exact. Nothing is claimed for the finite-alphabet Koopman operator, where M changes discretely (SM `:252`).** |
| PB | Proposition 4b's hypotheses (identical components, signed-permutation-invariant measure, component-complete observer); H-blind for the equivariant extension 𝒞 | theorem hypotheses; H-blind is a hypothesis of the extension, not adopted | SM `:370` |
| H-𝒞 | Members S, T, Rg as models of the observer-level memory response | studied comparators, not adopted; SM `:226` states them as possibilities | §2 |
| H-PK′ | A packet on a real simple shell of d carries its carrier phase at R = ω − **k**·∇ω | derivation hypothesis carried on every verdict; reduces to the predecessor's proved H-PK at g = 0 | outside 𝒮: UNDECIDED |
| H-SIG, H-TURN, H-READ | As in the predecessor | supplied idealizations | predecessor PLAN §4 |

Not used: the unverified one-loop law and its constants, any M_X, Main §3.5's horizon hypothesis, Barandes, P-indivisibility, readback and Wolpert-type results (the observables are classical counts on a linear response).

## 5. Method (exact algebra; depth-first nodes, each closed with a verdict)

1. **Definitions and C-pre, fixed before step 2.** Write out 𝒮, r(μ), g₂ and "leading order in 1 − μ". Write the C-pre table (§7) with its digest.
2. **N0: realization.** For S and T, exhibit the two-field linear second-order update and its fibre Schur complement; check signed-permutation equivariance and reversibility. A member that cannot be realized is dropped and recorded.
3. **Lemma R and Lemma U.** State both with sources. Each is a short paragraph.
4. **N1: massless cone and 𝒮.** Give c²(g, Ω) for S and T in closed form, and 𝒮 as explicit inequalities.
5. **N2: coefficient (Q-NC2′ (i)).** For S and then T: find the rest frequency m′(μ, g, Ω), the clock shell to O(k²), c_clock², and g₂ in closed form; then its leading term in 1 − μ. The g → 0 limit must reproduce 1 − tan m/m (K2), and Rg must reproduce V11 (K3′).
6. **N3: null (Q-NC2′ (ii)).** Decide by exact algebra whether the leading coefficient vanishes anywhere on 𝒮. POS-null: exhibit the member and check that it lies in 𝒮. NEG-null: prove a definite sign on 𝒮, by an inequality with every step shown.
7. **N4: bound (Q-NC2′ (iii)).** Give ∂_μ r as a closed form. Identify the boundary set of 𝒮 on which it diverges: hidden pole meeting the clock shell, cos m′ → cos Ω; massless cone closing, c² → 0; or neither. State its power.
8. **Skepticism pass (§A.31).** Any favourable result (a null, which would mean memory hides the frame, or a uniform bound) is re-derived through a second route: for N3, a direct expansion of the zero of d in v; for N4, the explicit derivative. Also check that the null member is not a measure-zero point outside 𝒮.
9. **Record.** Verdicts, classifications (NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE) and the productivity outcome.

## 6. Preregistered decision rule

Every verdict line begins "On the conditional branch of SM Theorem 4 (P1, P2), on the linear real lift (L-lift), under PB, H-PK′, H-SIG, H-TURN, H-READ, for member X ∈ {S, T} of class 𝒞 (not adopted): …" and ends "P1 and P2 remain open."

- **(i)** DECIDED when a closed form for g₂ is given and both K2 and K3′ pass. Otherwise UNDECIDED.
- **(ii)** NULL-EXISTS (with an exhibited member in 𝒮), or SIGN-DEFINITE (with a proof over 𝒮), or UNDECIDED if neither is shown within budget.
- **(iii)** BOUNDED-ON-𝒮 with the divergence set on ∂𝒮 identified, or UNBOUNDED-IN-𝒮 (a divergence at an interior point), or UNDECIDED.
- **Productivity test (fixed now; reachable by any decided outcome).** A gem exists iff at least one of the following is decided for S or T:
  - (a) the O(m²) coefficient of g₂ depends on (g, Ω), so that V11's mass-only law fails for frequency-dependent memory, or is proved independent of them, so that V11 extends to this class;
  - (b) NULL-EXISTS or SIGN-DEFINITE;
  - (c) BOUNDED-ON-𝒮 together with its divergence set, or UNBOUNDED-IN-𝒮.

  Each of these is stronger than "Proposition 4b restated", which says only δr = 0 at μ = 1. Each also constrains the native reading or exposes the assumption (mass-only coefficient) on which V11 rests. A run in which every node is UNDECIDED, or only N0–N1 are closed, is a non-gem, recorded as such.

Verdict text is generated from the derived closed forms.

## 7. Controls

**C-pre (written before step 2, with digest):**

| Control | Model | Expected (from the predecessor or by construction) |
|---|---|---|
| K1 exactness | μ = 1 (all blocks massless), any member | δr ≡ 0 (Lemma R and Prop. 4b) |
| K2 tree limit | g = 0 in S and T | g₂ = 1 − tan m/m exactly (V4) |
| K3′ reduction | Rg | g₂ = 1 − tan m/m at O(k²), independent of K̂ (V11) |
| K3 symmetry countercontrol | block-dependent couplings g_a ≠ g_b, or a hidden copy on one component only (outside PB) | δr ≠ 0 at μ_a = μ_b = 1: the massless cones split, so the method detects explicit breaking |
| K4 additive comparator | cos ω = cos m − (1 − f) (predecessor C4) | g₂ = 1 − sin m/m: opposite sign to K2, so the sign test of N3 is not fixed by the method |
| K5 in-class divergence countercontrol | member S with Ω chosen so that cos Ω → cos m′ as μ → 1 (hidden gap tied to the clock frequency, leaving 𝒮 at the boundary), and member S at c² → 0 | ∂_μ r must diverge in N4's closed form on approach to each; a method that returns a bound there fails the control |
| K6 universal-shift invariance | a common rescaling of every block's spatial coefficient | O1–O3 unchanged (predecessor (K1)–(K3)) |

**Invariant → checkpoint (§A.41):**

| Invariant | Checkpoint |
|---|---|
| Definitions, 𝒮 and decision rule fixed before computation | §5 step 1 and C-pre digest precede step 2 |
| Sketch not used as evidence | RESULT cites no sketch file; N2 for S is re-derived in full |
| No new premise | premise list equals §4; a hypothesis added later makes its line UNDECIDED |
| Differentiability used only on the lift | every derivative is of the explicit rational d; audit line in RESULT |
| Exact, not floating-point | closed forms and inequalities only; no numerical sign certification |
| K2, K3′ green before N3 | control table ordering |
| K5 green before any BOUNDED verdict | control table ordering |
| Members realized before use | N0 verdict for each member precedes N1 |
| Conditional status carried | verdict prefix and suffix |
| Off-`main` references traced | §A.42 item 8 table |

## 8. Scope and stops

**The plan would establish:** for the realized members of 𝒞 on the linear lift and the conditional branch, the closed-form native O(v²) coefficient; whether a stable member nulls it; and where its μ-derivative diverges.

**It would not establish:**
- anything for the finite-alphabet dynamics, or for φ itself;
- inter-species or emergent-sector differential terms;
- radiative stability;
- that nature contains such a hidden sector (the class is a comparator, not adopted);
- a bound confrontation;
- an MM fringe;
- P1, P2 or sourcing.

A null member would show only that the class *admits* a member without the O(v²) reading, at a parameter relation that is reported and not selected. A sign-definite result holds only for the members realized (Bridge and no-go scope).

**Stops:**
- K1, K2, K3′ or K5 fails;
- neither S nor T can be realized by N0;
- a shell inside 𝒮 is complex (H-PK′ fails);
- a step needs a lattice velocity in a native reading;
- the time cap is reached (record the earliest unsupported step).

## 9. Budget

- Executor: 90 min of paper work. N0 ≤ 15 min, Lemmas R and U ≤ 5, N1 ≤ 10, N2 ≤ 30, N3 ≤ 15, N4 ≤ 10, skepticism pass ≤ 5.
- Compute: none. An exact symbolic check of N2–N4 would need separate owner authorization and is not part of this plan.
- Review: one independent non-author plan review, and one independent result review that re-derives N2 and N3 for both members.
- Resources within §A.40; no CI dispatch.

## 10. Deliverables

`verification/programmes/substratum/native-clock-memory-1597-<date>/` (§A.36, beside the predecessor): `PLAN.md`, `PLAN-REVIEW.md`, `RESULT.md` (verdicts, C-pre digest, controls, invariant audit, §A.42 item 8 table, scope), `RESULT-REVIEW.md`. No manuscript change is proposed. A decided (a) or (b) that bears on SM `:226`'s cone statement or on the predecessor's V11 scope would be propagated only by a separate, owner-authorized correction unit (§A.25).

## Revision 1 response

| Review item | Change |
|---|---|
| B1, R1, R3 | "Interacting", "all orders" and M_X removed. Lemma R states the block-diagonal reduction (Lemma 6a, Prop. 4b) as a preliminary, not a result. §1 and §8 state that inter-species terms enter only through induced couplings (SM `:130`) and are not decided here |
| B2, R4 | L-lift listed in §4, with differentiability confined to the explicit rational d on the linear real lift; no claim for the finite-alphabet Koopman operator |
| B3, R2 | N2/N3 replaced by exact-algebra nodes for the named class 𝒞 from SM `:226` (S, T; Rg as reduction control). Uniformity in size becomes Lemma U (fibre algebra). The productivity test is reachable by any decided outcome of (i)–(iii) |
| B4, R5 | Literature K5 replaced by an in-class divergence countercontrol (hidden pole meeting the clock shell; massless cone closing). K3 kept as the symmetry countercontrol |
| R6 | §A.42 item 8 precondition kept (PR #1870 draft, head `23aed33f`) |
| Non-blocking N2 | All SM lines read at `675c55960a62` |
| Non-blocking N4 | H-PK′ carried on every verdict line, with an UNDECIDED trigger outside 𝒮 |
