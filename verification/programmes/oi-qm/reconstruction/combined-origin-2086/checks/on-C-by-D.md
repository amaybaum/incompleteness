# Check of strand C (critic: D)
`crosschk.py` was written from the text alone; C's programs were not opened. Lean file not checked.

**Was the text enough? Yes.** It omits the directions of six pulses (both b clocks, both d clocks, both resets). All 64 choices pass all data and pairs. Say "directions free".

| Item | Verdict |
|---|---|
| Pairs, triples | **right**; also 12 random series of 40 runs |
| Period 15 least | **right for this layout** |
| Any number of runs | **right**: box state at phase 2 is the same function of current data in runs 2, 3 |
| Flip h, D=6 | **right with a change**: ticks 4–6 and from 16 hold for the box abs(x)<=1. For the three named sites: tick 5, and from 17 if j=0 |
| Flip s_a | **right**: decision reversed for all 8 data; toggling the passing copy changes nothing |
| Inversion, renewal | **right**: exact; only the mirror stays set |
| 12 pulses; no flip; no bounce | **right** |
| Rings | **right with a change**: mirror destroyed after one circuit. Say how many runs fit: 2 at side 45, 3 at 61 |

**C1. Right with a change.** The register must itself be an additive function of the state: someone who reads two sites with an AND decides by reading. Fix the group too: a single cycle is additive in Z_n.

**C2. Right.**

**C3. Right**, if the wiring is fixed.

**C4. Proof right, title wrong.**
- det U = 1, no zero divisors, and the trace keeps the terms x_i^(±T): at least 4 against at most 2. "Size stays bounded" must read "diameter stays bounded".
- "No waiting memory" does not follow. Flip the origin once: **the origin stays flipped at every even tick for ever**, in every dimension. Reason: U_n(p) = sum C(n-j,j) p^(n-2j), and p^m has constant term 0 mod 2 for m>0, so for even n the constant term is 1. (Checked for d=1,2,3.) Copies spread outward while the record stays, readable on a known background.
- Correct title: "no self-contained resting or gliding pattern". Drop any use of C4 against memory as such.

**C5. Right with a change.** Running the resets back works. State that writing leaves S alone, and that S contains everything a reset touches. It is a capacity bound: it says nothing for an infinite supply.

**C6, section 4. Right.**

**"OI doesn't supply a non-additive law": fair, with a change.** Additive one-to-one laws satisfy OI's premise, so it cannot follow. But if "observer" includes *acting on a record*, C1 makes non-additivity necessary. Say which.

**Hidden outside hand? None during the run.** Initial states for different data differ only in h, j, r. What remains is preparation: a mirror, 12 pulses per run timed to one tick, and empty lanes. This resource ignores the data but fixes the protocol. So the machine shows conditional action, not an observer that arose by itself.
