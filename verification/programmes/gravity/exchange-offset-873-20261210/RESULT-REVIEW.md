# Independent result review: uniform native offsets and the readable characteristic exchange (#873)

Reviewer: independent, non-author. Read-only. Reviewed `RESULT.md` (SHA-256
`b17e50e09a75314cb8861b10d4b507249846cb683d868d8566edb7575d969282`) against the preregistered `PLAN.md`
(SHA-256 `b8a14b4636d11d52fea611aae951090fe3b901a80e15a322b183e82060a8ef21`) and `PLAN-REVIEW.md`
(SHA-256 `8ff5b2a2be8303f06cdbd1d7c3e8730e12d1f6189db86791a0d64e6aff656768`). The copies in this directory are
byte-identical to the blobs at `6405457a9ce75d44b21788a0a618980dbde93675` (PR #1868).

Sources checked: `main` at `675c55960a62faae5a77c9ee93c9d7aefb35dc0b`, which contains the #1859 merge
`9f444d91`; `COMMON-F3-INTERFACE-NEXT-RESULT.md` and `GRAVITY-EXCHANGE-NEXT-RESULT.md` in
`verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/` (the latter byte-identical to its
version at `5cbbb949`); `energy-inv-873-20261130/VERDICT-S5.md`; `g3-abc-873-20261205/{CRITERIA-REV1,STAGE0,PLAN,A2-ii-iii-RESULT}.md`;
`a5-linear-affine-20261104/A5-LINEAR-AFFINE.md` §3.3.1 and §6; `papers/GR.md` (:342, :356, :582 hold);
`papers/Main.md` posit ledger and the A5 statement (§3.3); #914 comment 7578003806.

## Verdict: ACCEPT WITH CHANGES

The label R-BLIND-READABLE follows from the preregistered rule, first match, over green controls. Every
decisive linear-algebra fact was reproduced by exact computation (below), and the label is robust to each of
the executor's interpretive choices. The changes required are an authorization quotation (§A.42 item 7), one
disclosure in the headline, one novelty classification and one scope phrase. None changes a label.

## What the reviewer reproduced

An unretained reviewer script simulated the 32-site 𝔽₃ ring exactly, built the fluxes from the plan's §2
anchor convention, and did the real linear algebra with exact rational arithmetic. It is review evidence only.
It is not C9 and does not change the result's support layer, which stays paper derivation.

- **S1–S2.** Translation laws on random states; rank of (p,c) ↦ (r,ℓ) is 62; the four window coordinates
  (r_{k−1}, r_k, ℓ_{k+1}, ℓ_{k+2}) at a cut have rank 4 (so the per-mover reduction of blindness is valid);
  superposition for all 15 union and 27 sum offsets.
- **S3.** Over ℝ, the O-U-blind functions on 𝔽₃² have dimension 3 (constants and the two δ_Δ functions), on 𝔽₃
  dimension 1 (constants); the only blind coboundaries come from constant h. So dim 𝒲 = 4. P3 returns coupled.
- **S5.** The four-row Φ table at K matches the result entry by entry, is independent of B for every union and
  sum offset, and gives Sil = {0}. C7: the reflected donor's fluxes at K equal row 2's.
- **S6.** Every entry of the S6 table matches, for all eight (a,b) and both preparations. Vnull = {0} for V₁
  alone, for V₂ alone and for both. V₂ changes no flux at K; V₁ changes only −7|−6.
- **S7, item 1 of the brief.** Over the full support (d ∈ {0,1}⁸, k_± ∈ 𝔽₃) times the offsets, under both the
  union (34 560 states) and the sum (62 208 states) readings, the declared record alone determines B.
  The executor's slot formulas for uniform and staggered offsets at −5 were also checked by hand from the
  orbits (a,b) → (b,2b−a) → (2b−a,a) and the period-2 staggered orbit.
- **S7 collision table, item 2.** For all 64 subsets A of {−8, …, −3}: with A = ∅, joint Dec = {0}; per cut,
  Dec is {0} at −7|−6, two-dimensional at −6|−5 (the span of (1,0,−1,−1) and (0,1,0,1), as stated) and
  span{L1} at −5|−4. Dec = 𝒲 exactly for the sets that contain −8 and one of −6, −4; the minimal ones are
  {−8,−6} and {−8,−4}. A = {−6} or {−4} gives span{L1, L2}. Identical under both offset readings.
- **S7(b).** Φ^H_{−6} is a function of record plus A exactly when A meets {−6, −4}; minimal A = {−6} or {−4};
  A = ∅ collides. The 𝒜_C collision ((0,0) against (0,1), d_{−6} = 1) is valid: 𝒜_C's diagonal readouts are
  invariant under independent constants on each slice (A5-LINEAR-AFFINE §3.3.1), and a uniform offset adds a
  constant to each slice at every cut.

Not independently reproduced: the identification of H with ENERGY-INV's d = 1 class (α = 1, q = 3) and the
mover map stated in S4, which carry only the inherited T4b record; and the real comparator S8, checked by hand
only at the level of the displayed formulas.

## Findings

**F1 (required). §A.42 item 7: the execution authorization is not quoted.** The header says "under the
owner's execution decision approving the plan", and the reference trace lists "the owner's execution decision
for this plan" without a record. Required: replace the header sentence and the trace row with the quotation.
Wording:

> Executed under the owner's execution decision: `amaybaum`, 2026-12-10, replied "Approved" adopting decision
> item A, recorded at #914 comment 7578003806: "Approve execution of all nine independently accepted plans
> within their exact reviewed digests, hypotheses, resource limits and acceptance criteria … Start the following
> seven investigations immediately and concurrently: … Gravity. … Require one independent result review per
> investigation."

The trace row should read: `#914 c.7578003806 (decision item A)` | Authorization | Provenance. The comment
names no C9 run, so "C9 NOT-RUN" is consistent with it.

**F2 (required). The stated A depends on decoding the three cuts jointly; the headline must say so.** The
plan's S7(a) fixes no cut set. The executor decodes the triple (Φ_{−7}, Φ_{−6}, Φ_{−5}) and records the reading
in S7, with per-cut values. Under a per-cut reading the record alone (A = ∅) decodes a two-dimensional subspace
at −6|−5, which is not in Sil ∪ Vnull = {0}, so rule 6 would issue the same label with A = ∅ at that cut. The
label is therefore robust; its A is not. Required: in the label line, after "A = {−8, −6} (equivalently
{−8, −4})", add "for the relative flux decoded jointly at the three cuts of K; at −6|−5 alone, the declared
record decodes a two-dimensional subspace of 𝒲 with no added pair". Also note there that the span{L1} result at
−5|−4 is decodability of an identically zero flux, as S7 already says.

**F3 (required). AW-OFF-1 is classified NEW; it is ELABORATING.** That under 𝒜_abs the record can see the
uniform background, and that the "record cannot determine u" reading belongs to 𝒜_C, was stated before
execution: PLAN-REVIEW B3(c) and PLAN §6's readout statement, which the plan adopted. What execution adds is the
specific fact that the declared record alone fixes B on this support, and that H is subtractable with one
pair. That is a sharpening of a preregistered expectation, not a structural blind spot, and the result names no
corpus statement that relied on the unconditional reading. Required: reclassify AW-OFF-1 as ELABORATING (it may
stay an assumption-watch marker), or cite the corpus statement that made the unconditional claim. The
productivity test stays met either way: Sil = {0}, Vnull = {0} and the Dec(A) lattice constrain 𝒲 and are not
derivable from A3-T, C3 or A5-LINEAR-AFFINE §3.3.1.

**F4 (required). Scope of pressure test 4.** "So offset blindness gives no readability advantage under the
formal baseline interface" is stated without its scope. Required: "on this ring, this support and this
declared record, offset blindness gives no readability advantage under 𝒜_abs".

**F5 (non-blocking).**
- (a) q_{±5} is used in C7 before it is defined (S7). Define it in §2 with the predecessor's notation
  q_j = d_{j−1} + d_{j+1} and s(j), noting it is COMMON-F3-INTERFACE's r_j renamed to avoid the mover symbol.
- (b) S4 "the O-U-blind classes are exactly the four of 𝒲" reads as four classes; "span the four-dimensional
  space 𝒲" is meant.
- (c) The plan's invariant table asks for the replay and open-content times; the header gives bounds. State the
  times, or state that they were not recorded.
- (d) "Every nonzero element of 𝒲 registers the prepared exchange" is meant in the plan's Sil sense (Φ not equal
  across R4 at some cut of K). The headline could say "registers the prepared rows at the frozen cuts", as S5
  does.

## Brief items without a finding

- **Vnull (item 3).** V₁: f_r = f_ℓ from the blank edges, then a = 1 and a = 2 at −8|−7 on the stock row give
  α₂ = −α₁ and α₁ − α₂ = −α₁, so 3α₁ = 0. V₂: at −9|−8, α₂ − α₁ = −α₂ and α₁ = −α₂, so 3α₂ = 0. Both derivations
  are correct and match the computation; "each block alone" is stronger than the plan's "both blocks" and holds.
- **Interpretive choices (item 4).** Union against sum offsets: disclosed, and every S5–S7 conclusion is
  identical under both (reproduced). Non-unique minimal A: disclosed; Dec = 𝒲 at both minimal sets, so the
  label is unaffected. Rule 7 cannot fire because rule 6 matches first; correct first-match application. T4d
  NOT-EVALUATED at q = 3: the plan's S4 allows it explicitly. Joint against per-cut decoding: F2.
- **Decision rule and controls (item 5).** Rule 1 (no red or vacuous control), rule 2 (𝒲 ≠ {0}), rule 3 (S5,
  S6 and S7 completed), rule 4 (𝒲 ≠ Sil), rule 5 (𝒲 ⊄ {0}), rule 6 (Dec = 𝒲 ⊄ {0}) are walked correctly. The
  separate H items are taken from S4 and S7(b) as the plan requires. C9 is conditional on the execution decision
  naming it; it did not, and no printed verdict needs it. Verdict text follows the derivations.
- **Claim/evidence boundary (item 6).** Every conclusion is scoped to this ring, mover width ≤ 2, the frozen
  read points and the supplied support, and conditional on linearity, which is used only as the named
  conditional assumption (Main §3.3; g3-abc `PLAN.md` §2). The 𝒜_C statements are labelled conditional
  (#1049 c.6624263637). No premise is adopted; blindness is not used to discharge SEL; G3-B open, G3-C gated,
  SEL open; "Physical measurement sourcing remains NOT PASSED" appears in the headline and the scope section.
  The minimal-A decoders' dependence on binary donors and the blank lag is stated (pressure test 6).
- **Reference trace (§A.42 item 8).** Every support reference is on `main`; the GitHub owner-decision comments
  classed as support are quoted in records on `main`. Only F1's row is missing.
- **Hygiene (item 8).** No local paths, model identifiers, invisible characters or carriage returns. The record
  is a verification record, not paper prose; its register is technical, and status words are the plan's labels.

## Required changes (summary)

1. F1: quote the owner's execution authorization in the header and the reference trace, in the wording above.
2. F2: state in the label line that A is for joint decoding at K, and that the record alone decodes a
   two-dimensional subspace at −6|−5.
3. F3: reclassify AW-OFF-1 as ELABORATING, or cite the corpus statement it corrects.
4. F4: scope pressure test 4 to this ring, support and record.

F5 is recommended. No label, control status or scope statement needs to change.
