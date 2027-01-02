# Critic K2 on the synthesis
Reading only; no programs.

## Part 1. `GravityWholeSpeed.lean`: FAITHFUL, with warnings
- `one_axis`: a two-component linear rule on a line, with finite reach both ways and two spinor half-turns, moves its parts exactly m and −m cells per tick, m whole.
- `whole_speeds`: on the cubic net, three anticommuting half-turns force a whole speed m_j along each axis, for long waves.
- `no_moving_spinor`, `spinor_wave_speed_zero`: add the three-fold turn, and every long wave has speed 0.
- `no_round_cone_diag`: with a half-turn about (1,1,0) instead, only the speeds along axes 0 and 1 must vanish.
- `waveRule_spec`, `waveRule_symm`: the unrounded wave rule has the same turns, acting trivially, and does move.
- `partner_waves`, `partner_speed`: joining a partner multiplies the slope by cos f.
- `movingRule_ok`: the hypotheses can be met by a moving rule.

**Warnings**
- m_j may be 0, and may differ between axes. Equal speed for two kinds is *not* proved.
- Only linear rules with complex contents, only at k = 0. Nothing about whole-number or rounded cells.
- Not in Lean: "no small change alters it", the reduction from a nonlinear rule, noise, blindness, and C5's version for any action of the turns.
- §3 C needs `whole_speeds`; §6 row 7 needs C5, *not* this file.

## Part 2. Faults, most serious first

1. **fit:** *"these can't all be exact at once: whole numbers, a linear rule, one wave speed in all directions, and a local energy."*
   **False as stated** if a cell may read itself. In d = 3, x′ = S − 4x − x_before is whole-number and linear, has long-wave speed 1 in every direction, and exactly keeps Σ(x² + x_before² − x·(S−4)x_before). Its short waves grow (`REPORT-D11`). Theorem S needs "no growing waves".
   → "In two or more dimensions, a linear whole-number law with fixed memory and no growing waves can't have one wave speed in all directions *(checked proof)*. A positive local energy rules out growing waves, so it can't be added either. Nonlinear laws aren't covered: a lattice gas has whole numbers, exact energy and nearly isotropic sound."

2. **fit:** *"Every route to gravity that we examined … needs the same thing."*
   Need was never proved; K1 called "needs" too strong (`REPORT-D12`). Counterexamples: D1's self-sourced world has fixed distances; C's counting, head-on and blindness rules use no energy. The pattern partly reflects the routes chosen.
   → "The derivations of general relativity that we examined all *use* … This isn't shown to be necessary. We didn't examine entropic gravity, induced gravity (Sakharov), massless spin-two excitations of lattice systems, gravity from entanglement equilibrium, holography, or causal sets and triangulations. Some start without a driving energy density or variable distances. The spin-two argument (Weinberg, Deser) was only checked for its assumptions, and Jacobson's local argument only touched."
   *(List from memory.)* Put it in §1 too.

3. **REPORT §2:** *"a second person confirmed it"*, *"Someone other than the author"*.
   Authors, critics and second readers were AI agents under one coordinator. Readers will assume humans.
   → "a second AI agent confirmed it with its own program. No human specialist has examined any of this."

4. **next:** *"If the rule is fixed, gravity can only be approximate"*; *"The theorems in section 4 close those routes."*
   The theorems exclude exact, additive, finite-window energies. They don't show that gravity needs one, and §1 item 4 says so. No theorem closes the first-law route.
   → "If the rule is fixed, any gravity based on an exact additive local energy is excluded." and "I judge these routes unpromising. Theorems 4.1, 4.4 and 4.5 exclude only their exact versions."

5. **§3 D, 4.5:** *"counts of at most W per cell"*.
   W bounds the *width* of the pattern (`L1/REPORT`). "Spread" is undefined.
   → "For counts that read cells at most W apart, on flat boundaries and with positive density, (max − min)/(max + min) is at least 1/(16W²+10)."

6. **§3 A:** *"Counting can't give it (machine-checked)."*
   Condition missing; Lean contains the counterexample.
   → "Counting can't give it through changes of bounded size."

7. **§3 N:** *"Determinism, finite steps and locality alone don't forbid gravity"*; **fit:** *"are compatible with a world that has gravity."*
   Shown only in 2+1 dimensions, without waves, with unbounded fractions and gravity put in. "Finite capacity" isn't shown.
   → "They don't forbid gravity in two space dimensions. In three we know neither an obstacle theorem nor an example."
   Also *"doesn't extend … (checked proof)"*: → "doesn't extend to isolated bodies in this flat-piece form". Strings that fill space aren't excluded (`K1/REPORT-D12`).

8. **§3 N:** *"nothing propagates (core machine-checked, for real time)."*
   OI has ticks; there the argument fails (`L1/REPORT3`).
   → add "For whole ticks this doesn't follow."

9. **§3 B:** *"every active cell gains 2/27 of an energy unit per tick."*
   True of one chosen energy. `D14` (unreviewed) builds another with zero mean gain, at the cost of positivity and of missing heat.
   → add "Another choice avoids the mean gain in warm surroundings, but isn't positive and doesn't count heat."

10. **fit:** *"The ways we found to protect one limiting speed work by making matter blind."*
    Contradicts §3 C, which lists three others.
    → "The only protection we found for interacting matter in three dimensions, apart from relativity-like conditions, works by …"

11. **§3 C:** *"Ordinary interactions within a cell lower the speed."*
    → "In one test world, weak interactions lowered the speed in every time window computed; the long-time value is open" (`C5`).
    *"its speed is then a whole number"* → "its long-wave speed along each axis is a whole number, possibly 0. This holds for real-number contents, so not for OI's rounded rule."

12. **fit:** *"A rule that keeps everything exact is possible."*
    → "Rules with exact energy exist: one on a line, and lattice gases with sound. In none does the energy drive the motion."

13. **fit, 4.2:** *"the energy doesn't drive a continuous motion."*
    → add "of one real field. With a second copy, or two ticks per step, a flow exists on finite boxes, but it isn't local" (`C1`, `K1/REPORT-D7`).

14. **next:** *"Theorems 4.1 to 4.3 concern OI's own rule."*
    4.3 doesn't: OI's rule is either nonlinear or fractional. → "4.1 and 4.2".
    **4.3:** *"requires a fraction"* → "requires a fraction, growing waves or growing memory".

15. **4.1:** *"This holds in any number of dimensions … closed boxes."*
    → "For q values, a closed box needs every side at least twice the width along *that* axis plus three." Say "round down, also after adding a constant"; OI rounds to nearest.

16. **§1:** *"The horizon first law isn't an independent starting point."* → "In the worlds where we derived it, …".
    *"the usual starting points for gravity don't apply"* → "starting points that need an exact local energy don't apply". *"The known route"* → "The route we studied most".

17. **4.6:** → add "in continuous time". "Looks exactly the same" means that correlations depend only on x² − c²t². Ticks aren't covered (`R1`).

18. **§3 B:** *"makes such a world attract"* → add "The self-sourced force itself repels; the added field attracts" (`C2`).

19. **§3 N:** *"Four escapes remain"* → "We know four escapes"..

20. **For lay readers:** explain "spinor", "rim", "clock stands still", "momentum condition", "flat outside". Mark fit's last paragraph *(argued)*.

**Labels:** the machine-checked theorems 4.1, 4.2, 4.4–4.6 and 4.8 do have non-author statement reviews (`R1`, `R2`, `L2/REVIEW-L1`). 4.3 stays "checked proof": `GravityWholeWaves` (`R3`) covers only a special case.
