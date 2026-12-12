# REV-IV (#1741) result review

**Reviewer.** Fresh result reviewer (plan §12, owner ruling 3). I am an author of neither REV-DEP nor REV-IV. I did not check the REV-DEP premises: the 26 U rows that wait on the premise review stay U, and their classes follow the premise reviewer's file `[local path redacted]`, which I read but did not redo.

**Object.** Branch `research/rev-iv-1741-20261207` at `728e5eba956875320ed2a86bcc53c7ae507777d6`, executing the frozen `PLAN.md`. The plan is byte-identical to its freeze commit `2c5dcd736`. Manuscript text base: `3bc7a92607d793196d4be94d2a38f09d34bff0d4`.

**Verdict: REVISE.** T5 fails. Four of the 72 sampled N assignments are misassigned, and the triggered file re-checks found eight more, one of them a new U row (MX-sel) on a Main root. Under plan §8 a failed control voids any verdict, so the trace has to be corrected and T5 re-run before `rev4_decide.py` can render an outcome. P passes. The Lean target statements match their roles and the rebuild reproduces the recorded output. The decision script needs one logic fix in its WEAKEN branch. The M15 scope question goes to the owner, because the frozen plan does not fix it (§5 below).

## 1. Reproduction

- **Lean.** The rebuild ran in a scratch copy (`rv-reviv`) under `flock lean.lock` from `leanenv`. I compiled REV-FR `ForwardRootedReturn`, REV-MIN `ForwardChannel` and `ForwardOrder`, and REV-OBS `InterventionNecessity` with `lean -R <src> -o`, then `RevIV.lean`. Every run exited 0, and peak resident memory per run was 3.39–3.49 GB. That makes five compiles, plus two earlier invocations that stopped at start-up on a root-directory flag error before elaborating anything. After the path prefix is normalized, `RevIV.out` is byte-identical to the recorded `lean/RevIV.out`: two linter warnings and 22 `#print axioms` lines, each `[propext, Classical.choice, Quot.sound]`. `RevIV.lean` (SHA-256 `654905bf…`) contains no `sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by` or `extern`. I did no Mathlib download, `lake update` or `lake build`.
- **Trace.** `nice -n 10 python3 -I comp/trace_hits.py` reproduces `comp/trace_hits.out` byte for byte (SHA-256 `46575f87…`).
- **Decision script.** `nice -n 10 python3 -I comp/rev4_decide.py` at HEAD exits 0. Its output is identical to `comp/rev4_decide.out` and ends "OUTCOME: not rendered; controls pending … No verdict text is generated."

## 2. T5 result: FAILED

**Sample.** The sample is `nlist[9::10]`, every tenth effective N assignment in file order, 72 of 724, as listed in `comp/rev4_decide.out`. I read all 72 paragraphs at `3bc7a926`. 68 are correct. Four are misassigned:

| Paragraph | Recorded | Correct | Reason |
|-|-|-|-|
| `book/The-Incompleteness-of-Observation-FULL.md#2272@L4934` (chapter mirror `book/ch18-beyond.md#89@L190`) | N-mention | `Mi:R3-PI` | States recurrence-scale P-indivisibility ("Finiteness of S guarantees exact recurrence (φ^N = id)"; with C1 the one-step matrix is a non-permutation under the uniform prior), and also states M13's equivalence: "With a full-support visible prior this indivisibility is equivalent to memory at some order below the recurrence time". This is substantive content of classified rows, not a mention. |
| `book/ch02-substratum.md#17@L36` (and its FULL mirror) | N-mention | `Mi:R3-L3`, with a stronger-mirror finding (§7.3) | "The substratum bijection φ is reversible by Lemma 3 of Chapter 1". Lemma 3 gives bijectivity on the eventual image. Reversibility of the whole carrier holds only under G (R3-L3, B). |
| `papers/Introduction.md#14@L32` | N-mention | `W0:1`, confirmed as a restatement of item (iii), with a cross-document finding (§A.25) | Defines OI as "the physical hypothesis that every physical observer is … only a part … of a larger world that evolves deterministically and reversibly [Main §1.2]". This asserts reversibility of nature. Main §1.2 at `3bc7a926` says the opposite: "reversibility of nature's dynamics is not adopted as a postulate"; "The bijective substratum is a representation choice". |
| `papers/Structure.md#284@L616` | N-obj | `Mi:M4` (unitarity clause, B; equivalently R3-perm) | "OI's own (H_H, ρ_H, U_φ) is a unitary realization". `U_φ` is the update's operator, which is unitary only under G. The N-obj reason ("an object other than the update") does not hold. |

**Triggered re-checks.** By T5's rule, every N assignment in these files goes to re-check: `papers/Main.md` (on the referral), the FULL file, `book/ch18-beyond.md`, `book/ch02-substratum.md`, `papers/Introduction.md` and `papers/Structure.md`. FULL paragraphs take the assignment of their chapter mirror, so re-checking FULL means re-checking the N assignments of every book file that FULL mirrors.

**Re-checks done.** I re-checked all N assignments in `papers/Introduction.md` (9), `book/ch02-substratum.md` (14) and `book/ch18-beyond.md` (9). I also re-checked all 23 N assignments of `papers/Main.md`, which T5 did not require. That was to settle `Main.md#200@L473`, whose N-ham code I first doubted; in context, after #198, it is a Hamiltonian comparison. On the premise reviewer's referral I re-read `Main.md#178@L382`, and it is misassigned (below). Main is therefore a triggered file too. Its re-check is complete: the other 22 Main N assignments are correct. The re-checks found eight more misassignments:

| Paragraph | Recorded | Correct |
|-|-|-|
| `papers/Introduction.md#15@L34` | N-mention | `Mi:M15`. It offers observed near-unitarity as the motivation of the reversible rule, so it is a support claim and its class is O. |
| `papers/Introduction.md#25@L56` | N-obj | `Mi:R3-SDQ` (states S ⇔ D ⇔ Q_fb) |
| `papers/Introduction.md#51@L113` | N-mention | `Mi:R3-CP` (CP-indivisibility "for the quantum description of a reversible world") |
| `papers/Introduction.md#82@L179` | N-mention | `Mi:SM-prep`; it also states SM-ready ("a reversible update moves readiness … and creates none") |
| `book/ch18-beyond.md#79@L166` | N-mention | `Mi:R3-PI` ("Finiteness … guarantees exact recurrence … which, together with a non-permutation rooted map, produces P-indivisibility") |
| `book/ch02-substratum.md#18@L38` | N-mention | `W0:4`, confirmed as a restatement of the book's (A2): "It is a closed permutation that cycles through its states" |
| `papers/Main.md#178@L382` (§3.3, Remark (selection of the identification)) | N-obj | `S:MX-sel`, a new row. The bijections β and `G_rel` are of other objects, but the argument uses `βφ` as a further identification of the same shape, and that is a bijection S → ∏S_i only if φ is bijective. The non-selection conclusion, which ledger item (viii) cites, therefore consumes G; it is not a non-use. |

**Still to re-check.** These are not done: `papers/Structure.md` (84 N) and the N assignments of every book chapter, appendix and glossary paragraph that FULL mirrors (FULL has 203 effective N). A writer reassignment followed by a reviewer re-check is required (fix 2).

## 3. P result: green

I found no contradicted predecessor verdict and no contradicted Main statement.

- **REV-III carried rows.** The classes are as carried. `rr` strengthens REV-III's open item for `rootedMap_periodic`, "sharpness open at FI∞". `rr` satisfies W4 and FI∞. Its Γ_t = rrP for t ≥ 2 is a non-permutation, and `rr_not_indivisible` holds, so `fwd_pIndivisible_of_return_nonperm` rules out periodicity. This is a strengthening, not a contradiction, and a change to R3-per may be made only through a stated kernel line (plan §9(c4)).
- **REV-MIN, REV-OBS, REV-RED.** These are cited, not restated. The REV-IV classes (I1 and I2 at W4>s, M2 at W4 or one-step double stochasticity, M13) are consistent with them.
- **REV-DEP H12-2.** "The bound s ≤ L−1 needs periodicity" is consistent with `keq_*`: the bound is s < n with n the return or indivisibility horizon.
- **Main §2.3 (Main.md around L139–L143).** The three-way equivalence on the representative is consistent with `keq_*` and with my enumeration below.

The `papers/Introduction.md#14` discrepancy is a companion paper contradicting Main, not REV-IV contradicting Main. It is therefore not a P stop, but it is a §A.25 finding for the owner and for any propagation unit.

## 4. Class findings

1. **Group V and VI monomial-class B rows.** The six Group V rows, plus `VI-readWriteOperator_supplied`, `VI-bijectiveOperator_monomial` and I4, are confirmed **B**. Their rationale is imprecise, though. `SubstratumInterface.bijectiveOperator` is documented as "the observable operator of a bijective intervention (autonomous evolution or a selectable permutation of the finite states, A2)". The class carries G only through its autonomous-evolution clause: the update's operator is monomial exactly when the update is bijective. Selectable permutations are bijective by stipulation. Fix 6.
2. **Group VI rows classed D from reading kernel proofs.** Confirmed for `HiddenMemory.*` and `C3Necessity.*`. Those proofs use `R.step` only as a function (`R.step (x, h)` and `R.step^[j+1]`). The law `w` is arbitrary, and `capacity_floor_of_fun` is general in the readout. The other D rows read as recorded (symmetry groups, operator repertoire, matrix algebra, non-implications). Main's "staged completions" clause (plan §6.4) is not addressed by this reading, and stays a paper premise.
3. **Group VI C rows `c4r_of_rooted_identity_return_of_overlap` and `pIndivisible_of_…`.** C at W4>s is correct: the return is a stated hypothesis. Both originals are one-line uses of `RecurrenceHorizon` lemmas that hold for any row-stochastic family, so the forward reading is immediate. Control (S) as implemented checks only the routed predicates; the note should say so (fix 6).
4. **W0 candidates in `papers/Structure.md`.** Confirmed as restatements of (A2), W0 member 4: `#63@L136` (the list "(A2) Determinism (bijection)"), `#127@L274` (heading) and `#128@L276` ("φ is a deterministic bijection"). **Rejected:** `#120@L260`. Besides restating A2, it states that "the reconstruction's uniqueness holds within that class", which is the scope of Substratum Theorem 23. It also offers "empirical motivation — E1–E4" for the conditions. Under plan §5 a passage that states a consequence or offers support is not circular. Assign it `Mi:M15` for the support claim, and record the Theorem 23 class restriction as a B scope statement.
5. **M2, return clause.** The `nonG` column holds `REV-MIN:m3_facts`. That is a countermodel (full support, FI∞, P-divisible, ¬W4), not a model satisfying W4 and not G. Fix 3.
6. **M13 (§A.34).** Main §2.3 states a three-way equivalence: a readback gap below L, a non-permutation Γ_s for some 0 < s < L, and failure of P-divisibility on {0..L}. Only gap ⇔ indivisible is split. The missing directions are classed below and in fix 4:
   - (gap ⇒ non-permutation) is D: `keq_nonperm_of_gap`.
   - (indivisible ⇒ non-permutation) is D: `keq_gap_of_indivisible` followed by `keq_nonperm_of_gap`.
   - (non-permutation ⇒ indivisible) is C at W4>s, as R3-PI.
   - (non-permutation ⇒ gap) is C at W4>s: `fwd_pIndivisible_of_return_nonperm` followed by `keq_gap_of_indivisible`.

   The exact enumeration below finds 14,994 maps on |V| = 2, |H| = 3 with a non-permutation Γ_s and no gap at any order up to 8. So the last direction fails without a return. Its sharpness is exhaustive-finite, not kernel.
7a. **New row MX-sel (Main §3.3 Remark, selection of the identification).** The Remark's proof uses `βφ` as an identification, so it needs φ bijective. G is sufficient, by the Remark's own paper argument. Nothing shows G is needed. There is no countermodel at a weaker menu condition, and no proof that the Remark's hypotheses entail G other than through item (iii) itself. A non-injective φ might admit a substitute identification, for example on the eventual image. So need = G is not established, and the row is **U**, provisionally B. A U row blocks RETIRE and WEAKEN under §8 until a witness classes it (fix 12).
7. **Prior scope of the sharpness countermodels (§A.31).** `rr`, the witness for `kc4_countermodel` and `keq_countermodel`, has a hidden prior supported on 2 of its 16 hidden states. I ran an exact exhaustive search on the REV-III population (|V| = 2, |H| ≤ 3, uniform hidden and visible priors, horizons up to 8). It found no counterexample to `keq_gap_of_indivisible`, `keq_indivisible_of_gap_return`, `kw_influence_of_full_support_w4` or Main's three-way equivalence on bijections. It also found no model with a gap and some return (W4 at any n) that is P-divisible within 8. So "W4 is insufficient" is shown only for a hidden prior without full support. Under Main's uniform hidden prior (item (iv)), whether W4 suffices for the M13 converse, and whether W4 ∧ FI∞ suffices for I1 and I2, is open. The classes stay C; the sharpness statements need their prior scope (fix 5). The search used a one-off script in my scratch directory; it is not part of the record.
8. **Pressure test of D and C rows on Main roots.** Each D or C row on a Main root carries a kernel sufficiency witness: M2, M5, M12 finite-horizon, M13, M14 (REV-FR), I1 and I2. The enumeration in item 7 found no counterexample to any of them. The favourable readings that remain unchecked are the U rows awaiting the premise review.
9. **Lean statements against roles.**
   - **(S).** `fwdRouted*_toForward` hold by `Iff.rfl`, so the forward predicates are the originals clause for clause.
   - **`fwd_*` ladder.** Matches W4>s. The W2s route goes through `forwardRootedMap_mem_PPer`.
   - **`kc4_countermodel`.** Both predicates hold, at K = 4 and K = 3. W4 holds at n = 1 ≤ s = 2, FI∞ holds on the support, and the realization is P-divisible at every horizon (Γ = 1, 1, rrP, rrP, …).
   - **`keq_gap_of_indivisible` (indivisible ⇒ gap).** Correct; it needs only the full-support visible prior. `Gap` matches Main's definition: "two positive-probability histories with a common endpoint and different next-step laws, equivalently M_k > 0".
   - **`keq_nonperm_of_gap` and `keq_indivisible_of_gap_return` (gap ⇒ non-permutation; with a return after k, gap ⇒ indivisible).** Correct.
   - **`kw_influence_of_full_support_w4`, `kw_influence_of_ds`.** Correct. The swap with prior δ₀ shows full support is needed. The collapse shows that W4 or double stochasticity is needed.
   - **`p1_six_fiInfty_w4`.** Correct.
   - **`wt_bijective`.** Correct. Its involutivity hypothesis is unused; the theorem holds without it.

## 5. M15 and MT-rung6

**The frozen plan does not fix the reading. The question goes to the owner.**

- Plan §4 (class O) fixes the decision procedure. A row "forces X" only if a reviewed derivation, or a kernel or exact result, shows the cited observations inconsistent with every substratum satisfying the next weaker menu condition, "under the scope of the observation (carrier, experiment family, prior and instrument identification)". Otherwise it "forces nothing beyond Y", with Y the strongest condition so shown.
- Plan §6.3 gives REV-OBS and REV-RED only as an upper bound: observation "forces at most FI∞ ∧ W4".
- Plan §9(b) and ruling 2 fix the reading of item (iii) as a representation choice. They also fix the conditions under which P1 discriminates: item (iv)'s uniform prior and a fixed identification of instruments. They do not fix the scope of the cited observational input ("observed near-unitarity"; Liouville, the information paradox and no-hiding; the matter-wave frontier).
- §14 adds nothing on this.

Applying §4's fallback ("so shown") itself requires deciding whether REV-OBS §5.3's forcing has been shown for the cited observations' scope. That is the open question, so the plan does not settle it, and I do not choose a reading.

For the owner's ruling, the record should state three facts:

- (a) Main §1.2 at `3bc7a926` states a scope for its own observational exclusion. It fixes the uniform prior and orders "the observer can realize", including steps interleaved with visible permutations, and says that agreement "does not establish injectivity". It does not fix precision, the set of horizons, or the scope of the near-unitarity sentence itself.
- (b) The FI∞ ∧ W4 forcing of REV-OBS §5.3 needs exact agreement at every horizon. No finite set of observations supplies that.
- (c) The record's own sentence "the cited text does not fix it" (RESULT §5) is accurate only after (a) is taken into account.

MT-rung6 inherits the same question.

## 6. Controls and decision script

- **Pending controls.** The script renders no verdict while T5 or P is pending. I checked this on overlay copies of the reviewer files, without writing to git:
  - T5 input absent: "not rendered".
  - P input absent: "not rendered".
  - One T5 entry MISASSIGNED: "void".
  - All inputs present: RETIRE, or WEAKEN under a non-G0 scope.
- **Compared with plan §8**, KEEP, INCOMPLETE and RETIRE are implemented correctly. U rows do not block KEEP but do block the other outcomes, as the plan requires. **The WEAKEN branch does not match §8:**
  - (i) It never computes X from the A_X rows. An A_X row with need W1 and G0 scopes prints "X = G0".
  - (ii) It does not select the strongest X.
  - (iii) It does not distinguish a strict logical weakening (G ⇒ X with a stated witness, which takes the §9(b) accounting) from a global X not implied by G. The latter needs a qualifying P2 candidate, and without one the outcome is INCOMPLETE. The script renders WEAKEN for any non-G0 string.
- **T5 file re-check.** The script does not implement T5's file-wide re-check: one MISASSIGNED voids the verdict, but nothing records the follow-up re-check. Fix 7 corrects both.

## 7. Overclaims and §A.42 item 8

- **Witness scope.** RESULT §2 and §8 state that `rr` shows "W4 and FI∞ together do not" suffice, with no prior scope. See class finding 7.
- **Necessity wording.** "The converse needs a return after the gap order" (RESULT §2) is necessity wording for a sufficiency result plus one countermodel.
- **Conditions left out.** In RECOMMENDATION §3, the WEAKEN bullet omits the "no U row, T1–T5, Layer-0" conditions that the RETIRE bullet states, and it names no witness for G ⇒ FI∞ ∧ W4.
- **Representation-choice clause.** RESULT §7(b) "(iii) excludes no observation as a representation choice" is acceptable under plan §9(b) and ruling 2.
- **§A.42 item 8.** RESULT §10 is correct. REV-DEP `6555041d` and kernel `4a2c1d9b` are ancestors of `3bc7a926`. The five predecessor records and REV-III are correctly marked as gaps that close only by landing. #1741 comment 7484424658 (the frozen text, cited in commit `2c5dcd736`) and 7484850186 (the freeze record) are both correct, and consistent.

## 8. Fixes

1. **`comp/trace_assign.tsv`: replace these lines** (columns: paragraph, assignment, effective, mirror-of):
   - `book/ch02-substratum.md#17@L36	N-mention	N-mention	-` → `book/ch02-substratum.md#17@L36	Mi:R3-L3	Mi:R3-L3	-`
   - `book/ch02-substratum.md#18@L38	N-mention	N-mention	-` → `book/ch02-substratum.md#18@L38	W0:4	W0:4	-`
   - `book/ch18-beyond.md#79@L166	N-mention	N-mention	-` → `book/ch18-beyond.md#79@L166	Mi:R3-PI	Mi:R3-PI	-`
   - `book/ch18-beyond.md#89@L190	N-mention	N-mention	-` → `book/ch18-beyond.md#89@L190	Mi:R3-PI	Mi:R3-PI	-`
   - `papers/Introduction.md#14@L32	N-mention	N-mention	-` → `papers/Introduction.md#14@L32	W0:1	W0:1	-`
   - `papers/Introduction.md#15@L34	N-mention	N-mention	-` → `papers/Introduction.md#15@L34	Mi:M15	Mi:M15	-`
   - `papers/Introduction.md#25@L56	N-obj	N-obj	-` → `papers/Introduction.md#25@L56	Mi:R3-SDQ	Mi:R3-SDQ	-`
   - `papers/Introduction.md#51@L113	N-mention	N-mention	-` → `papers/Introduction.md#51@L113	Mi:R3-CP	Mi:R3-CP	-`
   - `papers/Introduction.md#82@L179	N-mention	N-mention	-` → `papers/Introduction.md#82@L179	Mi:SM-prep	Mi:SM-prep	-`
   - `papers/Structure.md#284@L616	N-obj	N-obj	-` → `papers/Structure.md#284@L616	Mi:M4	Mi:M4	-`
   - `papers/Structure.md#120@L260	W0:4	W0:4	-` → `papers/Structure.md#120@L260	Mi:M15	Mi:M15	-`

   The two FULL mirrors follow through the mirror column. Check each existing line's exact text before replacing it.

   **Add to TRACE.md §3** after the W0 table: "Reviewer decision on the W0 candidates: `papers/Structure.md#63@L136`, `#127@L274` and `#128@L276` confirmed as restatements of (A2) (member 4); `#120@L260` rejected (it states the class restriction of Substratum Theorem 23 and offers E1–E4 as empirical motivation) and assigned `Mi:M15`. `papers/Introduction.md#14@L32` and `book/ch02-substratum.md#18@L38` confirmed as restatements of members 1 and 4."

   **Add a TRACE.md §5 finding:** "`papers/Introduction.md#14@L32` asserts reversibility of nature in the statement of the OI hypothesis, citing Main §1.2, while Main §1.2 at `3bc7a926` states that reversibility of nature's dynamics is not adopted as a postulate (§A.25 cross-document finding, reported to the owner). `book/ch02-substratum.md#17@L36` attributes reversibility of the whole carrier to Lemma 3, which gives bijectivity on the eventual image only (stronger mirror of R3-L3)."
2. **Complete T5.** The writer re-reads and reassigns every N assignment in `papers/Structure.md` and in every book file that FULL mirrors. The result reviewer then re-checks every N assignment in the five triggered files, and `comp/review_T5.tsv` records each check.
3. **`comp/rows.tsv`, line 45: replace**
   `M2	III	return clause (P-indivisibility)	C	W4	REV-MIN:fwd_pIndivisible_of_return_nonperm	REV-MIN:m3_facts	-	-	kernel	-	-	as R3-PI`
   **with**
   `M2	III	return clause (P-indivisibility)	C	W4	REV-MIN:fwd_pIndivisible_of_return_nonperm	REV-III:k0_lemma3_literal_countermodel	REV-MIN:m3_facts	-	kernel	-	-	as R3-PI; m3 (full support, FI-inf, not W4) is P-divisible`
4. **`comp/rows.tsv`: add after line 60:**
   ```
   M13	III	gap at k => non-permutation Gamma_s, 1 <= s <= k	D	-	-	-	-	RevIV:keq_nonperm_of_gap	kernel	-	-	any update
   M13	III	indivisible within n => non-permutation Gamma_s, s < n	D	-	-	-	-	RevIV:keq_gap_of_indivisible,RevIV:keq_nonperm_of_gap	kernel	-	-	full-support visible prior; any update
   M13	III	non-permutation Gamma_s => indivisible	C	W4>s (a return after s)	REV-MIN:fwd_pIndivisible_of_return_nonperm	REV-FR:c3_support_return_not_bijective,RevIV:fwd_return_after_of_W2s	-	-	kernel	-	-	as R3-PI
   M13	III	non-permutation Gamma_s => gap below n	C	W4>s (a return after s)	REV-MIN:fwd_pIndivisible_of_return_nonperm,RevIV:keq_gap_of_indivisible	REV-FR:c3_support_return_not_bijective,RevIV:fwd_return_after_of_W2s	-	-	kernel	-	-	full-support visible prior; without a return the direction fails (exhaustive: 14,994 maps on |V| = 2, |H| = 3 with a non-permutation Gamma_s and no gap at any order <= 8); kernel sharpness open
   ```
5. **Prior scope.**
   - **RESULT §2, replace** "The converse needs a return after the gap order, and `rr` shows it fails without one." **with** "A return after the gap order suffices for the converse, and `rr`, whose hidden prior is not of full support, shows that the converse can fail with a return only before the gap order. Under a full-support hidden prior no such countermodel is known; the exhaustive search of the review (|V| = 2, |H| ≤ 3, uniform priors, horizons up to 8) found none."
   - **RESULT §8, replace** "and the kernel countermodel `rr` shows that W4 and FI∞ together do not." **with** "and the kernel countermodel `rr` shows that W4 and FI∞ together do not, for a hidden prior that is not of full support; under the uniform hidden prior their sufficiency is open."
   - **rows.tsv I1 and I2 notes:** append "; rr's hidden prior is not of full support".
6. **Notes.**
   - **RESULT §4 Group V, replace** "since the class of monomial operators is identified with the substratum's interventions and that identification carries G, while the kernel statements hold of monomial operators" **with** "since the class contains the operator of the autonomous update (`bijectiveOperator`: 'autonomous evolution or a selectable permutation … A2'), which is monomial exactly when the update is bijective; the selectable permutations are bijective by stipulation; the kernel statements hold of monomial operators".
   - **rows.tsv:** apply the same replacement to the notes of the eight Group V and VI monomial rows.
   - **rows.tsv:** add to the notes of `VI-c4r_of_rooted_identity_return_of_overlap` and `VI-pIndivisible_of_rooted_identity_return_of_overlap`: "; the original is a one-line use of a RecurrenceHorizon lemma over any row-stochastic family; control (S) as checked covers the routed predicates only".
7. **`comp/rev4_decide.py`, WEAKEN branch.** Replace
   ```python
           elif cnt('A_X') or any(v not in ('G0', 'none') for v in forced.values()):
               say('OUTCOME: RECOMMEND-WEAKEN-TO-X with X = ' + ', '.join(sorted(set(forced.values()))))
   ```
   with
   ```python
           elif cnt('A_X') or any(v not in ('G0', 'none') for v in forced.values()):
               xs = sorted({r['need'] for r in rows if r['class'] == 'A_X'} |
                           {v for v in forced.values() if v not in ('G0', 'none')})
               x = revres.get('weaken-X')
               if x not in xs:
                   say('OUTCOME: INCOMPLETE (strongest X among ' + ', '.join(xs) + ' not fixed by review)')
               elif revres.get('weaken-G-implies-X') == 'ACCEPT':
                   say(f'OUTCOME: RECOMMEND-WEAKEN-TO-X with X = {x} (strict logical weakening of (iii); '
                       'Layer-0 (b) is the empirical-content accounting)')
               elif revres.get('weaken-P2') == 'ACCEPT':
                   say(f'OUTCOME: RECOMMEND-WEAKEN-TO-X with X = {x} (independent condition; qualifying P2 recorded)')
               else:
                   say(f'OUTCOME: INCOMPLETE (X = {x} not shown implied by G and no qualifying P2 candidate)')
   ```
   and add to the docstring's `review_result.tsv` items: `weaken-X=<condition>, weaken-G-implies-X (ACCEPT with its witness), weaken-P2`.

   **T5 file-wide re-check.** After `bad5 = …`, add:
   ```python
           rechk = [l.split('\t')[1] for l in t5.split('\n') if l.startswith('recheck\t')]
           ok5 = {l.split('\t')[0] for l in t5.split('\n') if l.endswith('\tOK')}
           bad5 += [p for p in nlist if p.split('#')[0] in rechk and p not in ok5]
   ```
   Here `review_T5.tsv` lines `recheck<TAB><file>` name the files sent to re-check.

   These are changes to a record script, not to the frozen plan. They implement §8 as written.
8. **RECOMMENDATION §3, replace** "if instead the scope fixed makes M15 force FI∞ ∧ W4: RECOMMEND-WEAKEN-TO-(FI∞ ∧ W4), a strict logical weakening of (iii) (G ⇒ FI∞ ∧ W4), with the empirical-content accounting of plan §9(b) and no new-prediction requirement;" **with** "if instead no row is A, no row is U, T1–T5 hold, and the scope fixed makes M15 force FI∞ ∧ W4 and nothing stronger: RECOMMEND-WEAKEN-TO-(FI∞ ∧ W4), if Layer-0 (a)–(c) pass, a strict logical weakening of (iii) (G ⇒ W2s, REV-MIN `returnsOnSupport_of_bijective`; W2s ⇒ FI∞ and W2s ⇒ W4, `fiInfty_of_returnsOnSupport` and `w4_of_returnsOnSupport`), with the empirical-content accounting of plan §9(b) and no new-prediction requirement;"
9. **RESULT §5, add after the third bullet:** "Main §1.2 at `3bc7a926` fixes, for its own observational exclusion, the uniform prior and the experiment family of realizable orders, steps interleaved with visible permutations included, and states that agreement with a bijective description does not establish injectivity; it does not fix precision, the set of horizons, or the scope of 'observed near-unitarity'. The forcing of FI∞ ∧ W4 in the first reading needs exact agreement at every horizon. The frozen plan (§4, §6.3, §9(b), §14) fixes the decision procedure for class O but not this scope; the result review found that it does not decide between the readings, and the scope is put to the owner."
10. **RESULT §3, after the review: replace the P row** with `| P | green: no predecessor verdict and no Main statement contradicted (result review) |`, and **the T5 row** with `| T5 | failed at the first sample (4 of 72 misassigned); re-run after fixes 1–2 |`.
11. **RESULT §8, add:** "**NEW (cross-document).** `papers/Introduction.md` states the OI hypothesis with a reversibly evolving world, citing Main §1.2, which states that reversibility of nature's dynamics is not adopted; reported to the owner for a §A.25 propagation decision (no edit made here)."
12. **MX-sel.**
   - **`comp/trace_assign.tsv`: replace** `papers/Main.md#178@L382	N-obj	N-obj	-` **with** `papers/Main.md#178@L382	S:MX-sel	S:MX-sel	-`.
   - **`comp/rows.tsv`: add** `MX-sel	IV-S	-	U	-	-	-	-	-	reading	-	witness	Main 3.3 Remark (selection of the identification): the proof uses beta∘phi as an identification, which needs phi bijective; G sufficient (paper); need = G not established (no countermodel at a weaker condition); provisional B; consumer: ledger item (viii)`.
   - **TRACE.md §2:** "23 new rows" becomes "24 new rows", with MX-sel added to the Main list.
   - **RESULT.md §4 Group IV:** add "U: MX-sel (Main §3.3 Remark, selection of the identification; G sufficient, need not established)".
   - **RESULT §6 item 1 and RECOMMENDATION §2:** add MX-sel to the U rows that need a witness.
13. **U-row count.** rows.tsv has 26 U rows pending premise review, because M11 has two. **RESULT.md §6 item 1, replace** "27 U rows: 25 wait for the premise review" **with** "27 U rows: 26 wait for the premise review". With fix 12 this becomes "28 U rows: 26 wait for the premise review of the REV-DEP derivations they use (M3, M4 no-gap clause, M6–M10, M11 (two rows), M12, GR-R25 and the 15 DEP rows); GR-BD and MX-sel need a sufficiency or need witness".
14. **M4 premise.** The M4 no-gap clause rests on REV-DEP R19b's side claim, not on R19a. Make three replacements:
   - **`comp/rows.tsv` line 47:** `premise:R19a	provisional D: f^(n+L) = f^n for every finite map` → `premise:R19b	provisional D: f^(n+L) = f^n for every finite map`.
   - **RESULT.md line 108:** `| M4, no-gap clause | U | premise REV-DEP R19a | provisional D |` → `| M4, no-gap clause | U | premise REV-DEP R19b (side claim) | provisional D |`.
   - **RECOMMENDATION.md §2:** `M4 no-gap clause (R19a)` → `M4 no-gap clause (R19b side claim)`.

   The premise reviewer validates R19b only in a narrowed scope (eventual image, or an invariant law). The class should follow that review.

***

# Second result review (record head `0c0530a4f7ddee972fb9399925586b3bf93c0281`, text base `3bc7a926`)

**Reviewer.** The same result reviewer, an author of neither REV-DEP nor REV-IV. **Scope.** The four items set after the owner's rulings at #914 comment 7487438236: a fresh T5 sample with the file-wide re-check, the corrected classes, the corrected decision script, and RESULT §12. Nothing was written to git or GitHub. Python ran under `nice -n 10`; free disk stayed near 1.9 GB. No Lean was run, since no item needed it.

## Verdict: REVISE

T5 fails again. 1 of the 69 sampled N assignments is misassigned, and the file re-checks found 6 more, so 7 entries in all. Under the corrected script a MISASSIGNED line voids the verdict. The corrected classes are acceptable, with two minor label fixes. The decision rule in `decide` matches plan §8 and the owner's ruling. The T5 control in the script, though, cannot reach green after a correction, because it recomputes the sample from the current trace. Fix 2S gives the replacement code. RESULT §12 preserves the first sample's failure accurately.

## 1. T5

**Sample.** The offset, k = 4 (`nlist[4::10]`), was fixed before any row was read. The sample has 69 of the 685 effective N assignments at `0c0530a4` and is disjoint from the first sample, `nlist[9::10]`.
- Each paragraph was read in full at `3bc7a926`.
- The 19 FULL paragraphs in the sample are text-identical to their chapter mirrors and carry the same assignment.
- **Result.** 68 assignments are correct and 1 is misassigned:
  - `papers/GR.md#134@L281`, assigned N-obj, should be `Mi:R3-xiii`. Its hits name two objects. "Injective unital *-homomorphisms" is an object other than the update. But the paragraph also states that "the reversible finite-range substratum update extends uniquely to an isometric *-automorphism" and cites `heisQ_mul`, `norm_heisQ` and `heis_iterate_emb`, which `comp/census_map.tsv` maps to R3-xiii.

**File re-checks.** By T5's rule the misassignment sends every N assignment in `papers/GR.md` (33) to re-check. The script also needs reviewer OK lines for the files the first sample sent to re-check.
- **GR, Structure and the FULL-mirrored book files.** I read every N assignment in these files: 33 in GR, 73 in Structure, and 175 in the FULL-mirrored book files other than ch02 and ch18.
- **Earlier re-checks.** Main (22), Introduction (4), ch02 (11) and ch18 (6) were re-checked in the first result review, and their N assignments are unchanged since then (checked against the `728e5eba` trace).
- **FULL.** All 192 FULL N paragraphs are text-identical to their chapter mirrors and carry the same code.

The re-checks found 6 more misassignments:

| Paragraph | Assigned | Should be | Reason |
|-|-|-|-|
| `papers/GR.md#135@L284` | N-obj | `Mi:R3-xiii` | intertwines the substratum-induced automorphisms (`canon_dyn`, `systemEquiv_dyn`, both mapped to R3-xiii) |
| `papers/GR.md#138@L290` | N-obj | `Mi:R3-xiii` | "induced by no reversible finite-range substratum bijection" (`phaseQ_ne_heisQ`, mapped to R3-xiii) |
| `papers/GR.md#36@L84` | N-mention | `Mi:M12` | `U_φ = e^{-iΩ}`, the update's permutation unitary, has no unique logarithm; the same content as `Main.md#133@L286`, which is `Mi:M12` |
| `papers/Structure.md#494@L1081` | N-mention | `Mi:R3-SDQ`, stronger mirror | "OI constructs an exact fixed-basis quantum representation starting from a classical reversible substratum"; R3-SDQ is class D |
| `book/ch01-observation.md#123@L275` | N-mention | `Mi:R3-PI`, stronger mirror | lists "bijective dynamics on the full state" as one of the modifications that "close the gap" to the revival; R3-PI is C at W4 |
| `book/The-Incompleteness-of-Observation-FULL.md#283@L608` | N-mention | `Mi:R3-PI` | FULL mirror of ch01#123 |

**Borderline, recorded OK.**
- `Structure.md#500@L1093` and `#518@L1129` say "explicit unitary realization in OI". A unitary realization exists for any channel (Stinespring), so the statement holds without G.
- `appendix-a-prediction-status.md#23@L48` lists "deterministic bijection structure" as a Layer 0 "prediction" with "foundational evidential weight". That is a status overstatement for a posit and an edit target under §9, but nothing is derived from it.
- The matrix-model "A2 fails" comparisons in Structure §6 and §13 (N-lit) use A2 as a membership criterion and do not need G to hold. The DEP-R23 row already records the Structure §6.2 sentence as an edit target, and the other sentences of that family go with it.

**T5 verdict: FAIL.**
- **Sample:** 1 misassignment in 69.
- **Re-check:** 6 more misassignments in 509 re-checked N assignments (FULL paragraphs counted through their mirrors).
- **Paragraphs checked:** 361 recorded directly in `review_T5.tsv`. Of these, 354 are OK and 7 MISASSIGNED; the 7 are the 6 paragraphs, plus the FULL mirror of ch01#123.
- **No new trigger.** Every file with a misassignment is GR (now in the re-check set) or a file already in it.

**Record.** The file is `[local path redacted]`, in the script's format: `offset<TAB>4`, `recheck<TAB>papers/GR.md`, then `paragraph<TAB>OK|MISASSIGNED`, with the reason in a third column for each MISASSIGNED line. Run through `rev4_decide.t5_status`, it returns `failed`.

## 2. Classes (258 → 264 rows)

The +6 is 7 new rows (M7 ×2, M13 ×4, MX-sel) less the single M7 U row they replace. 151 witness references are checked; every cited premise is VALIDATED or VALIDATED-NARROWER in `review_premise.tsv`, and I did not redo the premise review.

**Moves to D.** These are M3, M4 (no-gap clause), M6, M9, GR-R25, DEP-H1, H11″, R21, R23, R24-GLUE, R30, R31, R32, and the two new M13 directions toward non-permutation `Γ_s`.
- **Confirmed.** Each D rests on a validated premise or a RevIV kernel witness, and each note states the reading (forward-only use, bijection only in the conclusion, or a definitional check).
- **M4.** It cites R19b, and the narrowed scope (eventual image or invariant law) is stated, as fix 14 asked.

**Moves to B.** M10, M11 (H10) and DEP-H11.
- **Confirmed.** In each, G follows from the row's own hypothesis: the (xiii) form with its explicit inverse; global information preservation on a finite carrier, by pigeonhole; every state of a finite carrier returning.
- **Effect.** None has a consumer that makes it A.

**Moves to C.** M7 (maximal form, W1), M8 (FI∞ + NR), M11 (H9, W1), M12 (all integer times, W2s), DEP-H11′ (W2s), DEP-H12-4 (NR), DEP-R24-HIST (IL), DEP-H8 (W5), DEP-R20a (W5), and the M13 directions from non-permutation `Γ_s` (W4>s).
- **Confirmed** as C with sharpness open. Each has a sufficiency witness and a model with X and not G: c3, or the H9 map.
- **Paper-level support.** The NR property of c3 (M8, DEP-H12-4) and its invariant law (DEP-R24-HIST) are paper statements, and the notes say so.
- **M13.** The exhaustive count without a return (14,994 maps) reproduces the first review's search.
- **Label fix (fix 3S).** DEP-H8 and DEP-R20a use C with X = W5, but their notes say G is "neither necessary nor sufficient" for W5. W5 is therefore not a weaker condition than G, and C's meaning, "a weaker condition X suffices", does not apply. Neither row has a consumer, so the decision is unaffected.

**Remaining U.** MX-sel, GR-BD and DEP-R24-RIGID are correctly U. In each, G or W1 sufficiency is shown at paper or kernel level, and nothing establishes need = G or a weaker sufficient condition. Each blocks RETIRE and WEAKEN, as RESULT §6 states.

**M15 and MT-rung6.** Class O forcing G0 is correct under reading (b), as the owner ruled.
- The rows cite the ruling with its author and time.
- Reading (a) is kept as a conditional theorem, with its witnesses in the `other` column, and is not promoted to a commitment.

**ch02#106 as W0:4: rejected.**
- **Test.** Plan §5 admits a passage to W0 "exactly when its whole content is the assertion" of bijectivity. A later passage enters only if it restates one of the five members.
- **The paragraph.** Its content is that QM and GR are both emergent and that fundamentality is settled at the level of `(S, φ)`. The clause "a set with a deterministic bijection on it" is an aside, and nothing in the paragraph depends on it.
- **Result.** It does not restate book ch02 (A2). Assign it `N-mention`, and its FULL mirror `#401@L852` likewise (fix 1S).

**Verdict on classes:** ACCEPT WITH FIXES (fix 3S). `review_result.tsv` may record `classes ACCEPT` once fix 3S is applied.

## 3. Decision script

**Reproduction.** I ran `rev4_decide.py` once (exit 0) and `rev4_decide_test.py` once (exit 0, "19 of 19 cases pass"). Both outputs are byte-identical to the recorded `rev4_decide.out` and `rev4_decide_test.out`.

**`decide` against plan §8 and the owner's ruling.** It matches:
- **void / not rendered.** Any failed control voids the verdict; any pending control leaves it unrendered.
- **KEEP.** Some A row, or some O row forcing G. U rows do not block it.
- **INCOMPLETE.** Any U row or any Layer-0 part not passed, each one named.
- **RETIRE.** No A_X row and no O row forcing anything other than G0.
- **WEAKEN.**
  - X is chosen among the A_X needs and the O forcings other than G0.
  - The strongest X is accepted only when it is shown, by checked witnesses or reviewer-accepted implications, to imply every other candidate. Incomparable candidates give INCOMPLETE.
  - G ⇒ X by witnesses gives a strict weakening, with the empirical-content accounting of Layer-0 (b).
  - Otherwise X goes to WEAKEN only with `weaken-P2 ACCEPT`, and to INCOMPLETE with the failure named.

**Tests.** The 19 cases exercise every branch of `decide`:
- void, pending, three KEEP cases, INCOMPLETE for a U row and for Layer-0, RETIRE;
- WEAKEN strict both through an O row and through A_X (where the first review found the bug);
- incomparable conditions, independent X without P2, and independent X with P2.

They also cover six T5 states.

**Defects outside `decide`:**
1. **T5 cannot turn green after a correction (fix 2S).**
   - **Sample drift.** `t5_status` recomputes the sample as `nlist[offset::10]` from the current trace. When the writer corrects an N assignment, `nlist` shifts and the sample becomes a different set. Simulated on this review's file with the 7 corrections applied, 17 of the 68 sample paragraphs come out unchecked.
   - **Recorded misassignments.** A MISASSIGNED line stays a failure after its paragraph is corrected. Removing the line instead would delete the record of the misassignment.
   - **Conflict with the plan.** Plan §7 sends a misassigned file to re-check. It does not make a corrected misassignment a permanent failure.
   - **Fix.** Pin the sample to the commit at which it was drawn, and treat a MISASSIGNED paragraph that is no longer N at the checked commit as corrected, with its file in the re-check set.
2. **P REJECT is treated as pending (fix 4S).** Plan §8 makes a contradicted Main statement a stop, but `P REJECT` falls into "pending".
3. **Conjunctive implications are ignored (fix 5S).** A reviewer-accepted `implies:` item with a conjunction on the left (for example `implies:FI-inf + W4=>NR`) is added as an edge whose key `implies()` never looks up. The error is conservative: INCOMPLETE where WEAKEN may be due.

**Verdict on the script:** ACCEPT WITH FIXES (2S, 4S, 5S, with tests). The owner's item 2 allows implementation corrections that leave the criteria unchanged. Fix 2S implements plan §7's T5 procedure as the owner directed, "continue under T5's preregistered procedure". Whether it falls under item 2 is for the coordinator to confirm.

## 4. RESULT §12

**Confirmed.** It preserves the first sample's result accurately:
- `nlist[9::10]` and 72 sampled, with 68 correct;
- the four misassigned paragraphs with their corrections and findings;
- T5 failed and the verdict was void;
- the triggered files;
- the eight further misassignments from the first review's re-checks, and the Structure#120 rejection.

The writer's re-check table is consistent with the trace diff (39 reassignments since `728e5eba`). Two changes are needed: §12 should gain the second sample's result, and its ch02#106 row should follow fix 1S.

## 5. Fixes (exact text)

**1S. `comp/trace_assign.tsv`** (each line replaced whole):
```
papers/GR.md#36@L84	N-mention	N-mention	-            →  papers/GR.md#36@L84	Mi:M12	Mi:M12	-
papers/GR.md#134@L281	N-obj	N-obj	-                →  papers/GR.md#134@L281	Mi:R3-xiii	Mi:R3-xiii	-
papers/GR.md#135@L284	N-obj	N-obj	-                →  papers/GR.md#135@L284	Mi:R3-xiii	Mi:R3-xiii	-
papers/GR.md#138@L290	N-obj	N-obj	-                →  papers/GR.md#138@L290	Mi:R3-xiii	Mi:R3-xiii	-
papers/Structure.md#494@L1081	N-mention	N-mention	-  →  papers/Structure.md#494@L1081	Mi:R3-SDQ	Mi:R3-SDQ	-
book/ch01-observation.md#123@L275	N-mention	N-mention	-  →  book/ch01-observation.md#123@L275	Mi:R3-PI	Mi:R3-PI	-
book/The-Incompleteness-of-Observation-FULL.md#283@L608	Mi:FULL	N-mention	book/ch01-observation.md#123@L275
   →  book/The-Incompleteness-of-Observation-FULL.md#283@L608	Mi:FULL	Mi:R3-PI	book/ch01-observation.md#123@L275
book/ch02-substratum.md#106@L216	W0:4	W0:4	-  →  book/ch02-substratum.md#106@L216	N-mention	N-mention	-
book/The-Incompleteness-of-Observation-FULL.md#401@L852	Mi:FULL	W0:4	book/ch02-substratum.md#106@L216
   →  book/The-Incompleteness-of-Observation-FULL.md#401@L852	Mi:FULL	N-mention	book/ch02-substratum.md#106@L216
```

**TRACE.md §3.** Delete the row `| \`book/ch02-substratum.md#106@L216\` and its FULL mirror \`#401@L852\` | 4, candidate … not yet confirmed |`. In the paragraph after the table, replace `so \`book/ch02-substratum.md#106@L216\` is a candidate until the reviewer decides it.` with `\`book/ch02-substratum.md#106@L216\` was rejected by the reviewer (its content is the emergence of QM and GR; the bijection clause is an aside and restates no member) and is assigned N-mention with its FULL mirror.`

**TRACE.md §5.** Append to the cross-document findings: `\`papers/Structure.md#494@L1081\` attributes OI's exact fixed-basis quantum representation to "a classical reversible substratum" (stronger mirror of R3-SDQ, class D). \`book/ch01-observation.md#123@L275\` and its FULL mirror list "bijective dynamics on the full state" among the modifications that produce the revival (stronger mirror of R3-PI, class C at W4).`

**TRACE.md §2.** Update the counts from the corrected trace: N 678, Mi +7, W0 −2.

**2S. `comp/rev4_decide.py`, T5.**
- **Add `nlist_at`** after `t5_status`:
```python
def nlist_at(rev):
    """The effective N assignments in file order in the record at commit `rev`."""
    hits = git_show(rev, REC + '/comp/trace_hits.out') or ''
    asg = git_show(rev, REC + '/comp/trace_assign.tsv') or ''
    para = re.findall(r'^PARA (\S+)\t', hits, re.M)
    amap = {l.split('\t')[0]: l.split('\t') for l in asg.split('\n') if l and not l.startswith('#')}
    return [p for p in para if p in amap and amap[p][2].startswith('N-')]
```
- **Change the signature and the parse in `t5_status`.** Replace `def t5_status(t5, nlist, mirror):` with `def t5_status(t5, nlist, mirror, sample_nlist=None):`. Replace
```python
        if f[0] == 'offset':
            offset = int(f[1])
```
with
```python
        if f[0] == 'offset':
            offset = int(f[1])  # optional third field: the commit the sample was drawn at (read in main)
```
- **Replace the failure and sample logic.** Replace
```python
    covered = lambda p: p in ok or mirror.get(p) in ok
    lines = []
    if bad:
        return 'failed', [f'T5: FAILED; misassigned {bad}']
    if offset is None:
        return 'pending', ['T5: pending (no sample offset recorded by the reviewer)']
    sample = nlist[offset::10]
```
with
```python
    nset = set(nlist)
    open_bad = [p for p in bad if p in nset]          # misassigned and still N at this commit
    fixed = set(bad) - set(open_bad)                  # misassigned and since reassigned
    files |= {p.split('#')[0] for p in bad}           # plan section 7: the file goes to re-check
    if FULL in files:
        files |= {mirror[p].split('#')[0] for p in nlist if p.startswith(FULL + '#') and p in mirror}
    covered = lambda p: p in ok or mirror.get(p) in ok or p in fixed
    lines = []
    if open_bad:
        return 'failed', [f'T5: FAILED; misassigned and not corrected {open_bad}']
    if offset is None:
        return 'pending', ['T5: pending (no sample offset recorded by the reviewer)']
    sample = [p for p in (sample_nlist or nlist)[offset::10] if p in nset]
    if fixed:
        lines.append(f'T5: {len(fixed)} misassignments recorded and corrected: {sorted(fixed)}')
```
  (Delete the old `if FULL in files:` block that preceded `covered`, since the new block replaces it.)
- **Pass the pinned sample in `main`.** Replace `st5, l5 = t5_status(rec('comp/review_T5.tsv'), nlist, mirror)` with
```python
    t5txt = rec('comp/review_T5.tsv')
    sbase = None
    for l in (t5txt or '').split('\n'):
        f = l.split('\t')
        if f[0] == 'offset' and len(f) > 2 and f[2]:
            sbase = f[2]
    st5, l5 = t5_status(t5txt, nlist, mirror, nlist_at(sbase) if sbase else None)
```
- **Docstring.** Change `comp/review_T5.tsv        offset<TAB>k          the reviewer's sample: every tenth N assignment from position k` to `comp/review_T5.tsv        offset<TAB>k<TAB>commit   the reviewer's sample: every tenth N assignment from position k in the trace at commit (default: the commit checked)`. Under `paragraph<TAB>OK|MISASSIGNED` add the line `a MISASSIGNED paragraph that is no longer N at the commit checked counts as corrected; its file goes to re-check`.
- **Review file.** With 2S in place, the reviewer's offset line reads `offset	4	0c0530a4f7ddee972fb9399925586b3bf93c0281`. I will add the third field when T5 is re-checked on the corrected head.

**3S. `comp/rows.tsv`, notes of DEP-H8 and DEP-R20a.** In each note, insert `C read as "X sufficient, independent of G" (W5 is not weaker than G); not a G consumer; ` at the start of the note.

**4S. `comp/rev4_decide.py`, P.** Replace
```python
    if revres.get('P') == 'ACCEPT':
        say('P: green')
    else:
```
with
```python
    if revres.get('P') == 'ACCEPT':
        say('P: green')
    elif revres.get('P') == 'REJECT':
        fails.append('P: a predecessor verdict or Main statement is contradicted (plan section 10 stop)')
        say('P: FAILED')
    else:
```

**5S. `comp/rev4_decide.py`, `implies`.** Replace the body
```python
    return all(any(a == b or (a, b) in imp for a in x) for b in y)
```
with
```python
    key = ' + '.join(sorted(x))
    return all(any(a == b or (a, b) in imp for a in x) or (key, b) in imp for b in y)
```

**6S. `comp/rev4_decide_test.py`.** Add three T5 cases and two decision cases:
- a misassigned paragraph that is no longer in `NL` gives `pending` until its file is fully OK, then `green`;
- a sample pinned through `sample_nlist` stays fixed when `NL` loses a paragraph;
- a misassigned paragraph still in `NL` gives `failed`;
- `P REJECT` voids the verdict (through a small helper around the P block, or by asserting the failure list);
- an accepted conjunctive implication `('FI-inf + W4', 'NR')` makes `NR`, rather than `FI-inf + W4`, the strongest X when both are candidates.

**7S. RESULT §12.** Append:
`**Second sample.** At \`0c0530a4\` the result reviewer drew \`nlist[4::10]\` (69 of 685 effective N assignments; offset fixed before reading; disjoint from the first sample). 68 were correct; \`papers/GR.md#134@L281\` (N-obj) should be \`Mi:R3-xiii\`. T5 therefore failed again and \`papers/GR.md\` went to re-check. The reviewer read every N assignment in GR (33), Structure (73) and the FULL-mirrored book files (175), relying on the first review's re-check for Main, Introduction, ch02 and ch18. The checks found six more: GR \`#135@L284\` and \`#138@L290\` (\`Mi:R3-xiii\`) and \`#36@L84\` (\`Mi:M12\`); \`papers/Structure.md#494@L1081\` (\`Mi:R3-SDQ\`, stronger mirror); \`book/ch01-observation.md#123@L275\` and its FULL mirror \`#283@L608\` (\`Mi:R3-PI\`, stronger mirror). The reviewer rejected the W0 candidate \`book/ch02-substratum.md#106@L216\`, which with its FULL mirror is N-mention. The record is \`comp/review_T5.tsv\`.` In the writer's table, the ch02 row should then read `1: \`#106@L216\` → \`W0:4\` candidate, rejected by the reviewer (N-mention)`.

**Next step.** After 1S–7S the reviewer re-records `review_T5.tsv` against the corrected head, with the offset pinned to `0c0530a4`. The 7 corrected paragraphs count as corrected, GR is in the re-check set, and every remaining N assignment in it already has an OK line. T5 then turns green unless the corrections add a new N assignment. `review_result.tsv` can then carry `classes ACCEPT`. The outcome still waits on the three U rows and on Layer-0 (a)–(c).

***

# Third result review (record head `ab1b1393c45092902163d7d266e7a449de2409bd`)

**Scope.** The coordinator's six items after the writer applied fixes 1S–7S. Nothing was written to git or GitHub. Python ran under `nice -n 10`. The decision script ran once, in a temporary copy that was then deleted. Free disk is about 1.6 GB.

## Verdict: ACCEPT WITH FIXES (one wording fix)

T5 is green, P is green, and the classes are accepted. With the reviewer files below in place, the script renders `OUTCOME: INCOMPLETE`, which names the three U rows and the three Layer-0 parts, all not yet passed.

## 1. Reviewer files

**`[local path redacted]`** (overwritten).
- **Offset line.** It now reads `offset	4	0c0530a4f7ddee972fb9399925586b3bf93c0281`.
- **Kept lines.** Every earlier line is kept: the recheck line for GR, 354 OK and 7 MISASSIGNED.
- **New lines.** There are two new OK lines:
  - `book/ch02-substratum.md#106@L216`: N-mention, as decided in the second review.
  - `book/The-Incompleteness-of-Observation-FULL.md#401@L852`: its text at `3bc7a926` is identical to the chapter paragraph.

**`[local path redacted]`** (new).
- **Items.** It lists `P	ACCEPT` and `classes	ACCEPT`.
- **Not reviewed here.** Layer-0 (a)–(c), weaken-P2 and the implications between menu conditions are not reviewed in this file, and it says so.

## 2. Fixes as applied

**1S.**
- **Trace lines.** All nine `trace_assign.tsv` lines match my replacement text exactly.
- **TRACE §3 and §5.** The W0 row is removed, and the decision and the findings are added.
- **TRACE §2 counts.** Mi 597, N-mention 332, N-obj 261, W0 15, total 1,456.
- **Wording fix.** In TRACE §3 my replacement left a comma splice: "…enters W0 only on the reviewer's confirmation, `book/ch02-substratum.md#106@L216` was rejected…". Replace `confirmation, \`book/ch02-substratum.md#106@L216\` was rejected` with `confirmation; \`book/ch02-substratum.md#106@L216\` was rejected`. My earlier replacement caused this, not the writer.

**2S.** Applied as written: `nlist_at`, the pinned sample, the corrected-misassignment rule, the re-check set and the docstring. The sample now drops paragraphs that are no longer N; the GR#134 paragraph is covered as corrected.

**3S.** Both notes are prefixed as given.

**4S.** Applied as a `p_status` helper (ACCEPT green, REJECT failed, otherwise pending). This is equivalent to my text and easier to test.

**5S.** Applied verbatim.

**7S.** RESULT §12 has the second-sample paragraph and the corrected ch02 row. The writer also added two paragraphs:
- one on the corrections;
- one on the T5 implementation correction, citing the owner's item 2.

Both are accurate. RECOMMENDATION and RESULT §3, §8 and §9 are updated to match.

## 3. The writer's 6S deviation: confirmed

- **Why my case was degenerate.** The checked edges `NR ⇒ FI-inf` and `NR ⇒ W4` already make `NR` imply `FI-inf + W4`. NR would therefore be strongest without any conjunctive edge, and the case would not exercise the new lookup.
- **What the writer's case tests.** The pair `FI-inf + W4` and `W5` is incomparable under the stated witnesses.
  - Without an accepted implication, the outcome is INCOMPLETE.
  - With the edge `('FI-inf + W4', 'W5')`, the outcome is WEAKEN with X = FI-inf + W4. That is strict, since G ⇒ W2s ⇒ FI-inf, W4.
  - Only the `(key, b)` lookup of 5S can produce the second result, so the case tests what 5S adds.
- **The other new cases** (five pinned or corrected T5 cases and three P cases) are what 6S asked for.
- **Limit.** The lookup key is the sorted conjunction, `FI-inf + W4`. A reviewer item written as `implies:W4 + FI-inf=>W5` would not match. That direction is conservative and needs only a note.

## 4. N count: 680 is correct

My figure of 678 left out the two paragraphs that fix 1S returns to N, ch02#106 and FULL#401. The count is 685 − 7 + 2 = 680. The script and TRACE §2 agree: 332 + 261 + 77 + 10.

## 5. Classes: ACCEPT

Fix 3S is applied. The findings of the second review stand: moves to D, B and C confirmed, three U rows correctly U, and M15 and MT-rung6 as O forcing G0 under reading (b). Recorded as `classes	ACCEPT` in `[local path redacted]`.

## 6. Decision script run

The temporary copy used the branch's `rev4_decide.py` at `ab1b1393`. Every git read went to HEAD of the branch, except `comp/review_T5.tsv` and `comp/review_result.tsv`, which were read from `[local path redacted]`. Exit status 0. Output:

```
K: green; 22 axiom lines …; S: green; X: green; Witnesses: 151 references checked …
T1, T2, T3, T4: green
T5: 7 misassignments recorded and corrected: [FULL#283, ch01#123, GR#134, GR#135, GR#138, GR#36, Structure#494]
T5 sample: offset 4, 68 of 680; 68 checked
T5 file re-check: 26 files, 511 N assignments, 511 checked
T5: green
P: green
Rows: 264; A 0, A_X 0, B 41, C 26, D 192, O 2, U 3; B rows with source (xiii): 14
OUTCOME: INCOMPLETE (U row MX-sel; U row GR-BD; U row DEP-R24-RIGID; Layer-0 a not passed; Layer-0 b not passed; Layer-0 c not passed)
```

**What the outcome rests on.**
- **INCOMPLETE.** Every control is green, so this is a rendered outcome under plan §8, and it holds once the writer commits the two files.
- **Blocking items.** It names the three U rows and Layer-0 (a)–(c), whose review is outside this file.
- **No A or A_X row.** No row is class A or A_X, and both O rows force G0.
- **The U rows are open questions, not commitments.** RETIRE or WEAKEN would need the three U rows resolved and Layer-0 passed. KEEP would need a U row to resolve to A.
