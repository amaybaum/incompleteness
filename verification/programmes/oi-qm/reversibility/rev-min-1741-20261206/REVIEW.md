**Verdict: REVISE.** The kernel work holds. All three modules compile, the axioms are clean, the outputs reproduce byte for byte, and every theorem has the statement the record says it has. Four corrections to RESULT.md are needed: the C4-at-G0 pivot is described too strongly, the convention marker is labelled NEW when main already documents it, the §11 trace leaves out some REV-FR items, and one reference is imprecise. None of them changes a kernel verdict.

**What I checked and reproduced (read-only; private copies under `[local path redacted]`)**
- **Scratch build matches base.** In the leanenv build, the `OIBridge` tree, `lakefile.toml`, `lean-toolchain`, `OIBridge.lean` and `lake-manifest.json` are identical to `06fb2ffa5`. Its `OIBridge` tree is `018ac17f`, the same at `2f8544bbd`. The REV-FR directory is unchanged between `6944afc7d` and `06fb2ffa5`.
- **Compilation.** I used plain `lean` v4.33.0, no lake, in the order ForwardRootedReturn → ForwardChannel → ForwardOrder. Each exited 0 with no error or warning.
- **Outputs.** The ForwardChannel and ForwardOrder outputs are byte-identical to the `.out` files.
- **Axioms.** There are 52 axiom lines. 51 read `[propext, Classical.choice, Quot.sound]`; `chainStep_iterate` reads `[propext, Quot.sound]`. Neither file has `sorry`, `admit`, `native_decide`, an `axiom` declaration or a `set_option`.
- **Enumeration.** I re-ran `channel_enum.py`: exit 1, output byte-identical to `channel_enum.out`.
- **Plan and approval.** PLAN.md equals the text of #1741 comment 7463644953. The approval quote matches comment 7463662171 (`amaybaum`, 2026-12-06T19:44:35Z).
- **Hygiene.** `chk.py` returns OK on all 8 files.

**Findings**

1. **C4 at G0 is correct and not vacuous, but the RESULT describes it too strongly (§5 pivot paragraph, §3.3 and §8).**
   - `PhiF_cpIndivisible` really is stated for any `F`, including updates where `Φ^F_t` is not trace preserving.
   - Outside FI_t, `Φ^F_t` is positive but not a quantum channel. It is not even trace non-increasing: in M2 at t=2 it sends `|+⟩⟨+|` to trace 2. So CP-indivisibility in the usual sense is not defined for it. What the kernel proves is that no positive, trace-preserving Λ exists.
   - For non-trace-preserving maps that conclusion can hold for trace reasons alone: a trace-preserving Λ requires `Tr∘Φ_{t₂} = Tr∘Φ_{t₁}`.
   - This settles open item 6 (on paper plus an exact check I ran). Take V={0,1,2}, prior δ_a, F(v,a)=(0,b_v), F(0,b_0)=(0,c), F(0,b_1)=F(0,b_2)=(1,c), (v,c) fixed. Then Γ₁ is constant and Γ₂ has rows e0,e1,e1, so P-divisibility fails at (1,2), the only failing pair. Φ₁ is trace preserving; Φ₂ is not (trace 5/3 on the uniform superposition). C4 at G0 applies here, but its conclusion follows from the trace mismatch alone.
   - The bearing on Main's Corollary is correct as mathematics. On finite H, Main's Ψ-formula without FI is exactly `chan_apply`'s `Φ^F_t`, and the paper proof of (c) itself uses FI only through (b). The claim should still say what (c) then concerns.

2. **`Phi_cpIndivisible` is correctly stated and is the first kernel form (§A.34).**
   - It is a one-direction implication, matching Main's Theorem, which has no iff. It is stronger than the Theorem: Λ only needs to be positive (CPTP ⇒ positive TP), and it adds the bound t₂ ≤ r.
   - It covers every permutation unitary through `R.step = ψ⁻¹` and uses the realization's prior.
   - A grep of every `.lean` file at `2f8544bbd` finds no CP-indivisibility, divisor or CPTP-divisibility theorem for `Phi`. The a1-main-roots audit records this implication as P (finite checks).
   - One wording point: the proof uses the populations identity (`chan_single`/`PhiF_single`), not C1. RESULT §3's "which C1 makes available" is imprecise.

3. **Countermodels, menu order and T-B are sound.**
   - M1, M2, M3 and `chain t` match their stated definitions and facts. The all-time claims are proved by induction, and `decide` is used only on finite statements.
   - O1–O5 are proved.
   - Minor: as a menu condition, W4 (∃n) implies only FI_1 among the FI_s. The verdict wording "FI_s, s ≤ n" mixes the menu condition with the statement's own n. The verdict is unaffected, because M3 satisfies FI∞.
   - Worth one sentence: the T-B forward forms are close to restatements, since the existing theorems already consume only `Γ_n = 1`, as plan §3 noted.

4. **X4 / X4b handling is correct under §A.41.**
   - X4 compares Γ of F⁻¹ with Γ of F under the uniform prior. For bijective F that is the transpose, and a 2×2 doubly stochastic matrix is symmetric, so X4 cannot pass on this carrier.
   - It is a checker that cannot apply, not a defect in the candidate. Keeping the red result, adding X4b beside it and leaving replacement to the owner is right.
   - The docstring's word "vacuous" is wrong: X4 is unsatisfiable on this carrier, i.e. non-discriminating.
   - The Φ̃ ≠ Φ^F witness in §4.3 is a single map that can be checked by hand (pair g=2 gives Φ^F_1(|0⟩⟨1|)=1/3 but Φ̃=0), and it does not depend on X4. Say so, since the run that prints it ends in a failed VERDICT line.

5. **Each verdict follows the frozen rule.** The texts match §6's templates; G0 results are minimal by definition. The only overclaim is the pivot-paragraph wording in finding 1.

6. **The convention finding is correct but not new.**
   - Correct: `permConj_apply` shows Mathlib's `σ.permMatrix` sends |q⟩ to |σ⁻¹q⟩, and the kernel proves it as `PhiF_inv_eq_Phi`.
   - Not new: `QuantumRepresentationT3.lean` lines 22–25 on main already record this orientation, and `D_imp_Qfb` uses `R.step.symm`.
   - No theorem on main is affected. `isDiag_Phi` quantifies over every φ, and `EquivalenceChain.Phi` is used only by `isDiag_Phi`. Only the docstring "U the permutation unitary of a bijection φ" is loose.
   - Not every module uses this convention: `CoherentLift.permMatrix` (line 92) is the push-forward convention. So the classification should be CONFIRMING, not NEW.

7. **§A.42 item 8: the REV-FR dependence is stated, but incompletely.** The Standing note names FR-1–FR-3 and C1–C4. §11's row omits FR-2 and C2, which the period verdict cites, and the definitions and lemmas actually imported.

8. **Cosmetic.** The module docstring of `ForwardChannel.lean` names `PhiF_tracePreservingAt_iff`; the theorem is `PhiF_traceToPreservingAt_iff`. Docstrings do not print, so `.out` stays identical.

9. **§A.50 items 2 and 6 / ledger item (iii).** No posit is changed or proposed; §5 and §7 say so. No issue.

**Fix texts for RESULT.md (old → new)**

F1, §5 pivot paragraph:
- old: "Answer to the plan's pivot: CP-indivisibility of the trace-out family, given P-indivisibility of the rooted populations, holds for every update on a finite carrier, with no fibrewise-injectivity hypothesis, for `Φ^F` and for `Φ̃^{F,j}` with any labellings."
- new: "Answer to the plan's pivot: given P-indivisibility of the rooted populations, the trace-out family has no positive trace-preserving divisor at some pair `0 < t₁ < t₂ ≤ r`, for every update on a finite carrier, with no fibrewise-injectivity hypothesis, for `Φ^F` and for `Φ̃^{F,j}` with any labellings. Where FI_{t₁} or FI_{t₂} fails, `Φ^F` is not a channel (not trace preserving, and not trace non-increasing), so this is not CP-indivisibility of a channel family in the usual sense, and a trace-preserving divisor already requires `Tr ∘ Φ^F_{t₂} = Tr ∘ Φ^F_{t₁}`."

F2, same paragraph:
- old: "on a finite carrier its clause (c) holds without it (C4), while its clause (b) (trace preservation) needs FI_t on the support (C2)."
- new: "on a finite carrier its clause (c), read for the same formula, holds without it (C4), and its proof uses fibrewise injectivity only through clause (b); clause (b) (trace preservation) needs FI_t on the support (C2), so without it clause (c) concerns a family that is not a channel."

F3, §8 pressure test:
- old: "Whether some update has P-indivisible `Γ` within a horizon `r` at which `Φ^F_t` is not trace preserving for some `t ≤ r` is not decided."
- new: "Some update has P-indivisible `Γ` within a horizon at which `Φ^F` is not trace preserving (paper, checked exactly; not kernel-checked): `V = {0,1,2}`, prior `δ_a`, `F(v,a) = (0,b_v)`, `F(0,b_0) = (0,c)`, `F(0,b_1) = F(0,b_2) = (1,c)`, `(v,c)` fixed, gives constant `Γ_1` and `Γ_2` with rows `e_0, e_1, e_1`, so P-divisibility fails at `(1,2)`, while `Φ^F_1` is trace preserving and `Φ^F_2` is not. There the conclusion of C4 already follows from `Tr ∘ Φ^F_2 ≠ Tr ∘ Φ^F_1`. Whether C4 at G0 excludes a trace-preserving divisor at a pair with equal trace functionals that FI_t does not cover is not decided."

F4, §9 item 6:
- old: "6. Whether C4's G0 form applies to some update at a horizon where `Φ^F` is not trace preserving (§8)."
- new: "6. Whether C4's G0 form excludes a divisor at some pair where `Φ^F` is not trace preserving and the trace functionals agree (§8)."

F5, §3 "C4 proof":
- old: "This is the proof of Main §3.2's Theorem, which C1 makes available for every `F`."
- new: "This is the proof of Main §3.2's Theorem, which the populations identity (`PhiF_single`) makes available for every `F`."

F6, §8 marker:
- old: "Assumption-watch marker (NEW): the kernel's `Phi φ` is the push-forward family of `φ⁻¹` (§2)."
- new: "Assumption-watch marker (CONFIRMING; the orientation is already recorded on `main` in `QuantumRepresentationT3.lean`, and `CoherentLift.lean` defines a local `permMatrix` with the push-forward convention): the kernel's `EquivalenceChain.Phi φ` is the push-forward family of `φ⁻¹` (§2)."

F7, §11 REV-FR row:
- old: "FR-1 (`fr1_support_return`), FR-3 (`fr3_full_support`), `returnsOnSupport_toForward`, controls C3, C4"
- new: "FR-1 (`fr1_support_return`), FR-2 and control C2 (cited by the `exists_positive_rooted_period` verdict), FR-3 (`fr3_full_support`), `ForwardRootedRealization`, `forwardRootedMap` and its lemmas (`_toForward`, `_zero`, `_isRowStochastic`), `ReturnsOnSupport`, `supportReturnTime`, `returnsOnSupport_toForward`, `deltaRealization_map`, controls C3, C4"

F8, §5 T-B verdict (first T-B bullet):
- old: "(the maximal menu conditions strictly below W4 are FI_s, `s ≤ n`, all satisfied by M3, which falsifies it)"
- new: "(the menu conditions strictly below W4 are FI_1 and G0, and M3 satisfies FI∞, hence every FI_s, and falsifies it)"

F9, §4.3, after "No verdict in §5 reads this enumeration;":
- add: "the printed `Φ̃ ≠ Φ^F` witness does not depend on X4 and is checked by hand (at `g = 2`, `Φ^F_1(|0⟩⟨1|) = 1/3|0⟩⟨1|`, while the enumerating labelling gives `Φ̃_1(|0⟩⟨1|) = 0`);"

Optional fixes outside RESULT.md: in `channel_enum.py`'s docstring, "vacuous" → "unsatisfiable"; in the `ForwardChannel.lean` docstring, `PhiF_tracePreservingAt_iff` → `PhiF_traceToPreservingAt_iff`. Both leave the outputs byte-identical.

The exact check for F3 is `[local path redacted]`.