# EMERGENT-LIN (#1049) and NL-DEPTH (#1010): overlap and gaps

## Where the plans agree
- **R_q's leading-order analysis.** ND Q2a reads EMERGENT-LIN's result (Stage 1 item 3) and runs
  no computation of its own. EL P2 (W-2) decides ND Q2a.
- **2-adic linearity.** Neither plan defines a 2-adic notion of linearity. EL-LO and EL-MEAN are
  undefined on L-dig in both plans.
- **Out of scope for both:** records and retention (#914, #1032), gauge (#1694), hydrodynamics
  (NL-HYD) and hierarchical factors (NL-BELL).

## Inconsistent or duplicated
1. **The boundary is drawn on two different axes.**
   - EL audit §7 says ND owns "digit depth (profinite)" and EL owns "amplitude scale and readouts",
     following A5-FEAS F3.
   - ND includes the archimedean structure L-amp (N2, N3 on L-amp). Sub-resolution digits of an
     amplitude carrier are amplitude scale in F3's sense.
   - So both plans claim mean-linearity under sub-resolution residues: EL Q4 (H-DITHER, R-MEAN, ME)
     and ND Q2b (EL-MEAN).
2. **The same identity and computation appear twice.** Both use Hermite's identity, the one-step
   mean and K-step persistence.
   - EL: P5a/P5b, with computations C2 (one-step, R_q at q = 2⁴, 2⁶) and C3 (persistence, d = 1).
   - ND: C-N3's Q2b portion (R_q at q = 4, K ≤ 4).
   - The tie-break rules do not prevent a double run. EL §11 says "whichever unit reaches it first
     records it". ND §9 says "C-N3 runs only if EMERGENT-LIN's approved plan does not cover the
     same quantity", which is ambiguous on different instances.
3. **Definitions depend on the order of freezing.** ND's D-EL uses A5-FEAS's B-H/B-LW labels
   unless EL freezes first. EL's draft has already replaced them with η and AE/EE.

## Proposed resolution (one line each)
- **EL owns** every question whose target is linearity, mean-linearity under sub-resolution
  structure included. ND Q2b moves to EL Q4, and C-N3 drops its Q2b portion.
- **ND owns** backflow, memory, coherence and protection on L-dig, L-amp and L-prod. Its EL target
  keeps only Q2a (attribution), answered from EL's records.
- ND's D-EL adopts EL §2.5–§2.6 by reference.
- EL §7 restates the boundary as "linearity targets / level-structure targets", not
  "amplitude / digit".

## Gaps neither plan covers (cross-links only; no new work proposed)
- **R_q's pinning region.** EL's stationarity lemma (P3.1) is a native storage mechanism at small
  A/ℓ². It is relevant to ND Q3 (memory) and Q5 (protection: pinned states are insensitive to
  sub-threshold perturbations). ND should cite EL P3.1 when it lands. Neither plan computes it
  twice.
- **Protection notions.** M-INACC-1's PROT-D and QA's Lemma Q(iii) (on `main`) are cited by
  neither plan (ND-REVIEW G3).
- **Block readouts of the modular wave family.** Round H-A has kernel non-closure for these. Only
  EL needs it (EL-REVIEW F6).
- No computation listed in both plans remains after the resolution above.
