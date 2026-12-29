# REPORT4 K1 (critic of the range step: laws M' and DG)
FIRST4.md was hashed before returns4/ was opened. DG written by me from the statement alone (my/dg.c, other gate order, other purse conventions possible); M' first with my own my/p2.py, then I1's m.c re-run. my/lone.py: single atoms in I1's gate order.

## Law M'
1. **OK** P1. The swap leaves the number per cell, hence groups and symmetry, unchanged; it is an involution; energy, momentum and centre of energy are kept. Speed P/E holds for an *isolated* body, as an average over its period.
2. **OK as motion** P2: both bodies return exactly after 2 and 3 ticks, shifted by one cell (mine and I1's program, 600 ticks).
   **OVERCLAIM** "slow bound bodies" (Answer, "Goal 1 reached"). Nothing holds the carriers: there is no energy to pay for separation. In my scattering test one extra carrier destroys the row in 116 of 118 and the other in 132 of 133 runs in which anything changed (I1: 75 of 78, 72 of 82, other counting). REPORT section 2 admits "No energy holds it"; the Answer does not. Correct: "exactly recurring slow patterns; unbound".
3. **OK** P3: re-run at filling .1: speeds .752/.708 (row's law) and .748/.722 (second law) at 64/256; mean life 2.5 and 0.6 ticks (8.7 and 6.4 at .01).

## Law DG
4. **OK** P4, including the bond energy. Each gate reads the bonds with both cells' outer neighbours at its own moment; with the 4x2 spacing no gate changes a cell that another gate of the same sub-lattice reads, so the D of parallel gates add up. sum a^2 = S^2/4 + q^2/4 + (J1^2+J2^2)/2 makes the payment exact. My version: E, S, J equal after 300 ticks and exact return; same in runs of 20000 ticks.
   **GAP, wording** For even q the rule "q' = q mod 4" does not fix the sign (q and -q agree mod 4 or both fit). Needed: same sign, and refusal when q = 0 or q' = 0 (D not 0); otherwise +q and -q both end at 0 and the gate is not one-to-one. The program and SHEET.md have it; REPORT and STATEMENTS4 don't. "J kept" must be said of the gas alone.
5. **OK** The drop is held by the bonds, not by the gate order: my order, a new random order in every tick, and I1's order all keep a radius-24 drop at T=.9 (1753 -> 1706 after 20000 ticks; 1753 -> 1736 after 8000 with random order); at T=1.3 it decays with the same order (1753 -> 761 in 4000).
6. **OK** P5: own code, one state: speed .7072 (128), .7067 (64), .7073 (box 256, wavelength 256).
   **OVERCLAIM by silence** The wave goes through the drop because it does not notice it: speed and final amplitude are the same with and without matter (.7075; -733 against -729 in the same units) and in rows through the drop and far from it. Reason: S and J never see the matter, in any gate; the only contact is the heat stored in q.
   So this is a coexistence of two almost independent systems, not matter interacting with sound. "Sound" is the wave of the signed sum S = sum a (mean 0), exactly the linear lattice wave in the mean; it is no density of energy or of matter.
7. **OVERCLAIM (P6)** "life grows with size / longer when larger". In a finite box a large drop has no life to measure: it is the equilibrium state. Box 64, T=.9: from a *uniform* start with 274 atoms (about the matter of the R=8 test) a drop of 80 to 150 atoms forms by itself in 2 of 2 runs; with 154 to 158 atoms (the R=5 test) none forms in 2 of 2.
   The runs with different R also have different total matter, so size and supersaturation are mixed. Correct: "below a critical total amount drops evaporate, faster when smaller; above it a drop is the stable state". A true size law needs equal total matter or an endless vapour of fixed density. I1 says "'lives for ever' is not claimed", but not this.
   The vacuum series (780, 2260, 7700 ticks for R=5, 8, 12) is a real size effect, not re-run.
8. **P7: provable, better than reported.** I1 offers a measurement and a reason "if correlations decay". Proof: every gate is an involution that keeps the weight exp(-E/T + u.J); it exchanges "atom left" and "atom right" with equal weight; so in the equilibrium state with uniform flow u the mean matter current through every bond is exactly 0 at every gate, for every u and every gate order. No decay needed.
   Measured: drift about 1 cell in 5000 ticks at u = 0, .5 and 1. Not proved: flow that varies in space, sound, a drop out of equilibrium. "Carries no momentum" is a definition, not a finding.
9. **GAP, not reported: single atoms do not diffuse, they run.** (I1 says "only diffuses" of the drop, which my runs support; nothing is said about atoms.) In I1's order 0..15 an isolated atom in vacuum runs steadily: from 5 of 16 starting places +1.6 cells per tick along BOTH axes, from 5 others -0.8, from 3 about -1.3; the rest nearly stand. That is up to 3.2 lattice steps per tick (2.3 cells in a straight line), faster than the gas (1) and about three times the sound, set by the place on the gate grid, with no J and no cost.
   With order 5k+3 the same atoms stand still. The mean over places is 0, as finding 8 demands. Consequences: (a) the largest signal speed of DG is not one cell per tick; (b) vapour transport, and with it evaporation times, depends on the order put in by hand; (c) only equilibrium statements about DG are free of the order. REPORT section 6 mentions the order, not this effect.
10. **OK** The remark that bonds 0 is a weak control is right (matter is then carried off ballistically by the gate order: same effect as 9).
11. **OPEN, fair** P8. "Not found" is right for the laws tried. The counting argument in section 4 covers a gate that contains only the atom's two cells and their heat; not checked further. Known neighbour (memory): bit-reversible integer molecular dynamics (Levesque-Verlet 1993) has moving drops in vapour with exact reversal and momentum, but energy only approximately kept. So the missing item is all three exact at once.
12. **KNOWN (memory)** DG is a Creutz-demon / microcanonical swap (Kawasaki) lattice gas whose demon is an integer lattice-wave gas (transmission-line / Chopard wave automaton; reversible heat-bath gases of D'Souza and Margolus are close). The node rule is the half-sum wave rule, used only when S is even.
    New, as far as I know: exact S and J in the presence of a demon, so that drops and undamped long waves stand in one exactly reversible state. For the questions about observers it gives a lasting object in a warm medium, but no recording, no response to the wave, no release on request; none was tested.

## Strongest result, counterexample, next test
- Strongest: P4 with P5: exactly reversible, energy, matter, S and J exact, drop and long waves in one warm state.
- Strongest counterexample to its meaning: finding 6 (the wave does not notice the drop) together with finding 9 (free atoms outrun the wave, driven by the gate order).
- Next test: let the matter enter the node rule (for example occupied cells refuse the node turn, or pay from J), so that drop and wave exchange momentum; then ask at equal total matter whether a pushed drop keeps a velocity P/M longer than sound needs to cross it. Without such an exchange no DG-type law can answer P8.

## Not checked
Line search of 2334 starts, diagonal waves, drop life at T=.8 and 1.0, vacuum series, section 4 beyond reading, xch.py and x3.py. Literature from memory. This part used 70.8 processor seconds, 133.7 of 173 in total.

## Summary
1. Survives: DG is exactly reversible with energy, matter, S and J exact (own program), once the sign rule for even q and the refusal at q or q' = 0 are stated.
2. Survives: a drop of radius 24 and waves at speed .707 (64, 128, 256) in one state; the drop is held by bonds, not by gate order (random order, other orders, T=1.3 control).
3. Survives: M' is reversible with exact energy and momentum and has two slow recurring patterns.
4. OVERCLAIM: these patterns are not "bound"; one extra carrier destroys nearly every one.
5. OVERCLAIM: "lives longer when larger": in the box used, the larger drop is the equilibrium state and forms by itself from a uniform start; smaller ones lie below the critical amount.
6. "Not pushed by a flow" can be proved exactly for uniform flow in equilibrium; not for other flows.
7. GAP: single atoms run steadily, up to 3.2 lattice steps per tick, faster than the wave, driven by the gate order alone. Not reported by I1.
8. Strongest counterexample to the meaning: the wave does not notice the drop, with or without matter it is the same wave; the two share only heat.
9. DG is a known demon model with a wave gas as demon; exact momentum of the gas is the new part.
10. "Slow body with momentum that survives in a warm medium" is rightly listed as missing.
11. DG shows that one exact reversible law can hold a lasting drop and long waves in one warm state; it does not show matter that moves by its own momentum, feels waves, or acts on them.
