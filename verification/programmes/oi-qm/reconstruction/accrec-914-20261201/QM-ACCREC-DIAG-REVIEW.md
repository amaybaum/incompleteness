# Independent review: QM-ACCREC record-failure diagnostic plan (draft rev 0)

**Standing.**
- Independent non-author review of `QM-ACCREC-DIAG-PLAN.md` at `b55fe292eda29cd53d324e2aefdb15fe03fbcd7e` (branch `research/accrec-914-20261201`).
- Checked against:
  - `QM-ACCREC-AM1-RESULT.md` and `accrec_partb_am1.py` at the same commit;
  - UNIV-2 `RESULT.md` §4 (A1, AW-UNIV-3) on `main` `29e3f44b`;
  - the owner authorization #914 c.7310538625 (`amaybaum`, 2026-12-01T12:01:54Z), read by GET.
- Read-only. No GitHub write. Nothing was run. The only working is hand checks of stated claims on RZ, shown below.

**Verdict: ACCEPT WITH NITS.**
- D1 is observation only, and its controls make it unable to alter or rescore an earlier verdict.
- S-PAR is correct, fixed in advance and stated in one direction.
- The mechanism labels are exhaustive and first-match.
- F6 is correct.
- The §A.42 item 8 gap is stated honestly.
- D3's anti-phase register has a physical motivation from S-THR that does not depend on D1. Its choice after the AM1 negative is disclosed, and H-RDY-AP is stated as provisional.

Two points should be fixed before the owner approves D3:
- **DN1.** S-PAR's component decomposition predicts that half of D3's grid is structurally null. That must be pre-registered now.
- **DN2.** D3's wrapper would emit the frozen script's headline and labels (H-RDY, "AM1"), not D3's own.

Neither point affects D1.

## 1. D1 adds observation only (check 1)

The guarantees hold.
- **The scripts are untouched and the verdicts re-derived.** C-HASH checks that the two verdict scripts are unchanged. C-REPLAY regenerates their recorded outputs byte for byte.
- **No new rule code.** D1 loads `accrec_partb_am1.py` by path (its `main` is guarded by `__name__`, line 407) and uses the module's own `initial`, `run`, `reference` and `score`.
- **C-ID ties D1 to the scored runs.** It recomputes every recorded placement field and must match the replayed output, so the observed trajectories are the scored ones. A mistake in copying the two inline expressions of `main` (DESTRUCTIVE at lines 348–357, line residue at 358–362) would fail C-ID.
- **No feedback path.** No label is computed from D1's observations, and §6 bars any reapplication of the frozen rules.
- **C-PAR and C-FIRE can fail.**
  - C-PAR's known answer follows from the rule's dependency structure: (i, t+1) depends on (j, t) for j ∼ i and on (i, t−1), and all of these share the parity of parity(i) + t + 1. Any slip in slice or tick bookkeeping breaks it.
  - C-FIRE's "empty" half follows from readiness: a firing site at a READY placement would deviate from the reference, whose every site obeys y(t+1) = −y(t−1).
  - C-FIRE's "non-empty, on the line" half also holds. A run without firings has period 4, but the K1 defect translates, so firings must occur. They stay on the line because an off-line site has at most one line neighbour, with |y| ≤ 1.
- **O6 closes F4.** It records the maximum |y| and P4 on the scored b = 1 runs.

**DN5 (nit, §A.41).** C-REPLAY of `accrec_partb.py`, the VOID frozen-data execution, adds nothing to D1. D1 neither loads nor observes it, and C-HASH already shows it is unchanged. Replaying the AM1 script alone is sufficient.

## 2. D2: S-PAR and the mechanism labels (check 2)

**S-PAR is correct and directional.** For any rule of the form x_{t+1}(i) = F(x_t(j) : j ∼ i; x_{t−1}(i)), the class parity(i) + τ is preserved, because neighbours have opposite parity. So data that agree on one class at ticks (−1, 0) agree on it for all time. That is UNIV-2 §4 A1, which is on `main`.

The AM1 probe flips (x = −11, tick −1) and (x = −10, tick 0). Both have parity(i) + τ even, so differences arise only on the even class.

Consequences (1)–(3) are correct:
- (2): at δ = 2, (0,2,0) can differ only at even ticks and (1,2,0) only at odd ticks.
- (3): at a site that fires in neither run, Δ(t+1) = −Δ(t−1).

Consequence (1) needs one qualifier (DN3).

**The mechanism labels M-RAD, M-TRAP, M-QW and M-ERASE** are fixed now, applied first-match, and exhaustive: once M-RAD and M-TRAP are excluded, the block either differs at some window tick or it does not.
- The label "radiation" also covers a single-site spill next to W. For example, (0,1,±1) and (−1,1,0) at δ = 2 lie outside W ∪ block. That is a broader meaning than AW-UNIV-3's "outside the junction neighbourhood" (DN6).
- D2-b's S-THR corollary is correct in its stated direction, while the line stays ternary.
- D2-d is well guarded: the class must be stated in advance and be strictly larger than the two observed placements, and a proof that needs an enumeration is reported as GAP.

**DN3 (nit).** Consequence (1), "a register whose sites all have one parity cannot meet R2", holds for a probe confined to one class. The AM1 probe is, but the general sentence should carry that hypothesis.

**DN4 (nit; sharpens the writer's own F3).** By S-PAR, the frozen block's reference values at each site live in one class. That class is the even class for exactly one of the two sites at each k: (0,2,0) for odd k, (1,2,0) for even k. Any difference lives in the even class. A difference that negates the reference at the odd-class site is therefore impossible for this probe. AM1-RESULT F3's "held negation" scenario cannot arise from it, and D2 should say so rather than "sharpen" F3.

The same fact explains AM1's structure.
- At each READY placement exactly one block site interacts with the wire.
- The other site is a spectator in the probe-free class. Its values cannot affect the signal's class, as UNIV-2 A1 states: "values in the other component cannot affect whether a signal-component turn occurs".
- R2 can then be met only if the spectator site's even-class component, initially zero, is written as well.

## 3. D3: the anti-phase register (check 3)

**Motivation.** The S-THR argument is sound and does not depend on D1. I checked it by hand. The register is the negative of the AM1 wire's sites x = 0 and 1 at t₀: (0, +1) and (−1, 0), which `BLOCK0 = ((0,1),(−1,0))` encodes in the script's (prev, cur) convention. At δ = 2, k = 0, each junction sum w(x,t) + r(x,t) is 0 in the undisturbed evolution, and the defect makes it ±2 exactly where it passes.

The plan's hand expectation at δ = 2 is also correct:
- k = 1: sums w(t) − w(t+1), each ±1;
- k = 3: sums w(t) + w(t+1), each ±1;
- k = 2: the sum is 2w, NOT-READY.

The choice after the AM1 negative is disclosed, the design is fixed before D1, and only one alternative is run. That is not a parameter search. One overstatement: the "two-site piece of a negated W2 segment" is not UNIV-1 E6's verified segment. Its quiescence follows from |s| ≤ 1 (each site's sum is its partner's value), the same point as RN1 in the earlier review (DN7).

**DN1 (should be fixed before D3 is approved): S-PAR makes the odd-k phases structurally null.**
- The register's state-0 values both lie in the even class: (0,δ,0) has current +1 at tick 0, and (1,δ,0) has previous −1 at tick −1, both with parity(i) + τ even when δ = 2.
- For odd k the whole register shifts into the odd class, which neither the wire nor the probe occupies.
- By UNIV-2 A1, the even-class evolution of a with-block run is then identical to the free run's. That leaves no W-difference at any tick, so a READY odd-k placement is necessarily NO-WRITE. The same argument applies at δ = 1.
- So at δ = 2 the only informative phase is k = 0, since k = 2 is expected NOT-READY. ROBUST, which needs two WRITE-HOLD phases at one δ, is then unreachable at δ = 2.
- My hand check at δ = 1, k = 0 and 2 suggests both may be READY: every junction and wire sum stays within {−1, 1}. δ = 1 is not predicted in the plan, and the run decides it.
- The plan should state this before approval, in D2-a as consequence (4) and in D3's expectation. The null phases then become a built-in countercontrol: a WRITE-HOLD at an odd k would show an error. Without the statement, a reader of the D3 headline would not know that half of the grid could not have passed.

**C-OVR and the faithfulness of the wrapper.**
- C-OVR shows that loading the module and calling `main` is an identity: the output reproduces `2212c7d9…`.
- The override's reach can be read off the code. `BLOCK0` (line 87) is read only inside `block_state` (line 95), at call time. No default argument or derived constant captures it at import. So `initial`, `reference`, K2, readiness and the DESTRUCTIVE expression all see the override.
- K2 under the override is a real check: run and reference would disagree if any path kept the old block.

The wrapper is faithful. Its output is not correctly labelled, though.

**DN2 (should be fixed before D3 is approved).** Under the override, `main` writes:
- `schema: qm-accrec-partb-am1/1` and `"amendment": "AM1"`;
- `plan` pointing to the frozen plan;
- the frozen headline and verdict text, "RECORD at RR-AVAILABLE[H-RDY, H-BG] … writes into the ready block…", naming H-RDY, not H-RDY-AP;
- every WRITE-HOLD tagged DESTRUCTIVE (see DN8).

The plan's D3 decision rule has its own texts, but nothing generates them. *Fix:*
- The wrapper writes a sidecar, or an envelope, recording the override, the C-OVR result and the D3 headline, computed by D3's own first-match rule from the module's placement labels.
- The D3 note quotes only that text.
- The module's `headline` and `verdict_text` fields are marked as not being D3's verdict.

**H-RDY-AP** is stated as a provisional, posited hypothesis under §A.29, with:
- the NSC-3/NSC-5 exception;
- a pin cost of at least 64 bits;
- sourcing left open;
- a challenge path (satisfiability, untested necessity, eliminability);
- a ceiling of `RR-AVAILABLE[H-RDY-AP, H-BG]`, never SOURCED.

Correct.

## 4. The writer's findings (check 4)

- **F6 is correct.** `entry["DESTRUCTIVE"] = not orb` (line 357), where `orb` compares the b = 1 block's current slice with the block's own reference orbit at every tick. At a READY placement the b = 0 block equals that reference. R2's block-site difference therefore sets the flag, and the label `'STATE-CHANGE'` (line 376) is unreachable.
  - **DN8 (nit; correct forward).** AM1-RESULT §3.2 and §4 describe the flag as "the block leaves its period-4 orbit" and "takes the block off its period-4 orbit … does not leave holding a clean difference". By F6 the flag shows only that the b = 1 block differed from its reference at some tick. That author record awaits its result review, so its prose should be narrowed now (§A.27, §A.30). This changes no label: the flag's value stands, and only its gloss changes. D3's pressure test (a)–(b) supplies the separation the flag cannot, but a D3 WRITE-HOLD would still print DESTRUCTIVE (DN2), so the D3 note must state F6's meaning.
- **R2's parity precondition** (D2-a(1)–(2)) is correct, with DN3's qualifier, and DN4 strengthens it.
- **The §A.42 item 8 landing gap** is correctly classified. The scripts, outputs and frozen records the plan depends on exist only on the branch, so they are support off `main`, which is a gap. They must land no later than the diagnostic's records, and OQ-L puts that to the owner. The authorization can now be quoted with its time: `amaybaum`, 2026-12-01T12:01:54Z (DN9).

## 5. Proportionality and the #1032 boundary (check 5)

- **Proportionate.** D1 is about 20 runs of the existing exact evaluator, under 5 minutes. D2 is paper. D3 is optional, one alternative, and reuses the frozen grid and criteria. No checker, gate or workflow is added. This matches "focus on the failure mechanism and physically motivated alternatives rather than an extensive parameter search". One redundancy remains (DN5).
- **The #1032 boundary** in §6 is correct and consistent with the owner's earlier OQ-4 ruling. The work runs under #914, coordinated with #1032. A D3 positive would still meet neither requirement 2 nor requirement 3, and would remain conditional on countercontrol (c), which is H-BG itself. NRR-1, O5, the classical-retention lead and cross-read coherence are not reopened.
- **The accepted negative is preserved.** The scope, text and labels of NEGATIVE-SCOPED stand, the VOID at `37f20899` stands, and Part A stands.

## 6. Findings

| # | Severity | Finding |
|---|---|---|
| DN1 | fix before D3 approval | S-PAR / UNIV-2 A1: for odd k the anti-phase register lies wholly in the probe-free class, so READY odd-k placements are necessarily NO-WRITE, and ROBUST is unreachable at δ = 2. Add this as D2-a(4) and to D3's expectation, and use the null phases as a countercontrol |
| DN2 | fix before D3 approval | The wrapper's output carries the frozen schema label, "AM1", the H-RDY headline and verdict text, and the forced DESTRUCTIVE tag. Generate D3's headline by its own rule in a sidecar that records the override and C-OVR; mark the module's headline as not D3's verdict |
| DN3 | nit | D2-a(1) needs "for a probe confined to one class" |
| DN4 | nit | By S-PAR, F3's negation scenario cannot arise from this probe. Each frozen placement has one interacting block site and one spectator. State this rather than "sharpens F3" |
| DN5 | nit | Drop C-REPLAY of the VOID frozen-data script; C-HASH suffices (§A.41) |
| DN6 | nit | The label M-RAD also covers single-site spill next to W; rename it (for example M-SPILL) or report its extent beside it |
| DN7 | nit | The register is motivated by, but is not, UNIV-1 E6's verified segment; its quiescence follows from \|s\| ≤ 1 |
| DN8 | nit, correct forward | AM1-RESULT §3.2 and §4 overread DESTRUCTIVE as "leaving the orbit"; narrow the prose per F6, keeping the flag's value; the D3 note must carry F6's meaning |
| DN9 | nit | Quote c.7310538625 with its time (2026-12-01T12:01:54Z) now |
