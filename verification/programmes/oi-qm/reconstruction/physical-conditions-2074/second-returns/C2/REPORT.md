# C2 - report. From conserved clicks in one laboratory to the quantum Bell limit
**Verdict.** The chain is a theorem once its hypotheses are complete. As conjectured it has a hole: silence of the readings Bob actually uses is not enough (S=4 possible). One extra silent reading closes it, with an exact formula. Conserved clicks alone also leave classical waves inside the chain; "one run, one click" is the separate premise that excludes them. Proofs: PROOFS.md. H = the other investigator's theorems, taken as given.

## Results
1. **Chain (SUFFICIENCY; proved).** Hypotheses: (B1) all Bob readings are conserving junctions in H's sense (additive real fields, continuous nonnegative responses, zero at zero field); (B2) the same total click function for every setting; (B3) Alice's setting and result reach Bob only through the arriving field, fixed before y; (B4) averages over fields; (B5) NO reading built from products of Bob's effects reveals x. Then all correlations are quantum, with real matrices, for any numbers of settings and outcomes. Alice is arbitrary. Finite dimension is only convenience. Complex numbers are neither needed nor produced.
2. **UNEXPECTED: exact repair (proved, tight; operator identities in Lean).** With B1-B4 and T=(F0F1+F1F0)/2, delta = signal of x in T:
   `S <= 2 sqrt(2+delta)`, attained for every delta in [0,2], even when F0 and F1 are silent. T is the correlation of two successive records (F0, then F1 after a reversed junction). So the bound 2sqrt2 follows if *two successive records in Bob's laboratory do not betray Alice's setting* (sufficient; a world with delta>0 may still have small S), and S=4 requires full betrayal.
3. **Loss (proved).** Lost clicks in an unrecorded port, per-click analysis: S<=2sqrt2+4eta. Unknown absolute loss at all field strengths, sign-blind response: S<=2sqrt(2+16eta/3)+32eta/3. Loss proportional to strength without either structure: open.
4. **UNEXPECTED: integer fields beat the quantum limit (proved; bound for (a) in Lean, examples exact).** H's exceptional merger against direct port reading, clicks exactly conserved:
   (a) silent for all readings on those ports: maximum exactly **S=10/3**, with fields (1,0),(1,-3) against (0,1),(3,-1), weights 4/9, 5/9;
   (b) also silent when beams may be blocked: supremum for this pair exactly (42-8sqrt11)/5=3.093; explicit 34/11.
   So divisibility (continuity) of the field is a load-bearing premise of the quantum limit, not a technicality.
5. **Entropy price (proved, attained).** Deterministic world, Bob as in 1, S=2sqrt2 given earlier records: marginals and correlations are forced, cost exactly 1+h((2+sqrt2)/4)=1.601 bits of hidden start per round. N bits of start entropy last at most N/1.601 rounds.

## Counterexamples (each removes one hypothesis; exact)
- B5 only for F0,F1: four beams, commuting readings, S=4.
- B2 dropped, statistics per click: clicks 1/2 always, all silent, S=4.
- Continuous (divisible) fields replaced by integer ones: S=10/3.
- B1 dropped: my first return's rotation-covariant S=4 world.

## Classical waves
Mean energies satisfy B1, B2, so the bound holds, and 2sqrt2 is even reached in mean energies. But then the squared energy difference (coincidence of two detectors in one run) signals fully: 1 against 0. If all wave readings are silent, S<=2. Quantum violation therefore needs a record that is only quadratic: ensembles with the same quadratic averages must be indistinguishable. H's conservation theorem assumes a click probability and does not supply this.

## What the chain does NOT give
- A violation: Alice sending classical mixtures satisfies everything with S=2.
- Three parties: if Alice's side is two parties sharing an S=4 box and Bob is idle, all hypotheses hold. With all three laboratories quadratic, post-quantum correlations are reported in the literature (from memory).
- Interaction or joint state space of two such systems: the bilinear form SWAP/2 is nonnegative on all product readings (tr(EF)/2) and normalised, but gives -1/2 on the antisymmetric joint reading. Product statistics alone don't exclude it.
- Complex numbers; physical enforcement of B3, B5.

## Attack
B5 does the decisive work and is a premise about ALL of Bob's possible readings. "Successive records" in result 2 assumes a non-destructive junction record. B3 is an arrow-of-time premise, natural when Alice finishes first. Result 4(b) concerns one pair of readings; an exact LP over small fields found no better pair among 9 readings, and cascaded mergers were not examined, so further readings might expose a signal there.

## Literature (from memory)
Result 1: known type (steering ensembles, GNS). S-bound via the anticommutator: standard algebra; the tight form with delta: don't know. Successive-record identity: known. Classical-wave Bell violation in intensities: known. Integer-field values: don't know. Self-testing at 2sqrt2: known; its use as a hidden-entropy price: don't know.

## Failures
- Conjecture as worded (silence without specifying for which readings): refuted.
- Bound for proportional loss from |I3|<=4eta alone: not found; the stability constant may grow with the range of field strengths.

## Standing
Lean (C2.lean, lean.out, no sorry): the integer inequalities behind 10/3 (the second follows by exchanging a,b), parallelogram and successive-record identities in any ring. Not in Lean: traces, square roots, T1, loss, entropy. check.py exact except the 3.093 grid check; lp.py exact rational LP.

## Most valuable next step
Derive "one run, one click" and B5 from one principle: insider records of a carrier never exceed one quadratic reading per run. Test case: a hidden wave whose fourth-order readings are erased by the world's own dynamics (stretching as in the first return). If that works, silence, the quadratic rule and 2sqrt2 have one common origin.
