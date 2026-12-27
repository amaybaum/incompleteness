# SUBSTATE-1 (#1014): result record

## 0. Standing

- **Unit.** SUBSTATE-1 under #1014. Plan frozen at `3c1cc1befb1e8845b88e48a8a787251f646724c5` (PR #1684).
- **Checkpoints.**
  - CK-1 `f293f325`; CK-2 `3c31f9a0`; amendment A1 `78f5a5f7`; CK-3 `c48071e0`; CK-4 in this commit.
- **Authorizations.**
  - Planning: `amaybaum`, #1014 c.7285203480.
  - Execution: #914 c.7286622061 (2026-11-30T17:38:24Z).
  - Corrections: #1014 c.7286914189 (2026-11-30T17:50:02Z).
  - GRAV-PHYS reconciliation by a later addendum: #873 c.7287260174 (2026-11-30T18:03:09Z).
- **Evidence level.**
  - Model-written.
  - Paper proofs (NG-R, Lemma AV, COR-132).
  - Exact computation with the standard library (`ck2_probe.py`, `ck3_probe.py`; the replays of the
    `continuous-substates/` probes on `main`), reproduced by the coordinator.
  - No Lean.
  - Independent result review: ACCEPT-WITH-NITS at `074cb7db`. Nothing here is established on `main` in the sense
    of §A.46 item 1 until a separate landing decision.
- **Premises.** None adopted. A1 is not restored, and E3 and E3-ADM stay closed under decision N.
- **Result review.** The independent result review of `074cb7db` returned ACCEPT-WITH-NITS. Only its wording
  nits were applied here; no label, score or verdict changed.

## 1. Headline (labels from CK-4 §5)

- H-DEC: PARTIAL, through an upward item whose proof uses only (D5)'s normalized product prior, neither H-DEC's
  product dynamics nor invariance. No result of this unit needs H-DEC, and nothing is put forward for adoption
  (§A.29).
- H-HAAR-SHELL: REJECTED.
- H-ACC: REJECTED (criterion near-automatic for all-time consumers).
- H-DEC + H-HAAR-SHELL: REJECTED.
- COEXIST: unreachable within the bounded plan.

## 2. Results, with scope

- **NG-R (theorem, every L ≥ 3).** On the R/Z continuum lift of the wave map, with a two-cell readout of an integer
  form:
  - every F-invariant energy e = e_V∘π_V + E_B with E_B continuous on the B coordinates has constant e_V;
  - the only exception is when the visible cell evolves deterministically, with no hidden influence.

  For the readouts computed it holds also for square-integrable (or integrable) E_B; the L¹ case follows by
  Riemann–Lebesgue. The statement does not depend on the reference measure.
- **NG-p (exact computation with Lemma AV).** The same conclusion on Z_p, for p = 2, L = 3, 4, 5, and the listed
  readouts and V/B splits, at every quotient depth. The u0 + u0prev case is established with Θ-invariance required.
- **Q-HC (decoupled branch, Σ-C): no with countermodel**, within 𝓔. The coupled branch (X-71 / C1) was not
  attempted.
- **COR-132.** GR:132's statements that do not use H-BD hold for continuum per-site carriers, with:
  - a measurable finite readout of positive cell masses in place of (D4);
  - any fixed normalized product prior in place of (D5).

  Its proof uses only (D5)'s normalized product prior; it uses neither H-DEC's product dynamics nor invariance.
- **HS-1 to HS-4.**
  - HS-1: motivated (Haar measure equals Liouville measure for the symplectic torus map).
  - HS-2 (0): no.
  - HS-2 (d): there is no member with a visible gap.
  - HS-3: none.
  - HS-4: W1 with a product reference measure.
- **K3.** I(X_V; X_{V^c}) = 0 for the members of 𝓔 that exist. This is trivial and is not an area law.
- **Leakage.** Under Haar measure, the entropy of a k-bit readout of a continuum mode is k bits, unbounded in k. No
  candidate excludes this. H-ACC excludes cumulative leakage at each fixed horizon only.

## 3. Boundary capacity (SUB-CAP), for the GRAV-PHYS addendum

The three quantities are kept distinct (#1014 c.7285847546):
- **Microscopic cardinality (M).** Uncountable in every model. No result bounds it. A finite boundary capacity was
  not obtained by bounding M.
- **Observational capacity (O).** Finite per observer by ledger (xv) (two cells in the models). This is
  consistency only; nothing derives it.
- **Boundary entropy (B).**
  - For a continuum boundary mode, the Shannon entropy of its accessible readout is finite only at finite readout
    resolution: k bits at k-bit resolution, unbounded in k.
  - Finite boundary entropy therefore needs an extra condition: the accessible boundary degrees of freedom are read
    through finite partitions. No candidate supplies it.
  - As relative entropy of the shell law against Haar measure (B): on W-p, D(λ_E‖μ) = −ln μ(shell) is finite; on
    W-R, level sets have Haar measure zero, so D(λ_E‖μ) = ∞.
- **The slope route.** The decoupled boundary-count/shell-counting step behind GR:58's counting derivative (P7B
  items 1–2):
  - cannot be transferred, in this scope: the free linear wave map; the class 𝓔 (e_V constant on cells, E_B
    continuous or square-integrable and additive); two-cell readouts (NG-R covers any two-cell interval partition);
    NG-p only within its listed scope. There, no conserved additive energy with a visible gap coexists with hidden
    influence;
  - remains available only on finite alphabets, and there only conditionally on posited H2 and H4 (P7B, on
    `main`).
  - An energy class with sub-cell-resolved visible energy is untested (open).
- **For G-BD.** SUBSTATE-1 supplies no unconditional boundary-capacity result. Any G-BD use of a finite boundary
  capacity remains conditional on:
  - (a) finite per-site alphabets with posited H2 and H4; or
  - (b) a finite-partition readout condition for boundary modes, together with an energy class outside 𝓔, which is
    open.

  The H-BD-free deep-sector gauge statements (COR-132) do extend to continuum carriers. No E3 reading is used or
  implied.

## 4. Verification status and remediation (§A.46 item 4)

| Claim | Evidence level | Missing verification | Accountable Issue | What resolves it |
|---|---|---|---|---|
| NG-R | paper proof, with exact checks of its premises for L = 3–8 | independent mathematical review | #1014 | review acceptance |
| NG-p, Lemma AV | exact elimination at J = 1, confirmed at J = 2 for L = 3; paper lemma | independent review; other p and L | #1014 | review; further exact runs if authorized |
| COR-132 | paper proof | independent review | #1014 | review acceptance |
| HS-1 "motivated" | symmetry argument | first-hand observational source | #1014 | a cited source, or stays "motivated" |
| Sub-cell-resolved energies, partitions with more than two cells, interacting maps, the coupled branch | open | not attempted | #1014 | a separately authorized unit |

## 5. §A.42 item 8

- **References on `main` at `dac20314`.** P7B; `continuous-substates/` (its paper proofs are bearing only); the
  kernel modules; GR, SM, Main and Sub lines as cited in CK-1. These support the record from `main`.
- **References off `main`.** This unit's checkpoints are on `research/substate1-1014-20261130`, and land with PR
  #1684 if a landing is approved. The owner records cited by comment id are provenance and authorization.
- No claim rests on content that is not on `main` or in this record's own directory.

## 6. Owner and coordination notes

- **AW-E.** Whether the marker also holds for the exact mod-q rule bears on ENERGY-INV. It is recorded only.
- **Owner question.** H-ACC's criterion was near-automatic. Should any future accessibility unit preregister a
  criterion that does not fire by construction on all-time consumers?
- **Next step.** The limited GRAV-PHYS addendum after acceptance (#873 c.7287260174).
