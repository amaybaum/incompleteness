Independent non-author review of the AMEND-3 stop record at `bd1692c7289e29f4b106a2ccbc622637cf856e57`: ACCEPT WITH FIXES. No finding changes a recorded reading.

Verified:
- **The 14 nonclassical readings.** All 14 Farkas certificates verify in exact arithmetic, both with the record's checker and with an independent check that imports no record code: it recomputes both dual-cone generator lists, then checks tr Y < 0 and xᵀYw ≥ 0 for every pair. Each fragment was regenerated from its grid instance and equals the stored one, and a mutated certificate is rejected. They are native R4/E instances, not controls. They come from 7 rules × 2 mirror-image preparation sets, which give only 6 distinct fragments.
- **Simplex-embeddable readings.** All 144 feasible certificates verify independently; 12 fragments were also regenerated and matched.
- **Frozen code.** `comp/` and `lean/` are unchanged from `93c89fa2` to `bd1692c7`. The order was Lean, then freeze, then controls, then stage 1. The controls cover every §C8 row in both directions. The S2 field stays out of the sub-label. Coverage reconciles. No wording reads nonclassicality as quantum or as Born-rule selection.
- **Lean.** Statements match their use in the code, with no sorry or axiom. The reviewer did not recompile them, as no Lean toolchain was available.

Findings to correct in `RESULT-AMEND3.md`:
1. **Medium.** The 14 LP readings need the direction "simplex embedding ⇒ generator LP feasible", which is Minkowski–Weyl on both cones, a cited paper step. `simplexEmb_of_lp` covers only the other direction. §2 and §8 must say that this external step bears on the LP nonclassical readings, not only on S3.
2. **Medium.** The stop diagnosis is plausible but incomplete. Besides the unguarded unreduced float matrix, three other memory users are unguarded: S4 orbit bookkeeping, certificate expansion, and the checker's exact column list. Six R1 candidates (d=9, 1.68M columns) timed out in expansion or checking after finding a certificate. §6 states the cause as fact where §4 calls it unconfirmed.
3. **Low–medium.** The killed task was charged 0 s CPU, so the 7,822 s total and the remaining 31,778 s omit it. A conservative 60 s should be charged and disclosed.
4. **Low.** "202 decided or at the limit" should be 201.
5. **Medium.** §6 item 2 proposes running stage 5 on the 14 nonclassical instances first. That orders work by an outcome, against C3.1/C6 and the owner's direction, and the proposal must be marked as outcome-selected.
6. **Low.**
   - The R1 stage-4 "undecided" count in `summary.out` includes 275 unreached candidates and the killed task.
   - The stage-2 separation (1,941 instances) rests on exactly computed but uncertified columns, and that evidence level should be stated.
   - The aborted-launch manifest needs its location and digest recorded.
   - The controls CPU is given as 499 s and as 493.1 s.
   - #914 comment 7497560782 should be quoted with author and time.
   - The 6 distinct fragments should be noted.
