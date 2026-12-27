# A5-FEAS (#1049): stage S5 checkpoint, verdict

**Standing: execution of the frozen plan, stage S5. Model-written; not reviewed. The independent result review (S6) follows.**
- The verdict is generated from the frozen §5 rules only, applied to the committed labels of S2 to S4.
- No premise is adopted, retired, weakened or replaced, and no manuscript or ledger change is made.
- Retirement, weakening of the posit ledger and new physical premises are not authorized (owner, #1049 c.7292348801).

**Inputs.**

| Stage | Commit |
|-|-|
| Frozen plan | `47964c9d`, `A5-FEAS-PLAN.md` sha256 `7a25ee80…` |
| S1 | `68810862` |
| S2 | `08d23bdf` |
| S3 | `d5d2df5f` |
| S4 C1 | `ed572d5e` |
| RC method correction | `f2e02ff9` |
| S4 C2 and C3 | `4a98f3e9` |

**Reproducibility.** The coordinator re-ran every stage script in a fresh directory. Each reproduced byte for byte, with one exception: `s4_c2_rc.py` reproduces every result line, but not its timing figures.

## 1. Verdict (frozen §5, first matching row)

| Row | Condition (frozen) | On the committed labels | Met? |
|-|-|-|-|
| O1 | Q-A labels at least one of K1 to K6 NEC-NL1 or NEC-NL2, counting only labels that survive relative to `LIN_*` or `AFF_*` | no control has a NEC label under either reading or either bridge reading (S2 §4) | no |
| O2 | Q-A labels every one of K1 to K6 NONE or NEEDS-NL5-ONLY, with none UNDETERMINED, and O3's conditions are not all met | K1 to K3 NONE; K4, K5 NEEDS-NL5-ONLY; **K6 UNDETERMINED** | no |
| O3 | unreachable within the plan (frozen §5) | Q-B: no unflagged RECOVERED member (S3) | no |
| Inconclusive | none of the above | — | **yes** |

**Verdict: INCONCLUSIVE.**

Owner's interpretation for this outcome (c.7292348801), quoted: "Inconclusive: The available evidence does not justify either conclusion." That is, it justifies neither "fundamental linearity is demonstrated necessary within the stated hypotheses, including the relabelling-invariant reading" nor "only observer-level linearity is demonstrated necessary within the investigated scope".

Failure to identify a successful nonlinear replacement is not evidence that fundamental linearity is necessary.

**What decides the row.**
- O1 fails because no necessity proof exists for any control.
- O2 fails on a single control, K6 (observed interacting-field nonlinearity). That control is UNDETERMINED because the corpus reaches interacting emergent fields only through the gauge chain, whose dependencies B4 and B5 are open.
- Q-A is PARTIAL (S2). Q-C is COMMON-PROPERTY-SUPPORTED, with qualifications (S4 C2). Q-C does not enter §5's rows.

## 2. The owner's four questions

### 2.1 What genuinely requires fundamental linearity (R-MOD and R-INV)

- **Physical results (K1 to K6):** none is shown to require NL1 or NL2, under either reading. No necessity proof exists.
  - K5's necessity is refuted, under both bridge readings and relabelling-invariantly. R_q lies outside `AFF_*` and reproduces the observed propagation at leading order under H-bridge.
  - That refutation is conditional on A5-PHYS §5.4, a paper derivation with model review only (S2 §2.1, §2.2).
- **Machinery rows:** R9 and R17 are NEC-NL1, but only definitionally: the item is the linear form itself. Under R-INV they hold only as R-INV-E. R23 is NEC-NL2, again definitionally, as a classification criterion under R-MOD only. None is a physical result, and none counts toward O1.
- **Sufficiency, reported apart.** R5, R7, R20 and R25 are proved within NL2 (R-INV: `AFF_*`, R-INV-E). Necessity is refuted for R5 (X-NL), R24 (R_q, S1) and R28 (e2).
- **R-INV-P versus R-INV-E.** On the present record no group structure on the alphabet is independently physically justified. So no R-INV result holds under R-INV-P, and every R-INV result is R-INV-E.

### 2.2 What requires only observer-level linearity

- **NEEDS-NL5-ONLY:**
  - K5, long-wavelength massless isotropic propagation, through SM Theorem 1 and Corollaries 1a and 1b;
  - K4, the strong-CP bound, through the emergent T-invariant gauge theory;
  - Theorem 5's stabilizer (B1 RESOLVED-OBSERVER).
- **NONE (no linearity beyond the automatic NL4):**
  - K1, the finite-horizon representation;
  - K2, unitary dynamics;
  - K3, the causal cone and no-signalling.
- **Scope.** NEEDS-NL5-ONLY shows that A5 is not an input of those proofs. It does not show that any substratum, linear or not, supplies the observer-level hypotheses: the Lemma 1c (iii) closure, Corollary 1b's conditions and the SM:232 bridge.
- The reading is "observer-level linearity suffices, given those posits", not "only observer-level linearity is demonstrated necessary". The latter is O2, which is not met.

### 2.3 What remains unexplained by either the linear or the nonlinear candidate dynamics

| Item | Linear rule | Non-linear members (R_q, X-NL, S1) | Status |
|-|-|-|-|
| K6: interacting emergent fields | no derivation | none | UNDETERMINED (B4, B5 open) |
| K7: gauge algebra and couplings (reported only; an obligation before any retirement, OQ-1) | conditional chain; reduction rests on B4, B5 | none | UNDETERMINED |
| SM:232 bridge and the observer-level closure | not supplied | not supplied (R_q's leading order is flagged MS3) | open for every rule |
| NL5 recovery by an independently motivated rule | scalar members fail (A5-PHYS §5.1) | X-NL and S1 NOT-RECOVERED; R_q only flagged | not achieved by any rule |
| A real conserved local energy (GR:58's shell is assumed) | ABSENT at every RC cell | ABSENT at every RC cell, for all three members | non-existence proved within the class tested (S4 C2); unexplained by either |
| Persistent record formation (C4) | not established | not established for any member | open (the RF test was void, §4) |

### 2.4 Did cross-level interactions provide useful access or persistent records?

- **Transfer.** Yes, for R_q, X-NL and S1 (C1). None for the level-preserving controls.
- **Useful access** (TV criterion, access evidence only).
  - R_q passes: TV 143/1024 ≈ 0.140 from t = 3 and 371/2048 ≈ 0.181 from t = 5, against the matched control's 0.
  - X-NL does not: at most 1/16. Its transfer is scrambling-dominated and counts as neither access nor record formation.
  - S1 does not: 45/512 ≈ 0.088, below the threshold.
- **Persistent records.** Not established for any member: the RF test was void (§4, item 4).
- **Inverse limit (C3, paper-only).**
  - Families with cross-level transfer are not projective systems, so the C2 co-occurrence does not extend to the profinite inverse limit [EA].
  - R_q's family extends to the archimedean integer limit instead [P].
  - Uncountability plays no role.

## 3. Findings for future recursive-substate research (candidates, not mechanisms)

| # | Finding | Status |
|-|-|-|
| F1 | A site map transfers deeper-digit information to a coarse readout exactly when it fails to preserve digit levels. Equivalently, it is not 1-Lipschitz for the 2-adic metric. Every additive, affine and integer-coefficient polynomial rule preserves levels | [EA], independently reviewed; [EC] at q = 4, 8 |
| F2 | Families with cross-level transfer are not projective systems. They have no limit on the profinite inverse limit, but can have an archimedean (integer) limit | [EA] / [P] (C3), not yet reviewed |
| F3 | "Deeper level" has two notions in the corpus: digit depth (profinite) and amplitude scale (archimedean). R_q's coupling arises from a threshold on amplitude that mixes digits. A recursive-substate model seeking both cross-level coupling and effective linearity must state which notion it uses | candidate (C3) |
| F4 | Transfer, access and records separate empirically. R_q: transfer with usable access (TV 0.18). X-NL: transfer with scrambling (≤ 1/16). S1: transfer with sub-threshold access. Records: none established | [EC], exact over the ball family, q = 4, t ≤ 6 |
| F5 | R_q combines non-level-preservation, usable access, short-horizon confinement (569 confined states, control 0) and a flagged leading-order NL5 description | [EC] and [P]; a co-occurrence on one rule, not a mechanism. X-NL and S1 share the cross-level property without these phenomena |
| F6 | A necessary condition for a massless uniform mode in the (xiii) form: the neighbour map must double a uniform shift, F(c + A·1) − F(c) = 2A at leading order. Idempotent order statistics (S1) give A, and XOR of equal values (X-NL) gives 0 | [P], S3; a selection criterion that D7 (a bound) did not capture |
| F7 | No real local conserved density exists at the windows tested (1×1×1 at n = 2, 3, 4; 2×1×1 at n = 2, 3), for the linear rule and the three non-linear members alike | [EC] rank certificates. On this record the energy question does not separate linear from these non-linear rules |
| F8 | K5's necessity is refuted by a non-affine rule (R_q), under both bridge readings and relabelling-invariantly | [P], conditional on A5-PHYS §5.4 (model-reviewed) |
| F9 | SM:428, SM:511 and SM:1432 state the gauge stabilizer and linearity at the substratum level, beyond what Theorem 5's observer-level proof establishes | B1 RESOLVED-OBSERVER (S2); a propagation item; no manuscript change authorized |
| F10 | The B-LW reading fixes the leading-order operator only at k = 0 | S3 scope note; bears on any future use of the weaker bridge |

## 4. Deviations, disclosed for the S6 reviewer

1. **Alphabet bound (frozen §7: q ≤ 16).**
   - S1 evaluated single-site maps above q = 16: C-W1 for n up to 16, and C-XNL and the separability witness at n = 16.
   - S3 re-ran the pre-freeze x2, which evaluates X-NL at n = 16, because §13 requires its repetition.
   - Each is a handful of single-site evaluations, redundant with a paper argument valid for every n.
   - The owner directed that the reviewer confirm that no label depends on them. As recorded:
     - S3's labels rest on q = 16 instances and paper arguments;
     - S1's controls rest on the q ≤ 16 rows and [EA].
   - These evaluations were neither repeated nor changed.
2. **S1 added to C1's member list.** The frozen C1 list predates S1. The frozen §5 names S1 a Q-C test object, and C2 names its P-S1 test.
3. **RC method correction** (`f2e02ff9`).
   - The C1 statement that no presence certificate fits the bound was wrong. It was corrected before any RC computation, with the owner's approval.
   - The correction: a local continuity certificate at n ∈ {2, 3}, window 1×1×1; the old rule elsewhere; the owner's three-outcome table; and ABSENT only when a certificate completes within the limits.
   - In the event every cell was ABSENT, so the presence certificate never ran.
4. **Void RF test.**
   - The RF definition fixed at C1 had a vacuous persistence clause (the history TV is non-decreasing in t) and a non-discriminating C4 clause (the control has 1 bit of memory).
   - Found after computation, it was handled under the controls rule. RF is NOT ESTABLISHED for every member, and R_q's formal pass is reported as access evidence only.
   - No test was re-specified. The C2 gate does not depend on RF.
5. **Order of computation.** RC ran the control first in every cell. The access, C4 and SL script computed the controls in the same run as the members. All labels were assigned after the controls were checked.
6. **Floating-point use.** x2 (a), pre-freeze, builds its smooth deviation with `math.sin`. The tested quantity is an exact integer. The C4 bit values are floats, reported for information only; the positivity test uses integer counts.
7. **Reductions and citations.**
   - S1's Koopman check used a d = 1 reduction; the identity is dimension-independent.
   - C-PHYS cites, rather than recomputes, A5-PHYS's instability branch.
   - S2 uses A5-PHYS §5.4 as a countermodel, at its model-reviewed layer.
8. **The frozen Q-A label set.** It has no value for "necessity refuted, not universal". Such items take UNDETERMINED by the rule, with the determination recorded (S2 §3). This makes Q-A PARTIAL independently of K6.
9. **Scratch hygiene.** S1's files were first written into a directory shared with the coordinator's outputs. They were moved to `a5exec/` with no collision (the coordinator confirmed).

## 5. Record

No computation was run for S5. The verdict text is generated from the labels committed at S2 to S4 and the frozen §5 rules.
