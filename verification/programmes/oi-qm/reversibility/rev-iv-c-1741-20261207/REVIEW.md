# REV-IV-C (#1741): result review

Reviewer: the result reviewer of REV-IV, reused under #914 comment 7491298943 item 7. I did not write or execute this unit.
Record: branch `research/rev-iv-c-1741-20261207`, head `4678b93c13b48a8b18c0fec1f6641209379b09bd`, directory `verification/programmes/oi-qm/reversibility/rev-iv-c-1741-20261207/`.

**Verdict: ACCEPT WITH FIXES.** `classes-U`, `layer0-a` and `layer0-c`: ACCEPT. (W) is green for all three rows. `layer0-b` gets no verdict on this head. One lost falsifier is not disclosed (Fix 1). With Fix 1 applied verbatim it is ACCEPT. If the writer declines Fix 1, it is REJECT, with that falsifier named as the missing part.

## 1. What I checked

- **Plan.** `PLAN.md` is unchanged since `8c05559a`. It equals #1741 comment 7490171910, apart from the comment's preamble and footer.
- **Rows.** `comp/rows.tsv` differs from REV-IV's at `c9db9687` in exactly lines 72, 89 and 101, each previously `U`. REV-IV's record directory is unchanged between `c9db9687` and `4678b93c`.
  - Counts: B 42 (14 with source (xiii)), C 28, D 192, O 2, U 0.
  - The 28 C rows by hypothesis match the table in RESULT §5(b)(ii).
- **Decision script.** I regenerated `diff -u` of REV-IV's `rev4_decide.py` against `rev4c_decide.py`. It is identical to `comp/rev4c_decide.diff` after the header lines. It contains only the five changes of plan §6, and `decide()` is untouched.
- **Lean.** One run, under the lock, from the session's prebuilt environment (`OIBridge` at `4a2c1d9b`, toolchain v4.33.0; nothing downloaded).
  - The four predecessor modules were compiled into a scratch `$OUT` with `lean -R … -o`, then `lean -R lean lean/RevIVC.lean` was run from the record directory.
  - All five exit statuses were 0. The run took 32 s wall time, with a peak of 3.5 GB.
  - The output equals `lean/RevIVC.out` after removing the `lean/` prefix, except that the recorded file has two more lines at the end: the wrapper's watchdog line and `exit 0` (Fix 4).
  - There are 29 `#print axioms` lines, each within `propext`, `Classical.choice` and `Quot.sound`. There is no forbidden token (`sorry`, `admit`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `axiom`).
- **`§A.42` item 8 trace.**
  - Text base `3bc7a926`, `origin/main` `71d084bb`, `OIBridge` `4a2c1d9b` and REV-DEP `6555041d` are ancestors of `origin/main`.
  - `c9db9687` is not an ancestor of `origin/main`. It is correctly classed as a gap that closes by landing order.
  - One reference is missing (Fix 3).

## 2. The three rows

### MX-sel: B, need G. ACCEPT

- **Kernel.**
  - `mxData_eq_iff`, and K-MX1 in two directions (`mx1_mp`, `mx1_mpr`).
  - The two directions of the Remark's criterion (`mx_noSelect_of_not_subset`, `mx_subset_of_noSelect`), as §A.34 requires.
  - `mx2_support`.
  - `mx_countermodel`, on `(x, y) ↦ (min x y, x)` with the uniform law on `{(0,0), (1,1)}`.
  - The definitions match the Remark:
    - `SinglesOut` uses `γ = gβ`;
    - a selection is any `{γ | data(γ) ∈ A}`;
    - `grel22` is the 8-element `G_rel` of shape (2, 2);
    - `CouplesTwo` is "some output component depends on both inputs".
- **(W), my own search.** Exhaustive over shape (2, 2): every map, every one of the 24 identifications (not only class representatives), and invariant laws with each cycle weighted 0–3.
  - 63 072 coupling instances.
  - 9 216 bijective, with no exception.
  - 44 640 of the 53 856 non-injective instances fail the conclusion.
  - The kernel countermodel recomputes with `Z = {id}`. The explicit equal-data selection is `{id}`, so `β` is singled out.
  - I agree with the writer's (E+) and (E×).
- **Menu.**
  - By K-MX2 the countermodel satisfies IL, and W1 and W2s on the support.
  - The realization conditions are inapplicable, as plan §3.1 provides, and I name no reading.
  - W5 is not weaker than G.
  - So need = G.
- **Consumer test, applied independently.**
  - The consumer is ledger item (viii)'s non-selection clause, which is stated for the dynamics on any identified configuration space.
  - G reaches it through the representation choice of the §1.2 Remark, which is the owner's reading (b).
  - For the selected update, G also reaches it through (xiii): `(a, b) ↦ (F(a) − b, a)` inverts the (xiii) step for every `F`.
  - Both paths give B.
  - Since the clause is not specific to the (xiii) update, B without a (xiii) source tag is correct, and the count of 14 is unchanged.
- **Precedence.** (i) does not fire: the countermodel is not injective, and the only sufficiency witness is at G.
- **(W): green.**

### GR-BD: C at FVB, off-menu. ACCEPT

- **Kernel.**
  - `bd_count_of_fvb` states the counting bound: at most `n·k` deep values leave the reference `V × B` path.
  - The induction matches the GR proof, with FVB in place of injectivity at the one step that uses it.
  - `fvb_of_injective` is control (S), and `bdX` shows FVB is strictly weaker than G.
- **The ℓ¹ averaging (paper), checked.**
  - Fix `x_i` and `b`. A `d` whose path stays on the reference path contributes `δ_{ref}` to the average over `d`, and a deviating `d` changes the ℓ¹ distance by at most `2/|C_D|`.
  - So the distance is at most `2·n·k/|C_D|`.
  - H-BD bounds the deviating fraction by `Δt/τ_BD`, so `k ≤ |C_D|·Δt/τ_BD`, and the bound is `2nΔt/τ_BD = 2t/τ_BD`.
  - Averaging over the uniform `b` keeps the bound.
  - The step is correct and unchanged from GR.
- **Countermodels.** I recomputed both in exact arithmetic:
  - H-BD holds with `k = 1` for each.
  - The ℓ¹ sums at `t = 2Δt` are `3/2` and `2`, against `1`.
  - Both violate FVB.
  - FI∞ and E1 hold for `n` = 1..12 for both.
  - `bd2` has `Γ_{4k} = I`.
- **(W), the G0 countermodel violates X.** `bd1_countermodel` proves `¬ FVB` in the kernel, and so does `bd2_countermodel`. No countermodel satisfies FVB, so precedence (i) does not fire.
- **Sharpness.** "C at X" is met by plan §3.2's rule: kernel countermodels at G0, FI∞ and W4. The coverage is in fact wider than RESULT says (optional Fix 5):
  - `bd2` also satisfies W4>s and NR, from its period and `Γ_4 = I`: every non-permutation `Γ_s` is followed by `Γ_{4k} = I`.
  - Under the existence reading, both maps satisfy IL and IP. `ν ⊗ uniform(B × {0})` is invariant for `bd1`, and `ν ⊗ uniform(B × {0, 1})` is invariant for `bd2` (checked).
  - Under the prepared-law reading, IL and IP coincide with G, because the uniform law has full support on a finite carrier.
- **(W): green.**

### DEP-R24-RIGID: C at IL. ACCEPT

- **Kernel.**
  - The three `fwd_exists_*` theorems quantify over a measurable `T : S → S` with `MeasurePreserving T μ μ`, and every other hypothesis is kept.
  - The `spec_*` theorems recover the originals for `e : S ≃ᵐ S`.
  - `rigid_model` is non-injective, measure-preserving, has positive masses and is compact.
- **(W).**
  - I re-ran `comp/rigid_screen.py` at `4678b93c`. Its output is identical to `comp/rigid_screen.out`: 0 hits on the file, 2 on the mutated copy.
  - The scope deviation (the MX-sel and GR-BD sections are not screened) is acceptable. Those sections contain no `T`, and sections `Rigid` and `RigidModels` name none of their declarations (checked by grep). The kernel statements carry no invertibility hypothesis in any case.
  - Green.
- **Paper control, checked.** `T(k, ω) = (k + 1, σω)` on `ℤ_m × {0,1}^ℕ` with uniform × Bernoulli(1/2):
  - `T` preserves `μ`. It is not invertible mod 0, because `T⁻¹𝔅` does not resolve `ω_0`.
  - `1_{X=a} ∘ T^n = 1_{X=a−n}`, so the orbit is periodic and compact.
  - `fwdFamily n a b = δ_{b, a+n}`.
  - The near-return theorem holds non-vacuously. The other two hold vacuously, since every `Γ_n` is a permutation, as the RESULT says.
- **`rigid_g0_countermodel` as a sharpness witness: accepted, with its support stated (Fix 2).**
  - The compactness hypothesis is typed through `fwdOrbit`, which needs measure preservation, so it cannot be stated for `gT`.
  - On paper it holds. The uniform law on `Fin 2` has full support, so composition with `gT` is defined on L² classes. For `n ≥ 1`, `1_{X=0} ∘ gT^[n] = 1` and `1_{X=1} ∘ gT^[n] = 0`, so the indicator orbit is finite and its closure is compact.
  - Positivity, `|V| = 2`, the failure of measure preservation and the failure of the first conclusion are kernel-checked.
  - The other two conclusions also fail on `gT` (paper). At `s = 1` the rows `Γ_1(0) = Γ_1(1) = δ_0` overlap, but every later `Γ_n` equals `Γ_1`, so there is no revival, and the family is P-divisible.
  - The row therefore reads "C at IL", with sharpness at G0 that is kernel-checked except for the compactness hypothesis, which is paper. Under §A.31 I tested the alternative "sharpness open", and the paper step is elementary on a finite carrier, so it does not support that reading.
  - REV-IV's DEP-R24-HIST is also C at IL, so the class does not depend on this choice.

**`classes-U`: ACCEPT.** Each row has the class that precedence (ii) or (iii) gives on the measurements. No row triggers precedence (i).

## 3. Part L (RESULT §5)

- **`layer0-a`: ACCEPT.**
  - None of the three rows is a control on the frozen list.
  - The §3.3 cone and Bell corollary read the coupling graph relative to a given identification and do not use the selection Remark.
  - The generalization of the `ObservableRigidity` theorems strengthens a result and changes no control.
  - REV-IV §7(a)'s assessment over its accepted classes stands, and the M14 content change is reported.
- **`layer0-b`: no verdict on `4678b93c`.**
  - Parts (i), (ii), (iii) and (v) pass. The counts are verified (§1).
  - (iv) discloses the MX-sel clause and GR bound (b) without FVB, as required.
  - (iv) omits one lost falsifier under the commitment reading:
    - Row R3-DS (C at E1) makes the doubly stochastic one-step marginal conditional on E1.
    - Under (iii) and the uniform hidden prior, every one-step visible matrix is doubly stochastic. Main §3.2 states this, and Main §1.2's first injectivity prong uses it as its empirical exclusion: a merge whose successor configurations differ visibly "breaks the double stochasticity".
    - After retirement, such matrices are admissible.
    - This rests on the uniform prior in the same way as P1, which is disclosed, so it must be disclosed too.
  - The other B and C rows with observable conclusions do not add a further item:
    - recurrence-scale P-indivisibility and CP-indivisibility concern times with no finite-window test (Main);
    - the rest are statements about the representation, or are supplied by (xiii).
  - Fix 1 closes the gap.
- **`layer0-c`: ACCEPT.**
  - (c1): MX-sel's need is fixed by the countermodel at every applicable menu condition. GR-BD's off-menu FVB is entered under REV-IV §3 with its own sufficiency witness and `bdX`. RIGID's need is fixed by the forward theorems and the G0 countermodel (Fix 2).
  - (c2): a pure removal adds no replacement.
  - (c3): keep is rejected, because there is no A row and both O rows force G0. Each global weakening is rejected, because the W2s, W4 and FI∞ rows carry their conditions locally, and M15 gives FI∞ ∧ W4 only under reading (a), as a conditional theorem.
  - (c4): the three classes left U through kernel results of this record only.
  - (c5): each row is read by its mathematics.
  - (c6): MX-sel is B by the consumer test, which I applied independently.

## 4. Deviations (RESULT §9)

All eight are acceptable.

- **FULL hunk.** It is not a site of these rows.
- **Screen scope.** See (W) for RIGID above.
- **`bd2`.** It is required by plan §3.2.
- **`rigid_g0` statement.** Covered by Fix 2.
- **Review-file reading.** It matches change (1).
- **Path redaction.** It needs the recipe sentence of Fix 4.
- **Environment controls.**
- **PARTIAL with (W) pending.** It was the correct status while reviewer controls were outstanding.

With these records, the plan §6 status is PARTIAL, because `layer0-b` has no verdict. With Fix 1 and `layer0-b` ACCEPT, I read `decide()` as returning RECOMMEND-RETIRE: no U row, all three Layer-0 items ACCEPT, no A or A_X row, and both O rows forcing G0 only. I have not run that case.

## 5. Fixes

**Fix 1 (required for `layer0-b`).** In `RESULT.md` §5(b)(iv), under "Under the commitment reading, retiring (iii) removes:", insert after the line `    - the exclusion of eventually periodic, non-periodic all-time families;`:

```
    - the exclusion of one-step visible matrices that are not doubly stochastic under the uniform hidden prior (row R3-DS, C at E1). Under (iii) every one-step marginal under that prior is doubly stochastic (Main §3.2), and Main §1.2's first injectivity prong uses this exclusion; an update that fails E1, such as a merge whose successor configurations differ visibly, produces such a matrix. Like P1, the exclusion holds only given the uniform prior;
```

**Fix 2 (RIGID sharpness support).**

(a) In `RESULT.md` §4, replace the sentence `Whether the countermodel meets "every other hypothesis" in the sense of plan §3.3 is for the reviewer (§9); if it does not, the row reads "C, IL sufficient, sharpness open", with the same class.` with:

```
The countermodel meets that hypothesis on paper: the uniform law has full support on `Fin 2`, so composition with `gT` is defined on L² classes, and for `n ≥ 1` the indicators become `1_{X=0} ∘ gT^[n] = 1` and `1_{X=1} ∘ gT^[n] = 0`, so the orbit is finite and its closure compact. The sharpness at G0 is kernel-checked for positivity, `|V| = 2`, the failure of measure preservation and the failure of bounded-gap near-returns, and paper for the compactness hypothesis.
```

(b) In `comp/rows.tsv` line 101 (DEP-R24-RIGID), replace the layer field `kernel` with `kernel; paper (the compactness hypothesis for rigid_g0_countermodel)`. In RESULT §4's row table, replace the DEP-R24-RIGID support cell `kernel` with the same text. This changes the layer field only, and no field the script checks.

**Fix 3 (`§A.42` item 8).** In `RESULT.md` §10, add after the row for REV-IV's premise and result review texts:

```
| This unit's result review text | `classes-U`, `layer0-a`, `layer0-b`, `layer0-c` in `comp/review_result.tsv`; the (W) rows of `comp/controls_u.tsv`; the reading of `rigid_g0_countermodel` | support off `main` (gap); not in this record |
```

**Fix 4 (recipe).** In `RESULT.md` §1, replace `the directory prefix of the source path is removed from the warning lines)` with `the directory prefix of the source path is removed from the warning lines, and the file's last two lines, the local wrapper's watchdog line and exit status, are not produced by the command)`.

**Fix 5 (optional, accuracy).** In `RESULT.md` §4 GR-BD, replace `Since FVB is not shown to imply W4>s, NR, IP or IL, and none of those was tested by a countermodel, the reading rests on the plan's named tests (FI∞, W4).` with:

```
`bd2` also satisfies W4>s and NR, since `Γ_{n+4} = Γ_n` for `n ≥ 1` and `Γ_4` is the identity, so every non-permutation `Γ_s` is followed by `Γ_{4k} = I` (paper, from the kernel facts). Both maps carry invariant laws of product form `ν ⊗ ρ` with `ν` uniform, on `B × {0}` and on `B × {0, 1}`, so IL and IP hold for some law. For the lemma's uniform prior, IL and IP coincide with G, as W1 and W2s do.
```

After Fix 1 is applied, I record `layer0-b ACCEPT`. If the writer declines it, I record `layer0-b REJECT`, with this missing part: "(iv): the doubly stochastic marginal exclusion (R3-DS) is not disclosed as a lost falsifier".

## 6. Second check, head `77e653ff1d9b36fd85ed2cd425da1972fa570120`

**Fixes.** I compared `4678b93c..77e653ff` word by word. It is one commit and changes four files.

- Fixes 1–5 carry my exact text, at the anchors I gave.
- The only `rows.tsv` change is the layer field of line 101 (Fix 2b).
- `comp/review_result.tsv` and `comp/controls_u.tsv` are byte-identical to the files I supplied.
- The three updated SHA-256 lines in RESULT §1 (`controls_u.tsv`, `rows.tsv`, `review_result.tsv`) match the committed blobs, and so do the other eleven.
- Nothing else changed.

**`layer0-b`: ACCEPT.** I checked the fixed RESULT §5(b) against REV-IV `PLAN.md` §9(b) as frozen, plan §4's pass conditions, and the owner's clarification (#914 comment 7484392683): a pure removal takes the full accounting of changes in empirical content, and every lost falsifier is disclosed.

- **(i)** No row is U.
- **(ii)** Each B and C row's hypothesis is listed with its count, and the counts are verified against `rows.tsv`:
  - B: 42 rows, 14 of them with source (xiii);
  - C: 28 rows, across the fifteen hypotheses of the table.
- **(iii)** The newly admissible observations are listed: P1, the M14 targets, and those that come in through the three rows (GR-BD and MX-sel; none through RIGID).
- **(iv)** The accounting is made under both readings.
  - Under the representation-choice reading, no falsifier is lost.
  - Under the commitment reading, every lost falsifier I found is disclosed:
    - P1;
    - the eventually periodic, non-periodic families;
    - the R3-DS doubly stochastic exclusion (Fix 1);
    - the unconditional (viii) non-selection clause;
    - GR bound (b) without FVB.
  - No other B or C row with an observable conclusion adds an item. Recurrence-scale P-indivisibility and CP-indivisibility have no finite-window test. The remaining rows are statements about the representation, or rows whose G is supplied by (xiii).
- **(v)** It does not apply, because the candidate is a pure removal. P2a and P2b are reported as candidates only and are not counted, as the frozen text requires.
- The accounting is not described as a new prediction.
