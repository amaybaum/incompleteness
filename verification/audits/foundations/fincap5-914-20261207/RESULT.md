# FINCAP-5 (#914): result record

Unit plan: `PLAN.md` in this directory, executed under the owner's approval of #914 comment
7488341164 (`amaybaum`): "FINCAP-5: Parallel — general characterization for infinitely many
starts." The independent non-author result review (PLAN.md §8), of the record at
`12a2ddb0e746432b133c8ad11769090a2ec3545b`, accepted it with fixes; its seven fixes are wording in
this file and change no verdict. Posit (xv) and `papers/Main.md` are unchanged.

## STATUS (WIP / UNVERIFIED checkpoint)

Done: `lean/FinCap5.lean` builds. `comp/verdicts.py` ran once, with all controls green, and its
output is recorded below. `lean/FinCap5.out` is the record file's kernel output from that run.

Review: the independent non-author result review accepted the record with fixes, and its fixes 1
to 7 are applied here. The kernel file, the controls and the verdict lines are unchanged.

Next step: the owner's decision on the question in §6.

## 1. Verdicts

`comp/verdicts.py` output (controls, then verdict lines generated from exit statuses and
`#print axioms` lines):

```
GREEN  C0 record file builds (exit 0, no error)
GREEN  C1 no sorry/admit/native_decide in the record file
GREEN  C2 every printed axiom set within {propext, Classical.choice, Quot.sound}
GREEN  C3 c3a (FS and FHs give BF and VF), c3b (VF gives RB), c3c (FS and VF give FHs) build with clean axioms and stay clean when F5-suf's proof is removed
GREEN  C4 FinCapMin.lean, FinCap2.lean, FinCap3.lean and FinCap4.lean build (exit 0) with clean axioms
GREEN  CC1 (a) the Z translation cc2 satisfies BF and VF (cc1a); (b) V = Z, P_0 = zP0, K = 1, T(x) uniform on {2x, 2x+1}: BF (N = 1) and VF hold, and f5_suf gives a realization with value zP0(3)/2 at (3, 6) (cc1b)
GREEN  CC2 delta_0 family of d4_ins: VF holds, BF fails for every N, no finite-H realization (cc2_bf)
GREEN  CC3 V = N, P_0 = geom, K = 1, T(x) = Bern(1/(x+2)) on {2x, 2x+1}: the conditionals are laws, RB with N = 2, BF with N = 1, VF fails, no finite-H realization (cc3)
GREEN  CC5 F5-suf's proof replaced by sorry: the copy builds, sorryAx appears in exactly the printed lines of {f5_suf, f5_iff, cc1b}, C1 and C2 turn red
LINES  record file 747 (hard stop above 750)

VERDICT  F5-iff  PROVED  A finite-H realization of the comb exists exactly when BF and VF hold, on any visible carrier, any P_0, finite A, any K. Witnesses: f5_nec (=>), f5_suf (<=).
VERDICT  CC3     RB and BF does not suffice for a finite-H realization of the comb (RB with N = 2, BF with N = 1, VF fails). Witness: cc3.

INTERPRETATION  observer-side, start-conditioned fan-in and response values (BF and VF); accessibility without point-mass preparations not assessed

PRODUCTIVITY  productive
```

Each printed axiom set is `[propext, Classical.choice, Quot.sound]` (`lean/FinCap5.out`).

§A.31 classification: NEW, F5-suf and F5-iff (a characterization on any visible carrier with
infinitely many starts); POSITIVE, `cc3`; CONFIRMING, F5-nec (a corollary of `d5`).

## 2. What is established

Kernel-checked, mathematical support only; no physical or empirical support is claimed, and BF
and VF are theorem conditions, not posits.

- **F5-nec** (`f5_nec`, ⇒). A realization with finite `H` gives BF with `N = |H|` and VF, and the
  root-conditional values number at most `2^|H|`. Proof: `d5` (FINCAP-4).
- **F5-suf** (`f5_suf`, ⇐). Under `IsLaw P0` and `∀ c, IsLaw (T c)`, with `A` finite, BF ∧ VF give
  the conclusion of `d1`: one `φ`, one family `I_a` that does not depend on time, one prior `μ`,
  and exact equality for every `a` and `τ`, on any `V` and any `K`.
- **F5-iff** (`f5_iff`). `CombRealizable K P0 T ↔ (∃ N, BF K P0 T N) ∧ VF K P0 T` under
  `IsLaw P0`, `∀ c, IsLaw (T c)` and `[Fintype A]`. The direction ⇒ is `f5_nec`, the direction ⇐ is
  `f5_suf`; each is a separate kernel theorem (§A.34).
- **RB ∧ BF is insufficient** (`cc3`): the comb with `V = ℕ`, `P_0 = geom`, `K = 1`, and
  `T(x) = Bern(1/(x+2))` on `{2x, 2x+1}` satisfies RB with `N = 2` and BF with `N = 1`, fails VF,
  and has no realization with finite `H`. This decides, negatively, whether RB ∧ BF suffices, the first branch of FINCAP-4's open item on the characterization with infinitely many starts.
- **Controls.** `c3a`: FS ∧ FHs ⇒ BF ∧ VF. `c3b`: VF ⇒ RB. `c3c`: FS ∧ VF ⇒ FHs. Its proof does not use the FS hypothesis, so for every law `P_0` with lawful conditionals VF ⇒ FHs follows from `c3b` by the same three lines; no kernel theorem states it without FS. `cc1a`, `cc1b`:
  BF ∧ VF hold beyond FS, and `f5_suf` applies there. `cc2_bf`: the `δ_0` family of `d4_ins` satisfies VF, fails BF for every `N`, and has no realization.

Construction of F5-suf. For finite `V`, `d1` applies. For infinite `V` there are two layers.

- `noise_of_vf`, `noise_law`: VF bounds the positive-probability completions of each start by
  `M = ⌊1/v⌋`, where `v` is the least positive root-conditional value. Every prefix marginal,
  divided by `P_0(x_0)`, is then a sum of at most `M` values, so the conditionals at
  positive-probability contexts take values in one finite set and have supports of size at most
  `M`. One finite noise type, the functions from the finite set of such conditional shapes to
  `Fin (M + 1)`, carries a product law that pushes forward to every such conditional. The comb is
  the law of the run driven by `K` independent copies of this noise.
- `real_of_run`: the hidden state carries the noise, a slot clock, the actions issued so far, a
  pending action and a fan-in label bounded by BF. The step is injective on reached states, and the
  slice of initial hidden states at one noise value meets neither its domain nor its image, so
  `Cardinal.extend_function` extends it to `φ`.

## 3. Consistency with earlier verdicts

There is no contradiction with FINCAP-MIN, -2, -3 or -4, or with Main. Within FS, `c3a` and `c3c`
make F5-iff agree with `d_iff` in both directions. `c3b` makes F5-iff agree with `d4_nec`. `cc3`
strengthens D4's insufficiency of RB to RB ∧ BF. `cc2_bf` restates `d4_ins` with BF failing.

## 4. Kernel file

`lean/FinCap5.lean`, 747 lines (`wc -l`). It imports `FinCap4` and reuses `combLaw`, `pre`,
`hist`, `cst`, `ctraj`, `combReal`, `combReal_root`, `CombRealizable`, `FHs`, `RB`, `d1`,
`d_iff`, `d5`, `d4_ins`, `wfc_window`, `pre_update`, `combLaw_pre`, `prefix_eq`, `hist_agree`,
`prod_marg_set`, `zP0`, `zT`, `cc2` and `cc0b` (FINCAP-4), and `IsLaw`, `geom` and `pt`
(FINCAP-MIN), without re-proving them.

| Part | Lines | Plan cap |
|---|---|---|
| Header, BF, VF | 1–23 (23) | — |
| F5-nec | 24–45 (22) | 40 |
| F5-suf with its lemmas | 46–611 (566) | 450 |
| F5-iff | 612–620 (9) | 15 |
| C3, CC1–CC3 and the `#print axioms` block | 621–747 (127) | 150 |
| Total | 747 | 655 |

## 5. Deviations and discrepancies

1. **Line caps.** F5-suf (566 lines) exceeds its cap of 450, and the file (747) exceeds the total
   cap of 655. It stays below the 750-line hard stop. The verdict rule (PLAN.md §5) reads exit
   statuses and axiom lines only and does not refer to the caps. The plan's fallback order
   (§4) names form (i) first, and form (i) is the form proved. The fallback clause's trigger ("if F5-suf exceeds its cap") was met; its first form is (i), so applying it as written selects the form proved. No line of the proof was joined or
   compressed to meet a cap. See the owner question in §6.
2. **Method order.** PLAN.md §8 sets the first check as F5-nec and C3(b), then F5-suf at `K = 1`
   on `ℕ` before general `K`. The execution drafted the general-`K` proof directly and checked the
   whole file at once. No `K = 1` theorem (`f5_suf_k1`) exists.
3. **No spare bit.** The paper outline (§4) adds a spare bit so that both complements have
   cardinality `#V`. The construction does not need it: the initial hidden states (clock 0, no
   pending action) at one noise value meet neither the domain nor the image of the partial
   injection.
4. **Noise construction.** The outline refines the noise at cumulative sums of values of `R`. The
   proof instead uses one noise coordinate for each conditional shape, with a product law. Both
   are noise outsourcing; the outline was stated as a hypothesis to be tested.
5. **Statement details.** `cc3` also states that its conditionals are laws. `f5_suf`, like `d1`,
   carries `[DecidableEq A]`; `f5_iff` carries only `[Fintype A]`, as the plan fixes it. `c3c`
   leaves its FS hypothesis unused. The CC2 identifier `cc2_bf` was not named in the plan. `f5_suf` takes `N` as an explicit argument and BF ∧ VF as one conjunction; its hypotheses are otherwise the plan's.

## 6. Owner question

Does F5-suf stand as PROVED, or does the cap overrun invoke the fallback order and need an
amendment? F5-suf at form (i) is kernel-checked at 566 lines against a cap of 450 (the file is
747 lines against 655, below the 750-line hard stop).

- PLAN.md §4 ties the cap to the fallback order: "Fallback order, fixed now, if F5-suf exceeds its
  cap: (i) any `V`, all `K`; (ii) any `V`, `K = 1`. F5-iff is decided only at (i)."
- PLAN.md §5 makes PROVED depend only on F5-nec and F5-suf at (i) being kernel-checked, read from
  exit statuses and axiom lines.
- PLAN.md §7's only line-based hard stop is the record's Lean file above 750 lines; the caps
  appear in §8.

The review's assessment: F5-suf stands as PROVED under PLAN.md §5. The fallback order, triggered
by the overrun, begins with form (i), the form proved, and no amendment is needed. The decision is
the owner's.

## 7. §A.42 item 8 trace

| Reference | Used by | Classification |
|---|---|---|
| FINCAP-4, `research/fincap4-914-20261207` at `963217ded7e8949364b56aa2cde669aa129d69db` | F5-nec (`d5`), F5-suf (`d1` and the listed lemmas), C3 (`d_iff`, `FHs`, `RB`), CC1(a) (`cc2`), CC1(b) (`cc0b`), CC2 (`d4_ins`), C4; definitions | Support off `main`: a gap, closed only by landing with or after FINCAP-4; this branch descends from it |
| FINCAP-3 `42b3bf53`, FINCAP-2 `cbd4a023`, FINCAP-MIN `c3181af1` | C4; `IsLaw`, `geom`, `pt` through FINCAP-4 | Support off `main`: as above |
| `main` `3bc7a926`: OIBridge (`Traj`), Mathlib (`Cardinal.extend_function`); the branch's base `2f8544bb` is an ancestor of it, with the same `verification/lean-mathlib` tree (`01399f47`) | F5-suf | Support on `main` |
| #914 comments 7487438236, 7483395021, 7488014461, 7488341164 | direction, goal link, approval | Provenance |

## 8. Resources

- Lean invocations: 15 of the 30 allowed. Nine were debugging runs: four dependency builds, four
  checks of the record file, and one call that failed on a relative file path before reading the
  file. Six were the verdict run.
- The first check of the record file took 333 s, including any wait for the shared lock. Every
  other invocation took 59 s or less.
- Peak resident memory: 3.49 GB.
- Free disk before each build: at least 1.6 GB.
- Wall time: within the first working day.
- The result review re-ran `comp/verdicts.py` once (six Lean invocations, 55.5 s, peak 3.48 GB),
  reproducing §1 and `lean/FinCap5.out` byte for byte.

## 9. Digests (SHA-256)

| File | SHA-256 |
|---|---|
| `PLAN.md` | `7c8720f494b96d7ebc47622c1bb57001e24909da2b9575ba8cb807a43dfe6efe` |
| `lean/FinCap5.lean` | `ebe815f901586794b17f8b952d7903d05d9573bf4ab40292207e38192b400f68` |
| `lean/FinCap5.out` | `2921976c5cf539e02a41a13fd95fe22a3f8b4a0c80f9973c70bad3a46b7caa5b` |
| `comp/verdicts.py` | `8dbe38a3e80319172049a04d07411fa2c9084b3133f5513f0c54f22dc8f10740` |

Reproduce: at this record's commit, with `LEAN` set to a command that runs Lean v4.33.0 against
the built OIBridge and Mathlib library, run
`python3 verification/audits/foundations/fincap5-914-20261207/comp/verdicts.py`. The expected
output is §1's.
