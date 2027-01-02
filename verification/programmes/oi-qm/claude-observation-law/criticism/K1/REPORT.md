# REPORT K1 (critic of I4 and I5)
FIRST.md was sealed before `returns/` was opened. "Checked" = my own program (my/*.py) or my own proof. "Memory" = literature from memory, not looked up.

## I4
1. **OK** Theorem 1, Corollaries A-D and F, Lemma 2 (PROOFS 1). I proved the theorem independently (symplectic reduction) and enumerated q=2,3,4,5,6 on rings: 2688 region cases with half-known supply, 0 failures. Composite q is fine.
   Bound -2g <= e <= 2f correct. D3 can be stated more strongly: everything one reader holds commutes with everything a disjoint reader holds.
2. **FALSE** REPORT, "Trace", bullet *Forgetting*: "what the reader has lost entirely, the rest holds entirely." A single quantity can be lost by both. I4's own example (PROOFS 7: ring 8, t=1, p known: cell 0 and the rest both hold c) leaves the
   initial p of the target with nobody. Also ambiguous in Corollary A ("What R lacks entirely, R' has entirely").
   Correct: "If the reader retains no target quantity at all, the rest holds all of them; in general the rest holds exactly what commutes with what the reader retains."
3. **OVERCLAIM** "Complementarity is therefore not a consequence of being an embedded observer here." No observer is in the model: "reader" = a set of cells whose two slots are read exactly, from outside, with the law, the clock and the reference values known.
   Correct: "Complementarity between regions is not a consequence of the released rule; it follows from the half-known supply."
4. **GAP** The key input (self-commuting known set) is itself the uncertainty restriction. The theorem propagates it from supply to target; it does not explain it. The report says "bought by a condition on the supply", but the summary line "exact law ... Hides exactly as much as quantum
   complementarity" should say "restriction in, restriction out". Moreover the law's reader may read both slots of its own cells; for that reader those cells are then fully known pairs and, reused as supply, are over-known (f>0). "The linear rule neither makes nor removes fully known pairs" holds for the unconditional
   preparation only, and for *collective* pairs (rank of the pairing), not for cells. Repeated use by one external reader is not covered.
5. **OVERCLAIM** "holds if and as long as": only "if" is proved. With other supplies the law still held exactly for part of the regions (one known-type mix: 70 of 96 cases). Likewise "A world that starts at rest has no complementarity at all": Corollary B gives e <= 2f, a permission, not a violation
   everywhere; in my fully known runs 30 of 96 region cases still obeyed the law. Correct: "is not guaranteed, and is violated for many regions".
6. **OVERCLAIM (D5)** "The rounded rule breaks the law in both directions." True in mutual information (bits), for floor(sum/2) on small tori. As the law is stated (quantities recoverable with certainty) I found only loss, never two disjoint holders of non-commuting quantities: 0 of 5280 regions
   (floor/2, q=3,5, rings 4 and 5) and 0 of 8640 for two c^2 rules. Correct: "breaks the information form in both directions; in exact quantities only losses were seen". It is also not the papers' d=3 rule (I4 says so).
7. **OVERCLAIM** PROOFS 6 last row and "the excess grows with q in bits (0.55 to 0.68)". All these runs fix the known supply values to 0. I reproduce 0.549, 0.619, 0.658 bit, but with other known values the maxima are 0.866, 0.946, 0.897 bit (q=3 all 27, q=5, 7 samples): no monotone rise, and the published maximum is not the maximum.
   In units of log q: 0.546, 0.407, 0.319 (falls). Correct: "for supply value 0". Same caveat for the 3x3 row (-0.135, +0.200): not checked by me.
8. **OK, scope** D4 (PROOFS 4): correct for odd q incl. composite, balanced supply, target maximally mixed, linear commuting readings. It is the stabiliser fragment, which has a classical model by construction, so the agreement is no evidence for quantum behaviour. Not valid for fully known cells or q even.
9. **KNOWN (memory), not said clearly enough** Theorem 1 / A-C: complementary recovery and the "cleaning lemma" for stabiliser codes (Bravyi-Terhal), all-or-nothing quantum secret sharing, symplectic reduction. D4: Gross 2006, Spekkens' epistricted theories. Shared records commute: quantum Darwinism / no-broadcasting.
   Only "epistemically restricted" is acknowledged. The new part is the application to the released rule and the supply table.
10. **OK** Lean: both files compile, no `sorry`, axioms as stated. `leap_w` = one step, b=0. `redundant_commute` *assumes* that the two readings commute; that disjoint regions give commuting readings at time t is paper only. "Lean + paper" in the table is therefore fair; "Lean" alone would not be.
11. **OK** Controls: rank against entropy, directed coupling, t=0, linear twins; not vacuous. "N lasting shared records" (Corollary E) is proved at one fixed time for exact linear quantities only: "lasting" is not shown.

## I5
12. **FALSE as worded (N5)** "arrival is certain in every surrounding ... no exception" (REPORT; PROOFS F). The induction "behind the mover m=1" has no base case. The program silently sets the source cell to 1 (`stat[o]=1` in t1.py; SHEET-1 says "m_0=1 after emission"; REPORT and PROOFS F do not).
   With source cell 0, half of the surroundings (all with first bit 1) fail: 16 of 32 at L=5; if cells further back are blank the signal is lost for ever (128 of 512 with launch bit random). With one opposing mover (source prepared) the formula is wrong in 1362 of 1792 cases and in 59 nothing arrives.
   Correct: "For a single mover, a source cell set to 1 at emission and any static bits ahead, arrival takes L+2*(ones)."
   The reset of the source to 1 at each emission is an irreversible outside act; its order must be charged.
13. **OVERCLAIM (N5)** "The record holds exactly 1-h(p) bits, the order of ONE surrounding cell." True for one cell read alone, equiprobable command. The trace along n cells tells far more: p=0.1: 0.531, 0.742, 0.957 bit for n=1,2,5; p=0.3: 0.119, 0.219, 0.447, n=20: 0.885. Only p=1/2 gives 0 for all n. Correct: "each cell holds 1-h(p) bits".
14. **KNOWN (memory)** The mirror world on a line is the one-dimensional flipping-scatterer Lorentz lattice gas (Bunimovich-Troubetzkoy; Grosfils-Boon-Cohen-Bunimovich, 1990s), including the certain propagation and speed 1/(1+2p). d>1 is that line embedded in Z^d.
15. **OK** N1 (A1, A2) proof correct. To be added to REPORT: disjoint factors; average over readings, not for each reading; source still present; D relative to an assigned distribution; D is infinite (no statement) for an iid non-uniform infinite world, so "infinite worlds: needs only surjectivity" holds only for finite relative entropy.
   It is a necessary price, never a guarantee. Known in substance (memory: negentropy/data-processing bounds). B correct as an *upper* bound; REPORT "records die after about" -> "at the latest after about".
16. **FALSE in the headline (N2)** "Two things carry the load ... In an additive world ... Nothing can act on a memory." Contradicted by I5's own list ("Linear worlds cannot use memory is too strong"; key subtraction). Only the *difference* s+delta minus s is independent of the store. If a unit responds to a threshold it does depend:
   q=4, response "value >= 2", signal adds 1: the response flips exactly when the stored value is odd. Correct: "additive laws have no gating of differences; conditional response needs a nonlinear reading or a non-additive cell".
17. **GAP: two standards of "record" (table row 1, PROOFS G)** "C4 not necessary" uses a register whose source has moved in (nothing is held beside its source); "C4 not sufficient" rejects the swap for exactly that. With I5's own standard (beside the source) the register at uniform law is no record either, so necessity is not refuted.
   Repairable: a register that *copies* a static, still-present source into blank cells is exactly Markov and holds k source bits (checked, k=3, N=8), at price D=k. Use that example. It is still a register, not an observer.
18. **OK** N3 (Theorem D): I found the same proof independently; random laws agree. Lean `rise_forever` states D1 as claimed; bounded/moving statement paper only, as said.
19. **OVERCLAIM on N3** "Released rule: ... no compact object" is right, but it does not mean "nothing is kept locally". In d=1 (every q; proof: c_t(0)=v at even t) the cell where a value v was put into an empty world keeps v for ever while the front leaves. The same cell never went blank in d=2, q=2 (60 steps) and d=3, q=2,3 (28 steps);
   in d=2, q=3 it did. The theorem concerns whole patterns on a blank, infinite background, not records; a nonlinear law may keep a core that emits. On a finite torus everything returns.
20. **FALSE, small (N4)** E and "Linear + integer + stable": S = +-2 has real frequency but is not stable (0,1,2,3,... grows without limit; double root). "13 stable integer symbols" -> 13 with real frequencies, at most 11 stable. The theorem itself (real frequencies) is correct (own proof and enumeration, 1D and 2D).
   REPORT states the impossibility for all linear integer laws; the several-component case is a "paper sketch". I believe the sketch (Kronecker + torsion points) is sound, but the status must be shown.
21. **OVERCLAIM (N6)** "Three-dimensional space, ... finiteness, determinism ... are not needed" for observers. Shown: single services, one per toy, with prepared source, blank or static surroundings and one mover. No toy has recording, keeping, acting, renewal and formation together; I5 admits "a recorder, not an observer" near the end. The ranking has no measure behind it.
   Correct: "not needed for the single services record / keep / respond in the stated toys".
22. **OK, wording** "48 of 216 laws": found with patterns of width 3 and period <= 26, so "at least 48"; there "radiate" means *some* value shows, in obstruction 1 *every* value. D4 (two values) is correct inside its class.

## "Observer does not need X" resting on a toy that is not an observer
Mirror world: d=3, centre independence, linearity. Shift register/swap: C4, C2-slow. Merging map: reversibility. Four-value law: durable object (not written by signals). Bound N1 for random kernels: determinism (a bound shows no working noisy observer). I4: all of it, "reader" = region. None supports a statement about observers.

## Strongest result, strongest counterexample, next test
- I4: strongest = Theorem 1 with half-known supply (region against rest, all q, all symmetric couplings). Strongest counterexample to its use = the matched d=2 run: same law, fully known rest gives 2+2. Next test: inside one closed released-rule world let a region use its own earlier cells as supply; compute the rank f of what it *internally* holds about its next supply cells.
  If internal memory can never raise f above 0, the restriction explains itself; if it can, I4's law is an input.
- I5: strongest = N1 (budget); second N3. Strongest counterexample to the reading "order is needed for records": transfer without a copy, 1 bit at D=0; to N6: the mirror signal lost with an unprepared source or one opposing mover. Next test: mirror world with random static bits AND a finite density of movers, source not reset: is there any arrival, record and conditional response left, and at what D?

## Not checked
Quantum qutrit table (run4), Alt(81) result, 3x3 rounded table, ring-41 trace, clockless decoder, t4/t5/t6/t7 runs, noise constant (known theorem, plausible), statements about what the papers say, all literature (memory only). I read all programs and sheets; I re-ran only the Lean files. Used 39.3 of 160 processor seconds.

## Summary
1. Both cores are sound: I4 Theorem 1 (D1-D3) and I5 N1, N3, N4 (real frequencies) survive independent proof and enumeration. Lean files say what is claimed.
2. FALSE: I4 "what the reader has lost entirely, the rest holds entirely": a quantity can be lost by both (I4's own ring-8 example).
3. FALSE as worded: I5 mirror world "arrival certain in every surrounding". It needs the source cell set to 1, done silently in the program; otherwise half of the surroundings fail. One opposing mover breaks the formula and can stop arrival.
4. FALSE headline: I5 "in an additive world nothing can act on a memory"; contradicted by its own text; a threshold response depends on the store.
5. FALSE, small: S = +-2 is not stable (linear growth).
6. OVERCLAIM: I4 "rounded rule breaks the law in both directions": only in bits; in exact quantities I saw losses only. The rise with q (0.55 to 0.68 bit) is for supply value 0; other values give 0.87, 0.95, 0.90.
7. OVERCLAIM: I4 "if and as long as", "at rest: no complementarity at all": only the "if" direction is proved.
8. OVERCLAIM: I5 record "exactly 1-h(p)": per cell; the whole trace holds more, up to nearly 1 bit, for p not 1/2.
9. GAP: I4's half-known supply is the uncertainty rule put in by hand; the law passes it on, it does not explain it.
10. GAP: I5 uses two standards of "record" to call C4 neither necessary nor sufficient. Repair: copying register with source kept (Markov, k bits, price k).
11. N3 does not forbid local records: in d=1 the released rule keeps a value at its place for ever in an empty world.
12. N6 and I4's sentence about "embedded observers" do not follow: no toy is an observer. Allowed wording: "not needed for single services in the stated toys".
13. KNOWN (memory): stabiliser complementary recovery, Gross/Spekkens for D4, flipping-scatterer Lorentz gas for the mirror world, negentropy bound for N1.
14. Deciding tests: I4 - can a region's internal memory ever make its next supply fully known? I5 - mirror world with a density of movers and no reset of the source.
