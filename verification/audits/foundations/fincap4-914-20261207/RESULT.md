# FINCAP-4 under #914: result

## Standing

Branch `research/fincap4-914-20261207`, from FINCAP-3's head `42b3bf5329f0d7f634d9acf9b82cc5e5fc625e79` (branch `research/fincap3-914-20261207`, which contains FINCAP-2 at `cbd4a0232cd090bac6bbfe9292bcc37ec294ed31`, FINCAP-MIN at `c3181af1cf145ac374a03f1ac131d28785b0b46d` and `main` at `2f8544bbd283031068d58b85402967915ad7ea9e`). Executed under the owner's approval recorded at #914 comment 7484828933 ("as posted, within the existing resource limits"). The plan is #914 comment 7484163446, reproduced in `PLAN.md`. Not merged. No premise change is made or proposed (§A.50 item 6); posit (xv) stays unchanged in the posit ledger of `papers/Main.md`. Finite `H` appears only in realizations exhibited or as the class of a necessity result. The independent non-author result review the plan provides for has been made: accept with fixes, no verdict change; its fixes 1–8, all to this file, are applied.

## Goal link (§A.47)

As fixed in plan §1: serves #914 under the owner objective "Minimum foundational assumptions" (#914 comment 7483395021) and the owner directions at #914 comments 7483830948 and 7484049883. The unit decides at kernel level which observer-side finiteness Main's intervention dilation at horizon `K` needs in place of a finite visible carrier. It does not decide whether (xv) is kept.

## Files

- `PLAN.md`: the plan as posted.
- `lean/FinCap4.lean`: the record-local kernel file (594 lines).
- `lean/FinCap4.out`: its output: one linter suggestion (`let` in place of `letI` in D1's proof) and the 16 `#print axioms` lines.
- `comp/verdicts.py`: builds FINCAP-MIN's, FINCAP-2's and FINCAP-3's kernel files from the branch head, runs the record file and a copy with D1's proof replaced by `sorry`, evaluates the controls and prints the verdict lines below.

Line budget (plan §8, `wc -l`, section header to section header), each against its cap: D1 314 of 380; D2 with D-iff 39 of 60; D3 17 of 20; D5 35 of 40; D4 35 of 80; N2f 0 of 40 (unreached); reserve 154 of 100 (header and imports 11, controls 125, `end` and the `#print axioms` block 18); total 594 of 720. The reserve exceeds its cap; see Discrepancies, item 1.

## Controls

Output of `comp/verdicts.py` at this record's head:

```
GREEN  C0 record file builds (exit 0, no error)
GREEN  C1 no sorry/admit/native_decide in the record file
GREEN  C2 every printed axiom set within {propext, Classical.choice, Quot.sound}
GREEN  C3 C3(0) example with D1's fixed statement builds; c3_i (Fintype V, finite sum over V x H), c3_ii (n4a's conclusion at K = 1), c3_iii (RevRealizable at |A| = 1), c3_iv (realized conditionals equal T_k for every extension of a_{<=k})
GREEN  C4 FinCapMin.lean, FinCap2.lean and FinCap3.lean build (exit 0) with clean axioms
GREEN  CC0 (a) V = N, A = Bool, K = 2, non-Markov conditionals: D1 applies and gives P_a(tau) = 3/32 (cc0a); (b) the data of CC1-CC3 and D4 are laws (cc0b)
GREEN  CC1 geometric family: FD holds, WF-comb fails, no finite-H realization (d3)
GREEN  CC2 Z translation: realizable, fails WF-comb and FD (cc2)
GREEN  CC3 delta_0 family: RB with N = 1, no finite-H realization (d4_ins)
GREEN  CC4 A = N, distinct laws on Bool: D1's conclusion fails (cc4); the projection lemma combReal_one builds and agrees with step1
GREEN  CC5 D1's proof replaced by sorry: the copy builds, sorryAx appears in exactly the printed lines of {d1, d_iff, c3_i, c3_ii, c3_iii, c3_iv, cc0a}, C1 and C2 turn red
```

C3 in detail. C3(0) is an `example` whose statement is D1's statement as fixed in plan §5, proved by `d1`. `c3_i`: at `Fintype V` the `tsum` of `combReal` is the finite sum over `V × H`, the theorem of Main §3.4 with `S = V × H` finite. `c3_ii`: at `K = 1`, through the projection lemma `combReal_one`, D1 gives `n4a`'s conclusion `P_0(x) · step1 = P_0(x) · T_b(x, ·)`. `c3_iii`: at `|A| = 1` and `Fintype V`, the comb law of `(P_0, T)` is `RevRealizable` with initial law `P_0 ⊗ μ`; this does not re-derive `S_imp_D` for every `Stochastic P`, and that is not claimed. `c3_iv`: for every `a`, `τ` and `k < K`, the realized marginal of `(X_0, …, X_{k+1})` equals the realized marginal of `(X_0, …, X_k)` times `T_k(x_{≤k}, a_{≤k})(x_{k+1})`; it is the conditional statement multiplied out, so at every positive-probability context the realized conditional of `X_{k+1}` is `T_k` of that context, whatever the actions after slot `k`.

CC0(a): `P_0 = Bern(1/2)` on `ℕ`, `T(c) = Bern(r_0(c))` with `r_0` reading the whole history, and `r_0` differs on the histories `((0, false), (0, false))` and `((0, false), (1, true))`, so the conditionals are not Markov in the last state and action. D1's realization gives `P_a(1, 0, 1) = 3/32` for `a = (true, false)`. CC1 and CC3 are the witness theorems of D3 and D4, as plan §7 states.

CC1's witness `d3` states FD and non-realizability. That WF-comb fails for this family follows from `d3` with `d_iff` and `wfc_iff` at `P_0 = δ_0`, where FS holds; it is not a separate kernel statement.

## Verdicts

Generated by `comp/verdicts.py` from exit statuses and `#print axioms` lines, over green C0–C4 and CC0–CC5:

```
VERDICT  D1     Free                     D1 does not read (xv); it reads WF-comb: on any visible carrier V, finite A and any horizon K, the comb is the visible law of one bijection phi and one time-independent intervention family I_a of V x H, H finite, under one prior mu (form (i)).
VERDICT  D2     Necessary                WF-comb is necessary for a finite-H realization of the comb within finitely supported P_0.
VERDICT  D-iff  NS                       A finite-H realization of the comb exists exactly when FHs, within finitely supported P_0 (FS). Witnesses: d1 (<=), d2 (=>).
VERDICT  D3     Insufficient             FD does not suffice for a finite-H realization of the comb within finitely supported P_0.
VERDICT  D4     Necessary; Insufficient  RB with N = |H| is necessary for a finite-H realization of the comb within all P_0; RB does not suffice for it within P_0 of infinite support.
VERDICT  D5     Necessary                BF (at most |H| starts reach each record at each slot) is necessary for a finite-H realization of the comb within all P_0; every root-conditional probability is a subset sum of mu.
VERDICT  N2f    Undecided                No target theorem is kernel-checked (unreached).

INTERPRETATION  D1     observer-side, window (WF-comb)
INTERPRETATION  D2     observer-side, window (WF-comb)
INTERPRETATION  D-iff  observer-side, window (WF-comb)
INTERPRETATION  D3     observer-side, number of response forms (insufficient; necessary within finitely supported P_0)
INTERPRETATION  D4     observer-side, per root (RB), relative to finite-H realizations
INTERPRETATION  D5     observer-side, fan-in across starts
INTERPRETATION  the characterization with infinitely many starts stays open

PRODUCTIVITY  productive
```

Labels follow plan §6. "Necessary" records a kernel-checked implication in the named class, not that the result holds only under the condition; "Insufficient" records a countermodel and says nothing about what is necessary. Every target theorem and control depends only on `propext`, `Classical.choice` and `Quot.sound`.

Layers (plan §2). L-paper: Main §3.4's construction for a finite visible carrier, unchanged. L-kernel: `c3_i`, D1 at `Fintype V`, is its first kernel proof, obtained as a specialization of D1. L-discovery: D1 at form (i) (arbitrary `V`, all `K`), D2, D-iff, D3, D4 and D5. D3's kernel statement is its insufficiency. The clause "necessary within finitely supported `P_0`" in its interpretation line is at the paper layer: `d2` followed by one paper step, WF-comb ⇒ FD (Discrepancies, item 4).

Kernel witnesses (§A.34, one per direction where the verdict is NS):

| Verdict | Statement | Witnesses |
|---|---|---|
| D1 | any `V`, finite `A`, any `K`, `P_0` and every `T(c)` laws, every `P_a` finitely supported: finite `H`, `φ`, `I : A → Perm (V × H)`, a law `μ` on `H`, with `combReal φ I μ P_0 a τ = combLaw P_0 T a τ` for every `a ∈ A^K` and `τ` | `d1` |
| D2 | a finite-`H` realization and `supp P_0` finite give every `P_a` finitely supported | `d2` |
| D-iff | under FS: realization ⇐ FHs (through `wfc_iff` and `d1`), realization ⇒ FHs (through `d2` and `wfc_iff`) | `d1` (⇐), `d2` (⇒), combined `d_iff` |
| D3 | `P_0 = δ_0`, one action, the geometric conditional at every history: FD holds, no finite-`H` realization | `d3` |
| D4 | any finite-`H` realization, any `P_0`: RB with `N = |H|`; `P_0` geometric on `ℕ`, every conditional `δ_0`, `K = 1`: RB with `N = 1` and no finite-`H` realization | `d4_nec`; `d4_ins` |
| D5 | any finite-`H` realization, any `P_0`, `a`, `k`, `y`: a finite set of starts each reaching `x_k = y` with positive probability has at most `|H|` elements; every realized probability is `P_0(x_0)` times a subset sum of `μ` | `d5` |

Per start and across all starts (plan §3). D1 and D2 read WF-comb, support across all starts. WF-comb entails FS: every start of positive probability begins a positive-probability trajectory (`wfc_window` at `n = 0`; this one step is not stated as a separate kernel lemma). D1 therefore applies only to finitely supported `P_0`, and the `ℤ` translation of `cc2`, which is realizable, lies outside it. Under FS, WF-comb is equivalent to FHs, per start (`wfc_iff`), and D-iff is stated per start within FS. With infinitely many starts, D4 and D5 give two necessary conditions on finite-`H` realizations (RB per root, BF across starts); RB alone does not suffice (`d4_ins`), and FS is not necessary (the `ℤ` translation of `cc2`). The characterization with infinitely many starts is not decided here.

## What the kernel work exposed

1. **Main's intervention dilation at horizon `K` reads a window, not the carrier.** On any visible carrier, with a finite action alphabet, one bijection `φ`, one intervention family `I_a` used at every slot and one prior `μ` on a finite `H` realize every action sequence's comb law exactly when every `P_a` is finitely supported, for finitely supported `P_0` (D1, D2, D-iff). The construction stores the history ledger and a response table in `H`; at `K = 1`, D1 gives the conclusion of FINCAP-3's `n4a` (`c3_ii`).
2. **The number of distinct response forms does not decide realizability.** One geometric response form at every history has no finite-`H` realization (D3).
3. **With infinitely many starts the obstruction is per root and across starts.** A finite-`H` realization bounds the records reachable from each start by `|H|` (D4, RB) and the starts that can share a record at a slot by `|H|` (D5, BF). RB alone does not suffice: with `P_0` of full support on `ℕ` and every conditional `δ_0`, each root has one record, and infinitely many starts share the record `0`, which BF forbids.
4. **The finite action alphabet is load-bearing.** With `A = ℕ` and pairwise distinct laws on `Bool`, D1's conclusion fails at `K = 1` (CC4, through `n4c_ctr`). Failure at each `K ≥ 2` is not kernel-checked here.

## Classification (§A.31)

Productive by the plan's rule: D-iff is kernel-checked, and D1 at form (i) is kernel-checked with D4 and D5.

- NEW: D1 at form (i) (the `K`-slot intervention dilation with one fixed prior and a time-independent intervention family on any visible carrier; no kernel predecessor on any carrier); D-iff (the per-start characterization within FS).
- POSITIVE: D5 (bounded fan-in across starts, and realized probabilities as subset sums of `μ`).
- ELABORATING: `c3_i` (D1 at `Fintype V`, a formalization of Main's paper proof); D3.
- CONFIRMING: D2 and D4's necessity half (finite images of a finite `H`, as FINCAP-3's `grev_wf`).

Assumption-watch marker: where a statement of the corpus uses the finiteness of the visible carrier for the intervention dilation at any horizon, the kernel statement here uses WF-comb, with finite `H` appearing only in the realization exhibited.

## Open items

- N2f: unreached (Discrepancies, item 2).
- The characterization with infinitely many starts: RB and BF are necessary, RB is not sufficient, FS is not necessary; whether RB ∧ BF, or another observer-side condition, is sufficient is not decided.
- D3's parenthetical (FD necessary within finitely supported `P_0`) is not kernel-checked here (Discrepancies, item 4).
- Not targeted (plan §5): W's rooted-map corollary, and whether FCR follows from a condition in Main.
- For the dependency analysis the owner direction requires before any proposal on (xv) (#914 comment 7484049883; §A.50 item 6; §A.29): D1 and D-iff concern one consumer of (xv), the intervention dilation of Main §3.4. Its finite visible carrier is replaced there by WF-comb, which entails FS. Main's other consumers of (xv), through Lemma 1 across §2–§3, are not examined here.

## Discrepancies

1. **Reserve over its cap.** The reserve (header, imports, C3, CC0–CC4, `#print axioms`) takes 154 lines against its cap of 100. N2f's 40 lines were released under plan §7's rule that CC0 takes priority over N2f; the remaining 14 lines exceed the reserve and N2f caps together. The plan's hard stop is the file above 800 lines; the total is 594, within the 720 total. No target section exceeds its cap, and the reserve holds no target theorem. No plan rule permits these 14 lines. They are a cap breach without a stated consequence, are reported to the owner, hold controls only, and no verdict depends on them.
2. **N2f unreached.** After the controls were written, CC0 did not fit within the reserve. Under plan §7's rule, N2f was removed from the record file and is Undecided. A proof of N2f drafted during execution is not part of the record, and nothing here rests on it.
3. **D3's proof route.** D3's non-realizability half is proved through `d2` (a realization would make the comb law finitely supported, but `X_1` is geometric), not through FINCAP-3's `n4b`. The statement is the plan's.
4. **D3's parenthetical.** The fixed interpretation line states FD necessary within finitely supported `P_0`. Its route, D2 then WF-comb ⇒ FD, is kernel-checked only in its first step (`d2`); the second step (finitely many positive-probability contexts give finitely many conditionals) is a paper step. A kernel lemma for it was written and removed to fit D3's cap of 20.
5. **CC4's form.** CC4 is stated at `K = 1`, the first slot, through the projection lemma `combReal_one`, which states that the realized law at `K = 1` is `P_0(x) · step1`; its axioms are printed and checked by CC4. This is an instance at `K = 1`, not the plan's projection from `K` slots. It suffices for the control, since D1 is stated for every `K`.
6. **C3(iv)'s form.** `c3_iv` states the realized conditional in multiplied-out form (marginal of the next prefix = marginal of the prefix × `T_k`), for every action sequence, so it covers every extension of `a_{≤k}`.
7. **D1's form and the first check.** D1 was proved at form (i), so plan §8's fallback order was not used. No separate kernel check at `K = 2` on a finite window type is recorded.
8. **C4's sources.** `comp/verdicts.py` reads the three predecessor files from the commit `HEAD` with `git show`, so the recipe runs in a checkout in which their directories are not present; it runs `$LEAN` from `verification/lean-mathlib` when that directory is present.

## Support off `main` (§A.42 item 8)

| Reference | Used by | Classification |
|---|---|---|
| FINCAP-3, branch `research/fincap3-914-20261207` at `42b3bf5329f0d7f634d9acf9b82cc5e5fc625e79`, `lean/FinCap3.lean` | C3 (`step1`, `n4a`'s conclusion), C4; CC4 (`n4c_ctr`, `L`) | Support off `main`: a gap, closed only by landing with or after FINCAP-3. This branch descends from it. |
| FINCAP-2, branch `research/fincap2-914-20261207` at `cbd4a0232cd090bac6bbfe9292bcc37ec294ed31`, `lean/FinCap2.lean` | C4; D1 (`transport`, `transport_apply`) | Support off `main`: as above. |
| FINCAP-MIN, branch `research/fincap-min-914-20261206` at `c3181af1cf145ac374a03f1ac131d28785b0b46d`, `lean/FinCapMin.lean` | C4; D1 and every target (`IsLaw`), D3, D4, CC0–CC2 (`geom`, `geom_law`, `pt`, `pt_support`) | Support off `main`: as above. |
| #914 comments 7484163446 (plan), 7484828933 (approval), 7483395021, 7483830948, 7484049883 (goal link) | Plan text, authorization and goal link | Provenance |

Everything else used is on `main` at the base: the OIBridge library (`Equivalence`: `exists_perm_extending`, `Traj`, `RevRealizable`; `FiniteEntropy`: `marg`) and Mathlib. The OIBridge library used for checking was built from `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, whose `verification/lean-mathlib/` tree is identical to this branch's (`01399f470f2c1c04a6eb35a7ee5eef01c8914029`).

## Recipe

From any directory inside the repository at this branch's head, with `LEAN` a command that runs `lean` v4.33.0 and `LEAN_PATH` set to the built OIBridge and Mathlib library directories:

```
LEAN="<lean command>" LEAN_PATH="<library directories>" python3 verification/audits/foundations/fincap4-914-20261207/comp/verdicts.py
```

Expected: eleven `GREEN` lines, then the verdict, interpretation and productivity lines quoted above, exit status 0; `lean/FinCap4.out` is rewritten with the same content.

SHA-256:

```
b1282a15b4a7e7de52d7390d17b2816ac710bb31b481cc18d292b44a32ec611c  PLAN.md
d384c4a0651345eba3bff4b42830571748b3a236923d41539bf89d629d1de4e9  lean/FinCap4.lean
8b5b28854844628eba3b1102d2a77f86735f1b72f5dac9e8803bab9901bd2e35  lean/FinCap4.out
9d1a28c8eaeb83d5c4bef78fc2664cdef6de04c514b67cf11f749b4a2220f749  comp/verdicts.py
66378d17b69dff8c7ecaa97cba1358c32746fe56de8ba4b4515dfd1f78fef868  ../fincap3-914-20261207/lean/FinCap3.lean
4a6c90263144b6ac35456f3e8024b62eb8b8d5ccacb650558012a55ba7f7872d  ../fincap2-914-20261207/lean/FinCap2.lean
af9b599868c9104003159133924cf3a8c8dc7d8a40f295776f8073aca5b952df  ../fincap-min-914-20261206/lean/FinCapMin.lean
```
