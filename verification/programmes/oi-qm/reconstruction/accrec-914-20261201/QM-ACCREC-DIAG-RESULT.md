# QM-ACCREC diagnostic: D1 re-observation and D2 mechanism analysis, result

**Standing.**
- This is the author record of D1 and D2 of `QM-ACCREC-DIAG-PLAN.md` rev 1. That revision answers the independent review of rev 0 (ACCEPT WITH NITS) and was completed before D1 ran.
- Owner decision: #914 comment 7310849591, `amaybaum`, 2026-12-01. It approves D1 and D2, defers D3 until D2 identifies the mechanism, and keeps H-RDY-AP as a provisional candidate. It also requires, quoted: "The diagnostic investigation must distinguish failed record formation from successful rewriting that the existing diagnostic flag cannot recognize."
- An independent review of D1 and D2 together is outstanding (plan §3).
- Nothing here changes a verdict or a premise. The AM1 replay stays NEGATIVE-SCOPED, with its text, scope and labels. The execution at `37f20899` stays Part B VOID, and Part A stands as recorded. O-ACC and O-REC are unchanged. D3 was not run.

## 1. Outcome

**D1: every control is green.** C-HASH, C-REPLAY, C-ID, C-PAR and C-FIRE pass. D1 was run twice in separate directories and gave byte-identical outputs (§8).

**D2: mechanism and block status, per READY placement.**

| | δ = 2, k = 1 | δ = 2, k = 2 |
| --- | --- | --- |
| Mechanism label (D2-c) | **M-SPILL**, extent 53 from W ∪ block at t₀+97. Radiation in AW-UNIV-3's sense from t₀+35 (extent ≥ 2) | **M-SPILL**, extent 51 at t₀+97. Radiation from t₀+38 |
| Block status (D2-e) | **DISRUPTED** | **DISRUPTED** |
| First event | Junction site (0,1,0) fires at t₀+30. In the b = 1 run its neighbours (0,0,0) and (0,2,0) are both −1; in the b = 0 run they are +1 and −1 | Junction site (1,1,0) fires at t₀+33. In b = 1 its neighbours (1,0,0) and (1,2,0) are both +1; in b = 0 they are −1 and +1 |
| Junction site leaves {−1, 0, 1} | y = +2 at t₀+33 | y = −2 at t₀+36 |
| First spill outside W ∪ block | t₀+34 | t₀+37 |
| Line residue (with-block b = 1 against free b = 1) | from t₀+38 | from t₀+41 |
| Differing sites at t₀+97 | 3 560, spread over x ∈ [−13, 54] and up to 19 sites from the line | 2 913, spread over x ∈ [−11, 52] and up to 18 sites from the line |

**Rewriting versus failed record formation (the owner's requirement).** At both READY placements the block was **destroyed, not rewritten into another quiescent state.**
- DISRUPTED rests on criterion (ii) of D2-e, firing inside the window. Block sites fire in the b = 1 run throughout the window [t₀+73, t₀+97]: 18 firings at k = 1 and 20 at k = 2; they never fire in the b = 0 run.
- Block values also leave {−1, 0, 1}. At k = 1 this happens only before the window (t₀+55–58, 63–64 and 67–69), so it is not part of the k = 1 criterion. At k = 2 it happens before the window (t₀+52–53, 71–72) and inside it (t₀+74–75), so criterion (iii) also fails there.
- No tick exists after which the block stops firing. The block sits inside a growing disturbance of the whole junction and bulk.
- So at these two placements the DESTRUCTIVE flag happens to coincide with real disruption. By F6, though, the flag would have been set by a clean rewrite as well, so it is the D1 data, not the flag, that establish this.

**Diagnostic headline (plan §5, first match): INCONCLUSIVE.** Generated text:
> "The failure mechanism at the READY placements is M-SPILL at both (δ = 2, k = 1: first firing at the junction site (0,1,0) at t₀+30; k = 2: at (1,1,0) at t₀+33), with the block DISRUPTED and a line residue spreading both ways along the line; no class statement is proved (the step that persistence of the bulk disturbance through the window prevents WRITE-HOLD for every member of the class is open); D3 not run."

DESTRUCTIVE-CLASS is not reached: D2-d stops at a named GAP (§5). NEARBY-HOLDS is not available because D3 was not run.

**Productivity (§A.31).** No DESTRUCTIVE-CLASS and no NEARBY-HOLDS, so this is a recorded non-gem. The mechanism labels and S-PAR are ELABORATING. The resonance-and-spill chain of §4 is recorded as an assumption-watch marker (§7).

## 2. D1: method and controls

**Method.** `accrec_diag_d1.py` (standard-library Python, exact integers) runs in this order:
1. It hash-checks both verdict scripts.
2. It replays `accrec_partb_am1.py` unchanged, as its own process.
3. It loads that script by path as a module.
4. It regenerates, with the module's own functions, the with-block runs b = 0 and b = 1 at (δ, k) = (2, 1) and (2, 2), together with the free runs.
5. It recomputes every scored field and records the observations O1–O6.

No label, clause or headline is computed from the observations.

| ID | Known answer | Result |
| --- | --- | --- |
| C-HASH | `accrec_partb.py` `87c9569f…`; `accrec_partb_am1.py` `abf1b000…` | PASS |
| C-REPLAY | AM1 output `2212c7d9…`, byte for byte | PASS (exit 0, `2212c7d928123ab172499848c2209b7675ccc5b1031f136743938f44b90b5c39`) |
| C-ID | Recorded fields of both placements | PASS. Both placements reproduce: CARRIER-RETAINED; contact ticks 25, 27–72; t_f = 25, t_c = 72, t_w = 73; R true; R1 true; R2 false; Departure false; DS true; R4 = 0; DESTRUCTIVE true; line residue true |
| C-PAR | Every differing (site, tick) has parity(i) + τ even | PASS at both placements, every tick, both slices |
| C-FIRE | With-block b = 0: no firings. Free b = 1: firings, all on the line | PASS. 0 and 0 firings in the with-block b = 0 runs; 130 firings in the free b = 1 run, none off the line |

Additional facts recorded (observations, not controls):
- On the with-block b = 1 runs, max |y| = 4 and Lemma 2.1's window (P4) holds. This closes F4 for the two scored runs.

## 3. D2-a and D2-b: S-PAR and the S-THR corollary

**S-PAR [P-here; from UNIV-2 §4 A1].** Take a rule of the form x_{t+1}(i) = F(x_t(j), j ∼ i; x_{t−1}(i)) on ℤ³. Two runs whose data at ticks −1 and 0 agree on the class {(i, τ) : parity(i) + τ odd} agree on that class at every tick.
- *Proof.* (i, t+1) depends only on (j, t), j ∼ i, and on (i, t−1). Neighbours have opposite parity, so all three lie in the class of (i, t+1). The claim follows by induction. ∎
- The AM1 probe changes (−11, tick −1) and (−10, tick 0). Both lie in the even class.
- C-PAR confirms the statement on the data.

**Consequences.**
1. For a probe confined to one class, R2's every-tick block-site clause needs block sites of both parities to differ, on alternate ticks.
2. At δ = 2, (0,2,0) can differ only at even ticks and (1,2,0) only at odd ticks.
3. At a site that fires in neither run, Δ(t+1) = −Δ(t−1).
4. At each frozen placement exactly one block site carries its reference in the probe's class and interacts with the signal; the other is a spectator whose even-class component starts at zero.

**Consequence (4) on the data.**
- At k = 1, the interacting site (0,2,0) first differs at t₀+34. The spectator (1,2,0) first differs at t₀+39, written from zero: current slice −1 against the reference 0.
- At k = 2, the interacting site (1,2,0) first differs at t₀+37. The spectator (0,2,0) first differs at t₀+42, written from zero.
- So the "held negation" of AM1-RESULT F3 does not arise, as D2-a(4) states.
- The spectator is written only after the junction has already left the ternary range (§4).

**D2-b (S-THR corollary) [P-here].** While the line stays ternary, an off-line site whose only nonzero neighbour is one site with |y| ≤ 1 is never written.

The firing log shows which channel is used:
- The first write is at a junction site, through channel (a): the line site and the block site beside it have equal values, so |s| = 2.
- Neither block site is written through a coincidence of two ternary neighbours. Each is written after its junction neighbour reaches |y| = 2. At k = 1, (0,2,0) has s = 2 at t₀+33 from (0,1,0) = 2 alone, its partner's current slice being 0. At k = 2, (1,2,0) has s = −2 at t₀+36 from (1,1,0) = −2.
- So the hypothesis of D2-b, |y| ≤ 1 at the neighbour, is broken first, at the junction. That is the decisive step (§4).

## 4. The mechanism

D1's firing log shows the following chain, the same at both placements up to the mirror x ↦ 1 − x and a shift of three ticks. Steps (b) and (c) are proved on paper here [P-here]. Step (a) and the observed ticks are read from D1's exact data.

**(a) Coincidence at the junction (S-THR; AW-UNIV-3's pattern).**
- At a READY placement, one junction site J sees its line neighbour w and its block neighbour b in antiphase: equal magnitude, opposite sign, so s = 0 (k = 1: J = (0,1,0), b = (0,2,0)).
- The W2 defect negates w while it passes. In the b = 1 run, w and b then carry equal values, s = ±2 and J fires.
- This is AW-UNIV-3's pattern: an off-line site whose two nonzero neighbours are equal in the b = 1 run and opposite in the b = 0 run.
- At this tick the line value is the free run's own. The with-block b = 1 line first differs from the free b = 1 line at t₀+38 (k = 1) and t₀+41 (k = 2), so the kick is caused by the arriving defect, not by any back-reaction of the block.

**(b) Resonance lemma [P-here].** In RZ, y_J(t+1) = G(s(t)) − y_J(t−1). Suppose y_J(τ−1) = 0, G(s(τ)) = g ≠ 0 and G(s(τ+2)) = −g. Then:
- y_J(τ+1) = g;
- y_J(τ+3) = −g − g = −2g, so |y_J| = 2.

*Proof.* Substitute the hypotheses into the recursion twice. ∎

- *Why it is a resonance.* A non-firing site obeys y(t+2) = −y(t), so it changes sign every two ticks. A kick of the opposite sign two ticks later adds to the site's own oscillation instead of cancelling it.
- *Its source here.* After step (a), b keeps its period-4 orbit, and the defect still holds w negated at the next same-class tick. So s changes sign from one same-class tick to the next, and the second kick lands in phase with J's oscillation.
- *Observed.* At k = 1, g = G(−2) = −1 at t₀+30 and G(+2) = +1 at t₀+32, so y_J = 2 at t₀+33. At k = 2, g = +1 at t₀+33 and −1 at t₀+35, so y_J = −2 at t₀+36.

**(c) Spill lemma [P-here].** Let a site p have exactly one nonzero neighbour, J, with |y_J| ≥ 2, and let y_p(t−1) = 0. Then p fires and y_p(t+1) ≠ 0. In the b = 0 run p stays at c, so p differs between the runs. J's neighbours (0,1,±1) (k = 1) and (1,1,±1) (k = 2) lie outside W ∪ block and have J as their only nonzero neighbour. They fire at t₀+33 (k = 1) and t₀+36 (k = 2), with s = ±2, and differ from t₀+34 and t₀+37, which are the observed first spills. (−1,1,0) and (2,1,0) also fire then, with a second nonzero neighbour. *Proof.* |s_p| = |y_J| ≥ 2, so G(s_p) ≠ 0; then use the recursion. ∎

**(d) Growth.** From these seeds the disturbance grows through the off-line bulk and along the line, at about one site per tick:
- extent from the block 17 / 15 at t₀+60, 29 / 27 at t₀+72, 54 / 52 at t₀+97;
- the line residue reaches x = 28 / 26 at t₀+72 and x = 53 / 51 at t₀+97.

The block sits inside this disturbance and keeps firing. No paper result here says whether it would ever re-quiesce.

**Readings of the frozen-scoring findings, from the data.**
- *F1.* Contact through the cap comes from both sources: off-line differences (from t₀+34 / 37) and the line residue (from t₀+38 / 41). The label CARRIER-RETAINED stands as computed. The data show neither a trapped carrier nor a passive wake. They show a junction that the carrier turns into a source.
- *F2.* R2's block-site clause fails at t₀+73, 79, 80, 82, 83, 89 and 93 (k = 1), and at t₀+78, 82, 83, 85, 92 and 96 (k = 2). These are ticks of both parities, inside a firing block: the failures reflect continued firing, not a parity artefact of a quiescent record.
- *F6.* Here the flag coincides with real disruption. In general it does not separate disruption from rewriting; D2-e does.

## 5. D2-d: class statement (attempted; GAP)

**Class, stated before the attempt** (the attempt, not the data: the class was stated after D1's data were seen, which the plan allows; this matters only if a later proof closes G1 and G2). Two-site registers at δ = 2 beside UNIV-2's W2 wire, with UNIV-2's signal, that meet the readiness precondition, and in which some junction site J sees its line neighbour and its register neighbour in antiphase on the probe's class. This class strictly contains the two observed placements.

**What the paper argument gives for the class.**
- Steps (a)–(c) need three things:
  - the free-run line values at J's line neighbour on two consecutive same-class ticks (negated, then still negated);
  - the register value staying in its orbit until the second kick;
  - J's other neighbours staying at 0 until then.
- At the two observed placements all three hold, from D1's exact data.
- For other members of the class, the first holds, because the line values come from the free run, which is the same for every member. The second and third depend on what the other junction site does before J's second kick. Paper alone does not settle that.

**GAP (two named steps).**
- (G1) For members whose second junction site can fire before J's second kick, the onset is not shown.
- (G2) For any member, the step from onset of spill to "no WRITE-HOLD under the frozen criteria" is open. It needs the bulk disturbance seeded by a site at |y| = 2 on c = 2^15 not to re-quiesce near W within the window. Nothing on `main` shows that. (UNIV-1 S3 found both oscillating and growing RZ vacuum seeds; that is context, not proof.)

An enumeration would not close G2 within this plan, and none is proposed here. DESTRUCTIVE-CLASS is therefore not reached.

## 6. Bearing on the deferred D3 (paper observation; D3's design is unchanged)

D3-AP at δ = 2, k = 0, against the frozen block:
- At site (0,2,0), D3-AP's state is (0, +1), the same as the frozen block's at k = 1. So the junction site (0,1,0) sees the same line and register values as at the frozen k = 1 placement, until something else in the junction fires.
- D3-AP differs at (1,2,0). There it puts the even-class value (−1, 0) where the frozen k = 1 block has a spectator. So its second junction site (1,1,0) also sees the line and register in antiphase, and it can fire when the defect negates the line at x = 1.
- From step (b), if (1,1,0) stays quiet until t₀+32, D3-AP reproduces the onset of §4 at (0,1,0): |y| = 2 at t₀+33, then spill. Whether (1,1,0) fires earlier and changes the second kick at (0,1,0) is not decided on paper; it is G1 for this member.

This informs the owner's D3 decision. It changes nothing in D3's design, controls or decision rule.

**Recorded prediction for D3-AP: the reviewer's hand check, fixed before any D3 run.** This is from `QM-ACCREC-DIAG-RESULT-REVIEW.md` §5. It is a hand derivation only, not a control, and it does not enter D3's decision rule. It concerns δ = 2, k = 0, the only informative phase at δ = 2.
- (0,1,0) fires at t₀+30 exactly as at the frozen k = 1 placement (s = −2), so y(0,1,0) = −1 at t₀+31.
- (1,1,0) fires at t₀+31 (s = −2: line (1,0,0) = 0, register −1, y(0,1,0) = −1), so y(1,1,0) = −1 at t₀+32.
- (0,1,0)'s second kick at t₀+32 is cancelled (s = +1, G = 0).
- (1,1,0) fires again at t₀+33 (s = +2), reaching y = +2 at t₀+34. This is the resonance lemma at the second junction site.
- (1,1,±1) spill at t₀+35.
- Expected outcome: DISRUPTED / M-SPILL at δ = 2, k = 0, and so a NEGATIVE-SCOPED D3 headline unless some δ = 1 phase (k = 1 or 3; not predicted) holds.

## 7. What is and is not established

**Established, for the two READY placements of the AM1 data (exact D1 data, all controls green):**
- the first-event chain: the junction coincidence (AW-UNIV-3's pattern), the resonant growth of the junction site to |y| = 2, the spill into the bulk, the write of both block sites only after that, and the growth through the horizon;
- the mechanism label M-SPILL, with radiation from t₀+35 / 38;
- block status DISRUPTED. The block is destroyed, not rewritten into a quiescent state;
- S-PAR and its consequences (1)–(4), confirmed on the data;
- the resonance and spill lemmas of §4 (b)–(c), as paper statements in one direction.

**Not established:**
- any class statement (G1, G2);
- whether any nearby design holds (D3 not run);
- whether the disturbance ever re-quiesces;
- anything beyond the listed data: other rules, backgrounds, registers, signals or readouts;
- readiness sourcing; anything native; #1032's requirements 2–3 or countercontrol (c); any quantum structure.

**Assumption-watch marker AW-ACCREC-RES.** S-THR's protection ("a lone unit is not transmitted") assumes ternary neighbours. Two in-phase coincidences two ticks apart at a site at rest produce |y| = 2, and a single site at |y| = 2 fires every neighbour. Any junction design in RZ that relies on S-THR for isolation must exclude a repeated coincidence at the same site while the defect passes. This applies to D3-AP and to UNIV-2's quiescent junctions alike.

The scope of the NEGATIVE-SCOPED result is unchanged. D1 and D2 explain it at the two placements; they do not widen it.

## 8. Reproduction (§A.42 item 1)

- Script: `accrec_diag_d1.py`, SHA-256 `e067fac4a62ff530801c334bfc232b7e2cc9d88af0759f041e9a3f2d63153c1b`. Python 3 standard library only. It runs in about 6 seconds.
- Command, run in the script's directory, with UNIT_DIR holding `accrec_partb.py` and `accrec_partb_am1.py` from `verification/programmes/oi-qm/reconstruction/accrec-914-20261201/` on `main` at `2bfc5671` (landed by #1697; blob-identical to `cdc695d6`): `python3 -I accrec_diag_d1.py UNIT_DIR accrec_diag_d1_output.json`. Adding `-B` gives the same output hash (the independent replay used `-B`).
- Expected output: `accrec_diag_d1_output.json`, schema `qm-accrec-diag-d1/1`, about 2.0 MB, SHA-256 `66331a32e522d57f5245ac34c4e502012d4508fb04658f99c994bdba39e9fde7`. Exit status 0. Run twice in separate directories; the outputs were byte-identical.
- Because the output is deterministic and about 2 MB, landing the script with its expected hash may be preferred to landing the output (§A.28, §A.42 item 4). That is the owner's decision at landing.

## 9. Deviations from the plan and disclosures

- **The script was revised once after its first run.** In the first version the summary field `spill_first_tick` reported the tick of maximal extent instead of the first spill, and the junction event did not list the b = 0 neighbours.
  - Both versions passed every control. The first version's output (SHA-256 `79ce6eec…`) is superseded and is not a result.
  - The revision changed only summary bookkeeping and an added record. Runs, controls and the per-tick data are unchanged.
- **A second, output-neutral revision.** The script was then set not to write Python bytecode into the unit directory when it loads the verdict script. Run twice again, it gave the same output hash, `66331a32…`.
- **O1** records, at each tick τ, the current-slice differences. These cover both slices, because the previous slice of state τ+1 is tick τ; the previous-slice differences at τ = −1 are covered by C-PAR.
- **O3, two first-firing records.**
  - The plan's literal "first firing that differs between the with-block runs" is the signal's own launch at t₀ (line sites −11 and −9), because the b = 0 run carries no signal. It is recorded.
  - A second record was added: the first firing that differs between the with-block b = 1 run and the free b = 1 run, which is the first event caused by the junction. §4 uses this one.
- **Line-residue class (D2-c): not decidable by the fixed classes.** At the horizon the residue extends over x ∈ [−11, 53] (k = 1) and [−9, 51] (k = 2), well beyond |x| ≤ 6, so L-STUCK fails. Whether the defect itself continues cannot be separated from the spreading disturbance, so L-PASS is undecided. It is reported as such and not forced into a class.
- **DN8** (narrowing AM1-RESULT's prose on DESTRUCTIVE) is left to the coordinator with the landing.

## 10. Off-`main` references (§A.42 item 8)

| Reference | Attached to | Classification |
| --- | --- | --- |
| Both verdict scripts and the AM1 output (`cdc695d6` on the research branch) | Every D1 premise | **Support on `main`**: landed at `2bfc5671` (#1697), blob-identical to `cdc695d6` |
| `b55fe292` (plan rev 0) on the research branch | Plan provenance | Provenance only |
| #914 c.7310538625 (`amaybaum`, 2026-12-01T12:01:54Z), c.7310849591 (`amaybaum`, 2026-12-01) | Authorization; approval of D1–D2; the rewriting requirement | Provenance (owner records), quoted |
| UNIV-2 §4 A1 and AW-UNIV-3; UNIV-1 Lemmas 2.1 and 2.2, S3 | S-PAR, D2-b, §4 and §5 context | Support on `main`. S-PAR and the lemmas of §4 are proved here |
