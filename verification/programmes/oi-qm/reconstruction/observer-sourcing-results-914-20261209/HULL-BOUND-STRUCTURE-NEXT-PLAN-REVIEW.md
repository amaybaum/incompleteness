# Independent plan review: prep-successor.md (structural form of the hull bound, F_q comparator)

Reviewer: independent, non-author. Read-only. Scratch checks only in `an unretained reviewer file`
(one control identity, `ht.py`: `M^{qL/2} = E^{L/2}` on all 64 basis vectors at q = 3 and q = 5,
both true; no holdout case was computed). The planner's probes in `an unretained planning file` were read
as source only, to audit holdout integrity, and are not used as evidence.

## Verdict

**ACCEPT WITH REQUIRED CHANGES.** The question is decidable, inside the predecessor's own open
item, adopts no premise, and the cited kernel and predecessor facts check out. Two defects are
blocking: the holdout set is partly contaminated by the planner's own scratch runs (and the
disclosure cannot be audited), and one NEGATIVE clause hard-codes an expected outcome rather than
reading the frozen statement. The productivity case must also be restated against §A.31.

## Facts verified

- Predecessor at `7d67ac5d` (PR #1864 branch), read by commit: verdict NEGATIVE (hull-bound), 720
  certificates, C5 passes at 36 horizons, ablation 36/60, `M^48 = E^16`, light-cone-only
  certificates at `T ∈ {1, 46–49, 94–96}`, per-load strings of `R_out` at 44–53, table digest
  `d63659d5…b11b`, and the statement "horizon-uniform argument for R_out is open". All as cited.
  `R_out` = sites 10–22 = `R_{>9}`, and `R_out + 16 = [−6, 6]` = radius `15 − a` at a = 9. Correct.
- Kernel theorems at `origin/main`: `half_turn_back`, `supp_period`, `MM6_ring`, `MM6_whole_ring`,
  `region_holds_iff` and `least_region` are in `meas-move-914-20261207/lean/MeasMove.lean`.
  `ring_half_turn` is **not** declared there: it is R3-2 in
  `observer-foundations-1794-20261206/lean/ObsFoundRecord.lean:2688` (imported via `MeasRec`, which
  defines `ringφ = leap (waveHom 1 L q 1)`). Its statement is
  `(ringφ L q)^[q*L/2] x i = x (i + L/2)` for even L and odd q, both slots. `leap F (p, c) = (c, F c − p)`
  (`OIBridge/SecondOrderCircuit.lean:67`), which matches `M(p, c) = (c, Ac − p)` slot for slot. The
  identity is an operator identity, so it reads the same way for recording and loading; since
  `E^{L/2}` is an involution the direction of the shift does not matter. CP-HT is therefore a
  direct corollary, with no paper proof needed.
- F1 and F2. #914 c.7463632907 and #866 c.7463633294 (owner `amaybaum`, 2026-12-06) adopt the
  criterion "every component evolves under the same substratum update, with no separate law,
  external observer or private access". Under it a loader is part of the evolving configuration,
  so loading at several times is one trajectory, which the predecessor's single-time
  statement already covers. F1 holds. #866 c.7464081167 approves MEAS-EXIST, which decides
  whether arranged configurations pass the existence criterion. F2's deferral to it is correct.
  Neither exclusion is relied on beyond that.
- Execution authority cited for the predecessor (#914 c.7578003806, item A) exists. It authorizes
  the predecessor only, not this plan. The plan says so.

## Findings

**B1 (blocking): holdout contamination; the disclosure cannot be audited.** `probe5.py` evaluates
regions `a ∈ {9, 8, 7, 5, 4}`, and `probe4.py` evaluates `{8, 7, 6, 5, 3}`. Both take `q` from argv, and
no run log is kept. The disclosure's sentence "for a ≤ 4 an additional family with period 32
appears" and its q = 5, 11 windows show that a = 4 was run, at least at q = 3 and probably at q = 5 and 11.
H3 (a = 4 at q ∈ {3, 5, 7}) is therefore not a holdout at q = 3, and probably not at q = 5. The
§7 checkpoint "disclosure lists every scratch case; H1–H3 disjoint" fails, because a = 4 is not
listed. For H2: the probes print only full passes (`'11111111'`), so the per-load strings are unseen.
But the full-pass content of `R_out` at q ∈ {5, 7} ("no pass") and of `R_{>8}` at q = 5 is known.
H2 is therefore a partial holdout, and the plan must say so. H1 (q ∈ {13, 17}) is clean if the planner
never ran those values, which cannot be checked from the files.
*Required:* (a) the planner lists every exact `(script, q)` invocation that was run, and the
plan states that list; (b) H3 becomes a = 4 at q ∈ {13, 17}, plus q = 7 only if (a) shows that
probe5 was never run at q = 7; (c) H2 is labelled a partial holdout whose full-pass entries were
seen, or it moves to q ∈ {13, 17}; (d) the planner's conjectured window
`qL/2 + [1 − (8 − a), 2 + (8 − a)]` stays an unlabelled conjecture. As written it is treated
correctly, as a conjecture and not an input. The frozen step-6 statement must carry its own
derivation of the window and must not cite the scratch numbers.

**B2 (blocking): the NEGATIVE rule smuggles in an expected outcome.** "…or `R_out` passes at some
horizon for some holdout q" fires whatever the frozen statement predicts. If the derived statement
predicts a nonempty a = 9 window for some q, a pass would confirm it, not refute it. *Required:*
delete the clause, or reword it as "a = 9 prediction contradicted". Every NEGATIVE trigger must be a
mismatch with the frozen statement.

**B3 (blocking, record): stale predecessor citation.** The plan says the result is "not yet
committed". It is at `7d67ac5d`. *Required:* cite commit `7d67ac5d` and the result file's
SHA-256, and drop the "execution starts only once…" condition, which is now discharged. Correct the
`ring_half_turn` location (ObsFoundRecord R3-2, consumed by MeasMove) in §3 and §4.

**N1 (non-blocking, important): productivity and yield overstated (§A.31, §A.47).** At q = 3,
coverage of every horizon and every `R_{>a}` is obtainable by exhaustive finite computation (96
horizons × 16 regions), and the predecessor already constrains every single-time embedded loader
outside the hull at every horizon. A structural proof at q = 3 alone is an explanation. Under §A.31 it is
coherence-grade unless it yields (i) a statement uniform over all odd q, which infinitely many cases
make strictly stronger than any certificate table, or (ii) a uniform middle-regime argument. The
§1 claim that the rule gives "a constraint those lanes can apply directly" also conflicts with §8,
which confines any result to this ring, layout, `u_0`, loads and rows. *Recommended:* add an explicit
§A.31 productivity test fixed in advance. Gem iff the frozen statement is proved uniformly in odd
q (at least near-cone and near-antipode), or proves the middle regime. Otherwise record the
result as ELABORATING/CONFIRMING. Restrict the §1 yield claim to the lanes that share this exact
interface.

**N2 (non-blocking): scope of the F_q comparator against the excluded scale-dependent study.**
The excluded study's text is unavailable (BRIEF). Its visible parent, #1838 (OI-SCALE-1), concerns
observational scale, precision and interaction resources, not the substratum alphabet. A field
comparator with L, layout and rows fixed, and no physical status, is a robustness test of a proof's
arithmetic dependence, not a scale study. I judge the overlap weak. Without the comparator,
the plan has almost no genuine holdout power: at q = 3 the a = 4–8 full-pass sets are already known.
So the comparator plan is scientifically the better choice. S4 is an adequate escape. Its fallback
holdout ("q = 3 per-load strings for a ∈ {4, …, 8}") must, however, state that only the per-load
strings, not the full-pass sets, are unseen. Under S4, a POSITIVE verdict should be capped at PARTIAL
or labelled as having reduced holdout power.

**N3 (non-blocking): K1 wording.** A new solver will not reproduce the predecessor's table bytes
unless it emits the same schema. State K1 either as a rerun of the predecessor's own script at
`7d67ac5d` (digest `d63659d5…`), or as an equality of canonical content field by field.

**N4 (non-blocking): proof verification.** A holdout match checks predictions, not the proof. The
result review must check each regime's paper proof line by line. The step-8 Lean is optional and
must not be cited as support unless it builds in CI.

**N5 (non-blocking): over F_q, u_0 and the loads.** CP-R must state the load alphabet over F_q
(`d_i ∈ F_q` or `{0, 1, 2}` embedded) and confirm that the rows and the kernel K, which are integer formulas, have the
stated rank for each q. K differs with q, and K3 relies on it.

## Exact required changes

1. Add the planner's exact list of scratch invocations `(script, q)` to the §1 disclosure. Move H3 to
   q ∈ {13, 17} (plus q = 7 only if that list proves it was not run). Label H2 as partial, or move it to
   q ∈ {13, 17}. Update the §7 holdout checkpoint to check against the list.
2. Replace the second NEGATIVE trigger with "a frozen a = 9 prediction contradicted".
3. Cite the predecessor at `7d67ac5d` with the result's SHA-256, and fix the `ring_half_turn`
   attribution.
4. (Recommended) Add the §A.31 productivity test of N1, restrict the §1 yield sentence, and apply
   N2's S4 cap and the K1 wording of N3.

## Re-check of Revision 1

The revised plan has SHA-256 `7124bae3974db637bda94f40dfcffc46c0ae0e11a53419a017c8661b92a65b81`. I compared it
against `probe-prep/prep-successor.v0.md` and against the five probe scripts. I ran no holdout case.

- **B1: resolved.** The disclosure list matches what the scripts can compute:
  - `probe.py` has `P = 3` hard-coded. It computes the Krylov rank, the per-load string at `T = 20`,
    and the two-time search with `T_1 ≤ 48`, `T_2 ≤ T_1 + 48`, breaking at the first pass.
  - `probe2.py` executes `probe.py`, so it runs at q = 3. Its `T` values come from the command line.
  - `probe3.py`, `probe4.py` and `probe5.py` read `q = int(sys.argv[1])` with no default.
  - The region sets match the code: `{R_out, R^J_1}`, `a ∈ {8,7,6,5,3}` and `a ∈ {9,8,7,5,4}`.
  - Only `probe.py` prints per-load strings.

  The listed q values per script (`{3,5,7}`, `{3,5}` and `{11}`) agree with every number in the
  original disclosure. They are the planner's own statement, because no run logs exist. H1, H2 and
  H3 are now all at q ∈ {13, 17}, which appear nowhere in the list. The §7 checkpoint checks the
  holdouts against the list, and step 6 is barred from citing any scratch number.
- **B2: resolved.** Every NEGATIVE trigger is now a mismatch with the frozen statement.
- **B3: resolved.** The SHA-256 values cited for the predecessor's result and review match
  `git show 7d67ac5d:…`. The §A.42 item 8 off-main note is accurate. The `ring_half_turn` attribution and
  the slot-convention statement are now correct.
- **Non-blocking items:** N1–N5 are addressed as recommended. The binary load alphabet
  `d ∈ {0,1}^8` matches the predecessor. One minor point, not blocking: CP-R should also state the
  stock alphabet over F_q (`k_± ∈ F_q`) and how CP1's closed-form reference is regenerated for each q.
- **No new blocking problem was introduced.**

**Final verdict: ACCEPT.**
