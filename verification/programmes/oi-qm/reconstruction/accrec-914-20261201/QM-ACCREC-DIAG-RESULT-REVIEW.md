# Independent review: QM-ACCREC diagnostic D1/D2 results (`80f5d3c0`)

**Standing.** Independent non-author review of D1 and D2 together, as plan §3 and the owner's condition for D3 (#914 c.7311649715) require.
- **Objects.** All on `research/accrec-914-20261201` at `80f5d3c06`:
  - `QM-ACCREC-DIAG-PLAN.md` (rev 1);
  - `QM-ACCREC-DIAG-RESULT.md`;
  - `accrec_diag_d1.py`.
- **Limits.** Read-only, with no GitHub write. I re-ran only the D1 script. Everything else is reading and hand algebra, shown below.
- **Status of this review.** It is a model review: evidence of review, not independent mathematical verification (§A.46 item 8).

**Verdict: ACCEPT WITH NITS.** D1/D2 can be accepted, and the condition for D3 is met.
- D1 is observation only, and all five of its controls pass on replay.
- D2's lemmas, S-PAR consequence (4), the M-SPILL label and the DISRUPTED status are correct and supported by the data.
- The class statement is honestly a GAP.
- Rev 1 applies DN1–DN9. The writer's correction of DN1's parity is right, and my DN1 was wrong on that point.
- D3 is ready to run as designed. My hand check (§5) predicts that it will probably reach the same resonance at the *other* junction site, about one tick later. The owner should see this before deciding.

## 1. D1 replay and observation-only status (check 1)

**Replay.**
- I wrote `accrec_partb.py` and `accrec_partb_am1.py` from `main` at `2bfc5671` (an ancestor of `origin/main`) to a fresh UNIT_DIR. Their hashes are `87c9569f…` and `abf1b000…`.
- I took `accrec_diag_d1.py` from `80f5d3c0` (SHA-256 `e067fac4…153c1b`).
- `python3 -I -B accrec_diag_d1.py UNIT_DIR out.json` exited 0 with "all controls pass" in 6.3 s.
- The output's SHA-256 is **`66331a32e522d57f5245ac34c4e502012d4508fb04658f99c994bdba39e9fde7`**, which matches.
- UNIT_DIR afterwards held only the two scripts. No bytecode and no replay output were left there.

**Observation only.** I read the controls section of the script (lines 56–200):
- *C-HASH* checks both verdict scripts.
- *C-REPLAY* runs the AM1 script unchanged, as its own process, into a temporary path. It compares the output with `2212c7d9…`.
- The module is then loaded by path. Its `main` is guarded, so loading runs nothing.
- Every trajectory comes from the module's own `initial` and `run`.
- *C-ID* uses the module's `score` and a verbatim copy of `main`'s DESTRUCTIVE and line-residue expressions. It compares all recorded fields with the replayed output.
- *C-PAR* checks every differing site against the parity class, including tick −1 from state 0's previous slice.
- *C-FIRE* finds 0 firings in the with-block b = 0 runs, and 130 in the free b = 1 run, none of them off the line.
- No label is computed from the observations, and nothing is written into UNIT_DIR.

All five controls pass.

**The two disclosed revisions are harmless.** The first revision changes only summary bookkeeping and adds a record of the b = 0 neighbours. The second sets `sys.dont_write_bytecode` and does not change the output. Neither touches a run, a control or the per-tick data, and the superseded output is not cited as a result.

## 2. D2 (check 2)

All checks were made against the replayed output.

**S-PAR consequence (4) is correct.** At each frozen placement exactly one block site carries its reference values in the probe's class. On the data:
- k = 1: the interacting site (0,2,0) first differs at t₀+34; the spectator (1,2,0) is written from zero at t₀+39.
- k = 2: the interacting site (1,2,0) first differs at t₀+37; the spectator (0,2,0) is written at t₀+42.

So F3's negation scenario does not arise, as consequence (4) says.

**Step (a), the coincidence at the junction, is confirmed.**
- At k = 1, the first junction firing (with-block b = 1 against free b = 1) is at (0,1,0), t₀+30, with s = −2. Its neighbours there are (0,0,0) = −1 and (0,2,0) = −1. In the with-block b = 0 run they are +1 and −1 (s = 0). In the free run, s = −1.
- At k = 2 it is the mirror image: (1,1,0) at t₀+33, s = +2.
- The with-block line equals the free line until t₀+38 (k = 1) and t₀+41 (k = 2).

**The resonance lemma is correct.** From y(t+1) = G(s(t)) − y(t−1), with y(τ−1) = 0, G(s(τ)) = g and G(s(τ+2)) = −g:
- y(τ+1) = g;
- y(τ+3) = −g − g = −2g.

The data agree. At k = 1, (0,1,0) is −1 at t₀+31 and +2 at t₀+33, with G(−2) = −1 and G(+2) = +1. The lemma is one-directional and does what the record claims.

**The spill lemma is correct.** Let p have J as its only nonzero neighbour, with |y_J| ≥ 2 and y_p(t−1) = 0. Then |s_p| ≥ 2, so G ≠ 0 and y_p(t+1) ≠ 0. In the b = 0 run p stays at c.

The data agree:
- At k = 1, (0,1,±1) and (−1,1,0) differ at t₀+34, all at distance 1 from W.
- The first spill site at distance ≥ 2 appears at t₀+35 ((−1,1,±1)). For k = 2 it is at t₀+38.

So "M-SPILL; radiation (extent ≥ 2) from t₀+35 / 38" is exact. M-SPILL is the correct first match, because a site outside W ∪ block differs.

**D2-e: DISRUPTED is supported.**
- (i) holds: block sites differ at 18 and 19 window ticks.
- (ii) fails: block sites fire in the b = 1 run inside the window, 18 times at k = 1 and 20 times at k = 2. In the b = 0 run they never fire.
- `block_quiet_from_tick` is null.

DISRUPTED rests on (ii). The non-ternary block values the record also cites lie before the window at k = 1 (t₀+55 to 69); only at k = 2 do some fall inside it (t₀+74, 75). That is nit RN-D1 below. The conclusion "destroyed, not rewritten", scoped to the horizon, is correct.

## 3. The class statement (D2-d; check 3)

The GAP is honest.
- The class is stated and is strictly larger than the two observed placements.
- G1 is correctly named: the second junction site may fire before J's second kick. §5 below shows that this happens for D3-AP.
- G2 is correctly named: no result shows that the spilled bulk fails to re-quiesce near W.
- No enumeration was run.

The disclosed departures are acceptable:
- *O3.* A second first-firing record was added, because the plan's literal comparison is with the signal's own launch.
- *O1.* Current-slice coverage is enough under the tick convention.
- *Line residue.* Its classification is left undecided rather than forced into a class.

## 4. Plan rev 1 against DN1–DN9 (check 4)

All nine are applied, as its §11 states. I checked the rev 0 → rev 1 diff.

DN1's parity: the writer's assignment is correct. The null class is odd k at δ = 2 and **even k at δ = 1**.
- At δ = 1 the register sites (0,1,0) and (1,1,0) have parities 1 and 0.
- State 0 puts current +1 at (0,1,0) at tick 0, and previous −1 at (1,1,0) at tick −1. Both are in the odd class, the class without the probe.

My DN1 said "the same at δ = 1". That was wrong about which k are null, and the plan's structural expectation and null-class countercontrol now state it correctly. DN2 (the sidecar verdict) and DN5 (a single replay) are implemented as described.

## 5. Readiness of D3, and the writer's onset note (check 5)

**Procedurally, D3 is ready.** Its design was fixed before D1. The sidecar verdict, C-OVR, the null-class countercontrol, D1's controls and the pressure test are all specified, and its decision rule is fixed.

**Hand check of the writer's G1 question for D3-AP at δ = 2, k = 0** (the only informative phase at δ = 2):
- The register is r = −w_b0 at both sites, in the probe's class.
- Line values are read from D1's exact data (frozen k = 1), where the with-block line equals the free line until t₀+38.
- Junction site (0,1,0) fires at t₀+30 exactly as in the frozen k = 1 placement, since (0,2,0) carries the same state: s = −1 − 1 = −2, so y = −1 at t₀+31.
- Second junction site (1,1,0) at t₀+31: line (1,0,0) = 0 in b = 1, r₁ = −w_b0(1) = −1, and y(0,1,0) = −1, so **s = −2**. It fires and y(1,1,0) = −1 at t₀+32.
- (0,1,0) at t₀+32: line +1, r₀ = −w_b0(0) = +1, y(1,1,0) = −1, so s = +1 and G = 0. **The second kick at (0,1,0) is cancelled**; it only oscillates, giving y = +1 at t₀+33.
- The line site (1,0,0) at t₀+32 has s = 1 instead of the free run's 2, so it is 0 at t₀+33 instead of +1.
- (1,1,0) at t₀+33: line 0, r₁ = −w_b0(1,33) = +1, y(0,1,0) = +1, so s = +2 and G = +1. Hence **y(1,1,0) = 1 − (−1) = 2 at t₀+34**: the resonance lemma with g = −1, at the second junction site.
- (1,1,±1) then have (1,1,0) as their only nonzero neighbour, and they spill at t₀+35.

I also checked the sites this step could affect: (2,1,0), (1,1,±1), (−1,1,0), (0,1,±1) and (1,2,0). Each stays quiet or in its orbit through t₀+33.

**Prediction (hand only; the run decides).** At its one informative δ = 2 phase, D3-AP is expected to reach |y| = 2 at the *other* junction site at about t₀+34 and then spill. That means DISRUPTED / M-SPILL and probably a NEGATIVE-SCOPED headline for D3. This is the AW-ACCREC-RES pattern: two opposite-G coincidences two ticks apart at one site. The anti-phase design makes *both* junction sites coincidence detectors, and the 3-site defect reaches them on consecutive ticks, so the design does not exclude repeated coincidence.

**For the owner, not decided here.**
- D3 is cheap: about 5 minutes and a fixed design.
- Running it would test this prediction and the null-class countercontrol, and it would decide δ = 1 (k = 1, 3), which neither the writer nor I have predicted.
- Not running it leaves D3-AP as an untested provisional candidate, with this hand expectation recorded.
- A redesign that suppresses repeated coincidence would be a new alternative chosen after D1/D2. Under the plan it needs disclosure and separate approval.

## 6. Findings (all nits)

- **RN-D1.** D2-e for k = 1: state that DISRUPTED rests on in-window firing (criterion (ii)). The non-ternary block ticks quoted for k = 1 precede the window.
- **RN-D2.** In §8 of the result, give the reproduction with UNIT_DIR holding the scripts from `main` (`2bfc5671`, blob-identical to `cdc695d6`). Note that the command with or without `-B` gives the same hash; I replayed with `-B`.
- **RN-D3.** Record §5's hand expectation for D3-AP alongside the result's §6, marked as a reviewer's hand check, before any D3 run. That fixes the prediction in advance.
- **RN-D4.** The class in D2-d was stated after D1's data were seen. The plan allows this, but the text should say so. It matters only if a later proof closes G1 and G2.
