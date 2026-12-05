# #873 research plan: the lensing–dynamics map and the Mannheim comparison ledger

**Standing.** This is a planning record for #873, written under the owner authorization of
2026-12-05 (#914 c.7438942660, `amaybaum`, 2026-12-05T13:41:00Z): "Independent paper-only research
plans for #873 and #1634, beginning with duplicate-scope checks", together with "No new physical
premises, computational experiments or manuscript changes are authorized" and "Item 4's plans are
planning records. Any execution they propose comes back to the owner." The plan starts nothing. It
was written by a model and has not been reviewed. All `main` citations are at
`47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (written `@M`).

***

## 1. Duplicate-scope check

### 1.1 Sources read

The #873 body and its 37 comments to c.7289372272. The original plan,
`verification/programmes/physical-realization/research-planning/mannheim-gravity-comparison.md@10c34d98d82f753a9c0612829c9e362c9e601e63`
(PR #847, closed, not on `main`). `papers/GR.md@M` §§6.2, 7.1–7.4, 8.7. `papers/SM.md@M:160`.
`book/ch09-universality.md@M:248–258` (§9.6c, conformal gravity) and `book/ch19-open-problems.md@M:46`.
The gravity records under `verification/programmes/gravity/@M`. Open and closed Issues and PRs found by
REST search on G3, Mannheim, conformal, GRAV-PHYS, G4-SOURCE, H-BD, E3, lensing, BTFR, field
equations and matter coupling.

### 1.2 Threads that already own parts of #873's scope

| Thread | Scope | State | Headline (layer) |
|---|---|---|---|
| G3 units 1, 2(a), 2(b) (#1275; preservation #1761 at `7205966100a84bd52a28df29c1c02b2e4b33b321`) | Whether a uniform offset of the emergent Hamiltonian changes the gravitational source | Reviewed; not on `main` until #1761 lands; QB5(a) preregistration frozen at `8dd0de905c9a381b9095dd05c01eb00ffdaa0ccf`, execution not authorized (#873 c.6872998421) | Source maps: counterexample; physical coupling conditional on (ii-L); G3 (C) (paper, non-author review) |
| G3 feasibility (#1379) | A conserved relative stress on one metric | On `main`, `verification/programmes/gravity/drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md@M:3` | A common offset cancels between supplied conserved tensors; native stress map, reference and vacuum response open (paper) |
| G3-HOM (#1430), G3-OFFDS (#1545, in #1761) | Homogeneous source; off-de-Sitter functional, temperature, exchange law | G3-HOM on `main`; G3-OFFDS reviewed, not on `main` | Scoped obstruction; selection only conditional on the imported Kodama–Hayward completion (paper) |
| G3-W1 (#1452), ENERGY-INV (#1688), Q-P3 | Conserved additive energy of the d = 3 rule | G3-W1 and ENERGY-INV on `main` (`energy-inv-873-20261130/VERDICT-S5.md@M:74`, MOD-Q-ONLY); Q-P3 authorized for planning only (#873 c.7123396974) | Class-specific non-existence (exact computation); rounded rule open |
| G3-SCOPE (#1663, head `81f161141251b728bb8371dc74e6390dc796a976`) | Every listed route from native objects to a curvature response and Λ | Accepted (#873 c.7282169876); not on `main` | NOT-FORMULABLE-WITHOUT-IMPORT for routes R-A to R-F; not an impossibility result (paper) |
| GRAV-PHYS (#1685), LAT-EXP (#1687) | Energy-reference selection; lattice–expansion relation | On `main` (`grav-phys-873-20261130/VERDICT-S5.md@M:43`, `lat-exp-873-20261130/VERDICT-S5.md@M:59–61`) | G-REF OPEN-STEP; LAT-EXP UNDECIDED (paper) |
| BTFR-z (#1429) | a₀(z) = cH(z)/6 against z ≈ 0.9–2.3 BTFR data | On `main` (`btfr-z-20261119/RESULT.md@M:79–80`) | T2 statistic excludes both OI forms (4.25σ, 3.29σ), conditional on inferred gas masses and one sample (computation over green controls) |
| H-BD (#1245), E3-VOL (#1661) | Deep-to-boundary bound; E3 | #1661 open; the #1245 assessment is preserved after #1661 lands (#914 c.7438942660) | Not a coupling question |
| #1602 OI-UNIFY-1 | GR–QM architecture | Deferred (#914 c.7438942660) | — |

G4-SOURCE (#1052) concerns the phase-locking lemma's triangle-genericity condition (G4), not the
gravity ladder; no overlap.

The general restriction "No new gravitational-mechanism unit is authorized" (#1169 c.7044998279,
`amaybaum`, 2026-11-20T16:37:21Z) remains in force; GRAV-PHYS and G3-SCOPE each ran under a
scoped lift (#873 c.7285834372, c.7280724333).

### 1.3 What is established, and at what layer

- Common-shift invariance of transition probabilities: kernel-checked, `OIBridge/BohrFrequency.lean`
  `shift_modsq`; not a source theorem (`papers/GR.md@M:581`).
- Newtonian limit: `a = GM/r²` and the Poisson equation at the framework's G, carried by g₀₀ alone,
  on an assumed energy shell; consistency only (`papers/GR.md@M:699–701`, paper).
- Einstein–Hilbert dynamics given the single-cone condition, by external closure and uniqueness
  theorems with G and Λ free (`papers/GR.md@M:162`, imported); Jacobson's route conditional on its
  four inputs (`papers/SM.md@M:160`).
- §7.3's radial law: a₀ = cH/6 and v⁴ = GM_B cH/6, conditional on T_dS, Q = M_Bc² (the G3 coupling)
  and the factor 1/6 imported from Verlinde (`papers/GR.md@M:470–510`, paper).

### 1.4 What is open and unowned

From #873's original milestone (body; #847 note), every item except one is owned above. The
exception is the **lensing–dynamics map**: "Derive the potentials governing both orbital dynamics and
lensing from the same coupling". The corpus states that the weak-field result reaches g₀₀ only
(`papers/GR.md@M:699`), that the Lorentzian generalization is not established (`:701`), and that the
"native map from matter and displacement to the measured lensing" remains to be established
(`:530`). No thread classifies whether anything on `main` fixes the light-deflection potential,
either for baryonic sources in the Newtonian regime or for the §7.3 displacement acceleration. The
second unowned item is the **Mannheim comparison ledger** proper: `book/ch09-universality.md@M:256`
names discriminating observables between OI and conformal gravity without a parameter-accounted,
source-checked comparison.

### 1.5 Findings for routing (no edit proposed here)

- F-1. `book/ch09-universality.md@M:254` and `:258` state that the uniform offset is "gauge outright"
  with "nothing to manage"; `papers/GR.md@M:354` states that dynamical decoupling is conditional on
  G3. Same text in the FULL mirror.
- F-2. `book/ch09-universality.md@M:256` presents the z > 1 BTFR test as scheduled; its result is on
  `main` (`btfr-z-20261119/RESULT.md@M:79–80`). Whether #1385 owns either finding is an owner
  question (§6, OQ-3).

***

## 2. Questions

**Q-L (lensing–dynamics map).** For each sector separately, (a) baryonic sources with g_B ≫ a₀ and
(b) the §7.3 displacement acceleration g_D, do statements on `main`, with their named hypotheses,
determine the potential that governs light deflection (the combination (Φ + Ψ)/2 of the weak-field
metric ds² = −(1 + 2Φ)c²dt² + (1 − 2Ψ)dx²), or only the potential Φ that governs orbits?

**Q-M (Mannheim comparison ledger).** For each observable class named at
`book/ch09-universality.md@M:256` and in the #847 note (outer rotation curves, redshift dependence
of the acceleration scale, lensing, clusters, the supernova Hubble diagram), does each programme
fix the observable from stated inputs, which parameters are fitted and which universal, and is the
pair of outputs discriminating in principle?

Q-M depends on Q-L for lensing only. Neither question decides G3 or Λ.

## 3. Inputs and named hypotheses

| Item | Status | Use |
|---|---|---|
| GR:699 weak-field g₀₀ result, assumed energy shell | Paper; consistency | Datum shared by all completions |
| §7.3 radial law with T_dS, Q = M_Bc², imported 1/6 | Conditional (G3 for Q) | Datum for sector (b) |
| Einstein form at G3 | Open target | Named import in completion C-E only |
| Completions C-0 (displacement in g₀₀ only, Ψ = Φ_B), C-E (displacement as an effective source of both potentials, Ψ = Φ) and any further witness | Constructed for comparison; **not adopted** | Countermodel candidates |
| Conformal-gravity weak-field potential and fit parameters | External [O], source text to be read | Q-M only |

No new premise is introduced. A completion used as a witness is a stated alternative, as the two
completions of `papers/GR.md@M:354` are.

## 4. Decision rule (preregistered before any classification)

For Q-L, per sector, the first matching outcome:

1. **VOID**: a control of §5 fails or is vacuous.
2. **FIXED-NATIVE**: Ψ (or the deflection potential) follows from statements on `main` and their
   named hypotheses, with no import beyond those already named in the cited statements. Triggers the
   skeptical pass of §A.31 before acceptance.
3. **FIXED-CONDITIONAL{inputs}**: fixed once named imports are added; each import is listed with
   its status.
4. **UNDERDETERMINED**: two completions agree on every datum in the S1 ledger and differ in the
   deflection potential at first order; each witness passes the controls.
5. **UNRESOLVED{step}**: none of the above within the stage; the blocking step is named.

For Q-M, per observable class: **DISCRIMINATING-STATED** (both programmes fix the observable from
stated inputs and the outputs differ in form), **NON-DISCRIMINATING**, **BLOCKED{Q-L | G3 | named
input}**. Every row carries the §A.24 class of the datum it would be compared with: rotation
velocities and lensing deflections raw-direct; baryonic masses through mass-to-light ratios and gas
recipes inferred; cluster masses inferred; the Hubble diagram raw-direct in its distance moduli.

Verdict text is written from the classification, not from expected outcomes.

## 5. Controls

- **K-N (Newtonian limit).** Every completion admitted reproduces `papers/GR.md@M:699` for g₀₀.
  A completion failing it is excluded; a classifier admitting it fails the control.
- **K-E (countercontrol).** Under C-E the standard result Ψ = Φ (PPN γ = 1) holds; the classifier
  must label it FIXED-CONDITIONAL{G3 Einstein form}, never FIXED-NATIVE.
- **K-C (circularity).** A completion that sets the lensing mass equal to the dynamical mass by
  definition is classed as an import.
- **K-O (no overlap).** Completions that differ only by a uniform vacuum offset are not counted as
  lensing-distinct; that question belongs to the G3 units.
- **K-P (parameter accounting).** On the conformal-gravity side, the ledger reproduces from source
  text which parameters are universal and which per-galaxy; an unread source leaves the row BLOCKED.
- **Preserved results.** No outcome may contradict GR:354's two completions, the G3-SCOPE headline,
  GRAV-PHYS G-REF, LAT-EXP or BTFR-z; a conflict stops the unit (§7).

## 6. Stages

Each stage ends with a committed checkpoint and a verdict line.

**S0. Re-pin and overlap confirmation.** Re-pin to current `main`; confirm no thread opened after
this plan owns Q-L or Q-M; record the owner's answers to OQ-1 to OQ-4. Verdict: PROCEED or STOP.

**S1. Source ledger (cheapest decisive step).** List every statement on `main`, in papers, book,
Lean modules and verification records, that constrains g_ij, Ψ, light deflection, the
displacement potential Ψ_D or lensing, with its hypotheses and layer. Verdict: either a statement
fixing Ψ is found (go to S2 skeptical pass) or none is (go to S2 witness check). If S1 alone
decides a sector, S2 records that and does no further work on it.

**S2. Q-L classification.** Apply §4 to sectors (a) and (b) over the S1 ledger. Sector (a): whether
anything beyond the open Einstein form fixes Ψ = Φ for baryons. Sector (b): whether C-0 and C-E both
satisfy every S1 datum. Hand algebra only.

**S3. Q-M ledger.** One row per observable class, from source text of Mannheim and O'Brien
(arXiv:1211.0188) and the further sources of the #847 note, and from `papers/GR.md@M:470–530`.
Forms and parameter counts only; no fit, evaluation against data or numerical comparison.

**S4. Verdict and result review.** Headline per question; productivity test of §A.31 stated before
S1 (a result is productive only if it states more than "Ψ is open", for example a witness pair or a
named minimal input); one independent result review; owner acceptance.

## 7. Stop conditions

- Any step that needs a new premise, or would adopt a completion: stop; to the owner (§A.50 item 6).
- Any step that needs a computation, numerical evaluation or data comparison: stop; to the owner.
- Any overlap found with an owned thread, including the G3 units, QB5(a), Q-P3 or #1385: stop; to
  the owner.
- A control failure or a conflict with a preserved result: stop and record.
- Any manuscript edit, including F-1 and F-2: not made; routed.

## 8. Non-goals

The covariant field equations; the vacuum-offset coupling; Λ, w(z) or ν; the conserved energy of
the rule; the factor 1/6; fits of rotation curves or lensing data; a new test of a₀(z); any
assessment of conformal gravity's quantization or ghost problem; any message to Mannheim or other
material sent outside GitHub (§A.50 item 4).

## 9. Verification

One independent non-author review of this plan before any execution; one independent result review
at S4. No further review cycles unless a review shows a defect (§A.41).

## 10. Goal link (§A.47)

#873 (G3 coupling). The unit decides whether OI's stated gravity outputs fix the lensing potential
as well as the orbital one, and which of the conformal-gravity discriminators are stated on both
sides; it does not decide which programme matches data.

## 11. Owner questions

- **OQ-1.** Does executing Q-L fall under #1169 c.7044998279, and if so is a scoped lift intended?
  Q-L constructs witness completions but proposes no mechanism.
- **OQ-2.** Is Q-M wanted now, given BTFR-z on `main`, or should the unit stop at Q-L?
- **OQ-3.** Route F-1 and F-2 to #1385, to another correction thread, or leave them on #873?
- **OQ-4.** Writer, branch and lane for execution, within the current cap.
