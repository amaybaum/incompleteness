# G3-A/B/C Stage 0: duplicate-scope check and class fixing (#873)

**Status.** Stage 0 result, for one independent non-author review. Paper-only.

**Plan.** `PLAN.md` in this directory, accepted by the owner at `314b4e3c` with the A5 correction at `295e35b7` (#873 c.7441359325). Execution base: `main` at `63a7fc6320259a74d290446ee329805c30d468a2`. No record has landed on `main` since D (`git log 63a7fc63..origin/main` is empty).

**Goal link (§A.47).** #873: fixes, before G3-A starts, which questions remain open, the classes and criteria they are asked in, and the dependencies on other tracks.

Paths are under `verification/` unless they start with `papers/`.

***

## 1. Sources checked

- Every record cited in PLAN §1.1 exists on `main` at the base.
- Open pull requests on energy, conservation, geometry, clocks, structure formation, thermodynamic work, nonlinear rules, Ω_eff, vacuum energy and relativity. That is #1410, #1523, #1549, #1768, #1770, #1772–#1774, #1776–#1778 and #1780–#1782.
- Issues #873, #1245, #914, #1169, #1597, #1461 and #1112: bodies and recent comments.

## 2. Disposition of each sub-question

| Sub-question | Overlap found | Status | Disposition |
| --- | --- | --- | --- |
| A1(i) fundamental | None | — | KEEP |
| A1(ii) measured | Q2R-ENERGY-TRANSFER (#1709, Codex): "STOPPED AT SOURCE ADMISSION"; physical energy identification open | On `main`: `programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md:3`, `:23`, `:29` | CITE. Added to the plan's starting point (§4) |
|  | #1781 and #1778 (#1112, Codex): work in an annealer register; ideal thermal reset | Reviewed, open, **not on `main`**; queued for preservation (#1774 → #1778) | DEPENDS. A1(ii) uses only records on `main`. Where its answer needs these results, it stops and records the dependency (PLAN §8) |
| A1(iii) conserved | #1768 (reassessment, ROUTE-B.md) discusses uses of conservation | Writer's assessment, open, not for merge | KEEP. Not a result |
| A1(iv) zero point | #1778's sentence on an offset added equally to all logical states cancelling at switch-off | Model-level, not on `main` | KEEP. K-C2 already covers the transition-data statement |
| A2(i) phase structure | Q2R-ENERGY-TRANSFER: phase or complex-structure selection "Unevaluated" | On `main` (`RESULT.md:27`) | KEEP |
| A2(ii) approximate balance | None | — | KEEP (C-RND only, per PLAN rev3) |
| A2(iii) rounded rule | Q-P3 lane (#873 c.7123396974): planning only, no writer named, no work started. Its status note (G3-HCOUNT `NOTE.md` at `95a02691`) is not on `main` | Planning lane | KEEP, and A2(iii) takes over Q-P3's primary question (§3) |
| A2(iv) Q2R beyond the count | NL-ENERGY (in PLAN §1.1); Q2R-ENERGY-TRANSFER | On `main` | CITE both. E-g remains the open gap |
| A2(v) interface energy | None | — | KEEP |
| A3 | None | — | KEEP |
| B1 native geometry | #1772 (#1597, Codex): moving laboratory, timelike line and common cone | Reviewed, open, not on `main` | KEEP. #1772 is cited only once it lands |
| B2 stress and flux | None | — | KEEP |
| B3 rates and propagation | GR-PROJECTION (#1602): "The first unsupported GR link in this comparison is a calibrated assignment from the native state to the lapse" | On `main`: `audits/foundations/gr-projection-1602-20261202/RESULT.md:5`, `:51` | CITE. Added to the starting point (§4). It states B3's target from the GR side |
|  | UNIV-1 and MEAS-Q: signals on pre-laid lines at speed 1/3; period-4 and period-6 objects; verified blocks non-interacting | On `main`: `programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md:76-78`; `meas-q-20261120/RESULT.md:329-333` | CITE as available C-RND structures |
|  | #1782 (#1597, Codex): prelaunch cycle fails within ticks 0–8; launch, motion and phase readback unreached. #1776, #1780 (Codex). #1523, #1549 (NU9, unreviewed) | Open, not on `main` | DEPENDS. B3 on C-RND needs a structure whose rate can be read. That is Codex's (#1597), and B3 waits for it on `main` |
| C1 | #1770 (lensing and Mannheim plan) | Open plan; lensing out of scope and blocked | KEEP |

No sub-question is answered on `main` in full, so none is removed. None is owned elsewhere as active work.

## 3. Q-P3

Q-P3 asks whether the rounded rule carries a real additive conserved E: the (E), (X) and (M) outcomes of the G3-HCOUNT note. The lane is planning only, with no writer and no work.

- **Primary question.** A2(iii) asks it on C-RND under PLAN §4.1's criteria and labels, which are stricter than Q-P3's (uniqueness, correspondence and K-TRIV). A2(iii)'s G3-A label on C-RND is recorded on #873 as the answer to that question.
- **What A2(iii) does not take over.** Q-P3's secondary question, whether a weaker object suffices for GR:58's counting step, is not a G3-A question. It stays with the Q-P3 lane, unexecuted.
- **Downstream consumers.** GRAV-PHYS's conditional labels that depend on Q-P3 (`programmes/gravity/grav-phys-873-20261130/CHECKPOINT-S4.md:84-116`) are noted as consumers of A2(iii)'s label. They are not re-evaluated here.

## 4. Additions to the starting point

These records on `main` are added to PLAN §1.1's inputs for the stages, with the same use rules:
- **A1(ii) and A2(iv):** Q2R-ENERGY-TRANSFER, `programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md:3`, `:23`, `:29`. Q2R's conservation and local balance stand at their mathematical scope. Physical energy identification and measurement sourcing are open, with sourcing NOT PASSED.
- **B1 and B3:** GR-PROJECTION, `audits/foundations/gr-projection-1602-20261202/RESULT.md:51`. The first unsupported link is a calibrated assignment from the native state to the lapse.
- **B3:** UNIV-1 `RESULT.md:76-78` and MEAS-Q `RESULT.md:329-333`, the C-RND structures that are verified and on `main`.

## 5. Criterion parameters fixed before G3-A

- **E-f, admitted symmetry charges.** The set is empty in every class. In particular:
  - SM:292–296's mod-q E, Q_B and P_C are not real (K-TRIV) and are not admitted as charges.
  - In C-Q2R, NL-ENERGY's degree-≤2 result admits no second charge.

  Any further independent quantity found that meets E-a to E-e is the generalized-Gibbs ambiguity: E-f fails, and the candidate is at best PARTIAL-E. Adding a charge needs an owner decision before the stage that uses it.
- **E-g, state set and small parameters.**
  - **The state set S_g.** Pairs of states of the class (preparations, for C-EMG) that satisfy all three conditions:
    - they vary slowly on the lattice scale, with gradient parameter η = (lattice spacing)/(variation length);
    - in C-LIN, C-RND and C-Q2R, they cross no alphabet boundary (the T4d condition, `programmes/gravity/energy-inv-873-20261130/PLAN.md:77`);
    - their visible eigenphase differences per update step satisfy |Δθ| ≤ π/4.
  - **The comparison.** Differences of the candidate agree with differences of `a_* Ω_eff` read from those eigenphases to leading order in η and in δ = |Δθ|/π, with one universal `a_*`.
  - **Branch independence.** The bound π/4 is well below π, so the eigenphase differences are branch-independent and no branch of log U_φ enters (PLAN §3 item 9).
- **Classes per sub-question.**

  | Sub-question | Classes |
  | --- | --- |
  | A1 | All classes, as a statement about criteria |
  | A2(i) | C-LIN, C-Q2R |
  | A2(ii) | C-RND |
  | A2(iii) | C-RND |
  | A2(iv) | C-Q2R |
  | A2(v) | C-EMG |
  | A3 | C-LIN, C-RND |
  | B1–B3 | As PLAN §5 states, with B3 on C-RND waiting for Codex's #1597 on `main` |
  | C1 | The classes where G3-B reaches label 4 or 5 |

## 6. Independence commitment (owner safeguard)

The owner's safeguards for G3-A are uniqueness, physical correspondence and independence (2026-12-05, session): "Do not choose the energy definition because it produces the desired gravitational behaviour or eliminates vacuum energy." Under the plan as accepted:
- E-a to E-g, K-TRIV and the parameters of §5 are fixed here, before G3-A.
- G3-A's label in each class is recorded and reviewed before G3-B starts.
- No G3-B or G3-C outcome reopens, revises or selects among G3-A's criteria, candidates or labels.

A change to any of them after G3-B begins needs an owner decision, and the change is stated with the outcome that prompted it. This adds no scope: it states the order the plan already fixes.

## 7. Coordination source

PLAN §1.3 quotes the owner's earlier proposed division. The coordination model in force is the one the owner adopted later, at #914 c.7441326199: Claude is lead writer for gravitational reconstruction, and Codex is lead writer for relativity, native structure formation and thermodynamics. §1.3's operative content is unchanged: the plan builds no structure or clock mechanism and uses Codex's results once they are on `main`. That comment is the source from this stage on.

## 8. Output: the confirmed list

| Sub-question | Status |
| --- | --- |
| A1(i)–(iv) | Proceed; A1(ii) uses only `main` |
| A2(i)–(v) | Proceed, with Q-P3's primary question taken over by A2(iii) |
| A3 | Proceeds |
| B1–B3 | Proceed after G3-A, per the plan's gate. B3 on C-RND depends on Codex's #1597 |
| C1 | Conditional, as planned |

No premise is adopted. No forbidden input is used. No computation, and no change outside this directory.
