# R, final reading of REPORT-DRAFT.md

**M1.** Condition missing: one ħ for all horizons also needs 1 and 2, with the same σ and cell area for every horizon (Lean `universal_iff` has one fixed sg: X/X.lean:22-24), and GR's other named conditions (GR.md:88; X/REVIEW-B.md:17).
Old: `- **One ħ for all horizons** needs only 3, plus the existing condition H-slope and the horizon's thermal period. The value of G isn't needed.`
New: `- **One ħ for all horizons** needs 1, 2 and 3, but not 4. The cell size and σ must also be the same for all horizons. The conditions *GR* already names remain: H-slope, the horizon's thermal period, its frame and its rate condition. The value of G isn't needed.`

**M2.** "Half of the first law" can be misread as a factor 1/2; say which part (X/VERDICT.md:9-13).
Old: `But *GR* needs only parts of H-count, and one ħ for all horizons needs only half of the first law |`
New: `But *GR* needs only parts of H-count. And one ħ for all horizons needs only the *form* of the first law (energy change proportional to surface gravity × area change), not the value of its constant |`

**M3.** The critic asked for "computed", not "exact counts": the L = 12, g = 16 numbers are floating point (X/REVIEW-A.md:36). The shape holds to leading order and only up to a largest energy (A/PROOFS.md:24-26).
Old: `**Example with *GR*'s shape** *(proved; computed exactly by two programs)*:`
New: `**Example with *GR*'s shape** *(proved to leading order, up to an energy set by the size of the plane; computed by two programs)*:`

**M4.** Only the logarithm agrees (−140.0 against −139.6, 0.3 %); the probability itself is then off by a factor of about 1.5. It is counting on a shell, not a simulated coupling (A/REPORT.md:33; A/PROOFS.md:55).
Old: `A small visible system coupled to it sees *GR*'s formula to within about one percent.`
New: `By counting, the *logarithm* of a small visible system's probabilities follows *GR*'s formula to within one percent *(computed for one size)*.`

**M5.** The critic made this conditional on how the probe exchange is read (X/REVIEW-B.md:28).
Old: `For the curvature they have opposite signs. So no single system needs entropy ∝ energy².`
New: `For the curvature they have opposite signs, if the probe exchanges energy at a fixed cosmological constant; that is our reading of *GR*. On this reading no single system needs entropy ∝ energy².`

**M6.** The four entropies the owner asked to keep apart are nowhere set side by side (OWNER-MSG-76.md:3; A/PROOFS.md:58-65).
Old: `So counting undistinguished states equally is an assumption of its own [X].`
New: `So counting undistinguished states equally is an assumption of its own [X]. **Four quantities, kept apart, in this example:** *all* configurations grow with the whole plane; those *at a given energy* give an entropy ∝ energy²; those a reader of the walls *can tell apart* give only about energy × logarithm; the *slope*, the only number the calibration uses, grows in proportion to the energy.`

**M7.** The size of the effect needs its condition (about one nat per interior cell, fixed lattice), and R/(2σε) is about 2·10⁶⁰, or 6·10⁶⁰ with the largest recorded loop entropy (B/PROOFS.md:17-19; own arithmetic). "By some 10⁶¹" also reads like an added amount.
Old: `For our horizon that would outweigh the wanted effect by some 10⁶¹ and turn the sign.`
New: `If each interior cell carries about one nat, as our recorded loops do, this would be roughly 10⁶⁰ to 10⁶¹ times as large as the wanted effect for our horizon, and would turn the sign.`

**M8.** "Only" is stronger than the evidence: these are sufficient protections, not the only possible ones (X/REVIEW-B.md:24).
Old: `Only an exact symmetry or a kept label protects this.`
New: `The protections we know are an exact symmetry, a kept label, or an energy that ignores the interior.`

**M9.** Condition missing: the effect doesn't fade if matter is concentrated or near saturation (B/REPORT.md:10; B/PROOFS.md:26).
Old: `At fixed cells the effect probably fades with size *(extrapolated)*.`
New: `At fixed cells the effect probably fades with size if matter is spread out *(extrapolated)*, but not if it is concentrated or near its maximum density *(argued)*.`

**M10.** The owner's question about Axiom 2 gets no explicit answer (OWNER-MSG-76.md:4; RULES.md:11).
Old: `**Agreed limits were kept:** non-recurring states count as existing, and survivors aren't assumed to be equally likely.`
New: `**Agreed limits were kept:** Axiom 2 asks that *differentiation* recurs, not that whole microscopic configurations do. So it gives no reason to admit only recurring states. Non-recurring states count as existing, and survivors aren't assumed to be equally likely.`

**M11.** The critic's condition is missing: slow overwriting escapes the argument (Y/REVIEW-C.md:13).
Old: `| Finite memory must be overwritten | makes memory`
New: `| Finite memory must be overwritten within a fixed time | makes memory`

**M12.** Exclusion fails for an infinite, specially prepared outside (C/REPORT.md:5; C/PROOFS.md M1).
Old: `| no visible state is excluded *(Lean)* |`
New: `| no visible state is excluded, if the world or its visible part is finite and the ignored part isn't specially prepared *(closed visible law: core in Lean)* |`

**M13.** "It is open" is too wide: in any dimension a law heals all neutral starts, but its charges and flux die out. Open is healing with all allowed neutral states surviving (C/REPORT.md:14; Y/VERDICT.md:2).
Old: `But the rule names the violation, so it explains nothing. In two or more dimensions it is open.`
New: `But the rule names the violation, so it explains nothing. In two or more dimensions we know a healing law only if all charges die out; whether one can keep all allowed neutral states is open.`

**M14.** The "stated condition" is never stated, and 779 compares starts per state of the closed cycle, averaged over time (C/REPORT.md:18; C/PROOFS.md W1).
Old: `After settling, a state's weight is the number of starts that run into it. In the ring example these numbers differ by a factor of up to 779 within one energy shell. They agree exactly only under a stated condition.`
New: `After settling, states move round closed cycles. Averaged over time, a state's weight is the number of starts that run into its cycle, divided by the cycle's length. In the ring example this differs by a factor of up to 779 within one energy shell. *GR*'s equal weights return exactly when this number is the same for all cycles of the shell.`

**M15.** Proved only for an isolated hidden part with evenly spread starts; in another case (one cycle per total shell) the survivors do count (C/REPORT.md:20-24).
Old: `So **merging can't trim the entropy to an area law** for *GR*'s purpose. That closes the hoped-for link.`
New: `So **in this case merging can't trim the entropy to an area law** for *GR*'s purpose. Otherwise the survivors' count gives the right slope only under an added condition: their average number of starts must not depend on energy.`

**M16.** They need not match; the proof gives a condition, not failure in every case (C/REPORT.md:27).
Old: `Before settling, forward and backward rates don't match.`
New: `Before settling, forward and backward rates need not match.`

**M17.** The strong push belongs to the built-in counting rule only; in the links law charges hopped 906 times without one (D/REPORT.md:22, 34, 54).
Old: `In our runs they moved only after a strong push.`
New: `In our runs of the third row they moved only after a strong push; in the links law they hop by rule.`

**M18.** The equivalence uses assumptions 1 and 2 only; listing all four would make it circular (X/LEAN.md:6).
Old: `| finite system | list in 2.3 |`
New: `| finite system | assumptions 1 and 2 of 2.3 |`

**M19.** My count of 2,603 fits the repair step alone on rings of 3 and 4 places; that program has no energy and no motion (CO/rep.py:2-26). The full law was tested by C and the critic (C/PROOFS.md B3; Y/REVIEW-C.md:2).
Old: `own program: 2,603 starts, none left`
New: `own program, healing step alone, rings of 3 and 4 places: 2,603 starts, none left`

**S1.** GR.md:58 says a deep energy share changes the slope by 1 − δ, so the reader needs the condition (B/PROOFS.md:11).
Old: `or that the interior has no energy at all.`
New: `or that the interior has no energy at all (if the surface gravity is that of the actual horizon).`

**S2.** The consequence is only argued, and boundary modes of another kind are exempt (X/REVIEW-B.md:13).
Old: `## 2.5 A difficulty inside *GR* itself`
New: `## 2.5 A possible difficulty in *GR*'s own setting`

**S3.** The example has zero energy throughout, so it isn't a full test under the sealed rule "energy acts" (X/REVIEW-B.md:24).
Old: `- **Preparation** *(proved example)*.`
New: `- **Preparation** *(proved in a small example without energy)*.`

**S4.** A price of an acting interior is left out: for linear laws of this kind GR's separate one-layer bound H-BD fails, though the calibration doesn't use it (B/PROOFS.md:39; GR.md:128).
Old: `You were right that a huge interior need not do harm.`
New: `You were right that a huge interior need not do harm. One cost: for linear laws, such an acting interior breaks *GR*'s separate bound on deep influence (H-BD). The calibration doesn't use that bound.`

**S5.** Only five principles were compared; others are open (D/REPORT.md:45).
Old: `So it stands as an input.`
New: `So it stands as an input for now; other principles remain open.`

**S6.** A wrong sign would remove the count's support for the slope, so "more careful wording" understates a negative outcome (B/REPORT.md:26; X/VERDICT.md:7-13).
Old: `If the answer is negative, H-count needs a more careful wording.`
New: `If the answer is negative, *GR*'s slope needs other boundary modes or a further assumption.`

**Verdict.** The main results, tags and recommendation follow from the evidence, and I found no wrong headline; the draft is fit to send once M1-M19 are applied. The errors are mostly dropped conditions, two owner questions without an explicit answer (four entropies, Axiom 2) and two numbers that say more than was computed (one percent, 10⁶¹).
