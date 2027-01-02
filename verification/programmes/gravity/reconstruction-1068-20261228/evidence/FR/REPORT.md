# Final reading

**Verdict: not ready as it stands; ready once findings 1 to 6 are corrected.** The main answer survives. Paper lines refer to `lib/papers/` (release 3.2.3). The repository copy differs.

## Findings, most important first

**1. The rounded rule isn't "OI's selected update rule" (sections 2, 3 N, 5, 8).**
SM.md:308 says that the selected rule adds the six neighbours with factor **1**, modulo q. SM.md:350–354 calls the rounded one-third rule "a different operation". SM.md:246 puts the factor 1/3 at the observer's level and says that the link to the basic rule isn't proved.
*Section 2, replace the first sentence by:* "*The rule* means the one-third wave rule from the SM paper: … It isn't the paper's selected basic rule. That one adds the neighbours with factor 1 and counts modulo q. In two or more dimensions it has no exact local energy with real values either *(checked proof, D13)*. It keeps one modulo q."
*Section 8, item 1:* "With the rounded rule (and, on paper, with the selected one), any gravity that rests on an exact, additive, real-valued local energy is excluded." Elsewhere, write "rounded" for "selected".

**2. Section 4.1, *Meaning*: "an exact energy needs a straight line" is false.**
Critic K1 found a bent rule in case 2 with an exact, never negative energy that looks at neighbours (K1/REPORT-D13, section 4). It doesn't travel.
*Replace by:* "Within rules of this form, the only exact energies we know that can travel belong to straight lines."

**3. Section 1, item 2 contradicts section 5.**
Section 5 says that only the derivation "examined most closely" uses the three things, and that others start elsewhere (also D16, R7).
*Replace by:* "**The derivation of general relativity that we examined most closely uses three things OI doesn't supply:** … Other roads start elsewhere, but all must end at one light cone and one shared, conserved energy and momentum. OI has shown neither."
*Section 6, row 2:* "Not shown. It fits one road best."

**4. Section 7, item 3: "In OI the net of cells is fixed."**
SM.md:104 states a principle that the net may change with the state, but gives no rule for it.
*Replace by:* "OI's linear rule keeps the net fixed. The SM paper names a principle of changing nets, but gives no rule. We didn't test one."

**5. The positive result lacks two warnings (sections 1, 4.10, 3 N).**
- The energy density can be negative in places (C10, K1/REPORT-C10, R5). *Add to sections 1 and 4.10:* "The total is never negative, but the density can be negative in places."
- "Heats hundreds of times faster" holds for a slowed version. With OI's own wave speed the heating accelerates: 4,900 at tick 100, 887,000 at tick 600 (K2/REPORT-D15). *Replace by:* "When rounded, it heats about 600 times faster than OI's rule in a slowed version, and ever faster at OI's wave speed. Starts that break the constraints can grow without limit."

**6. Missing: what this means for your papers.** Add a short section:
- GR.md section 8.7 obtains Newton's law with G and the energy per surface element supplied. The report never says so; its Verlinde row names only section 7.3.
- The direction result limits GR.md lines 120 and 176 to spheres (K2/REPORT-D3).
- Waves of the rounded rule last about 0.25·q² ticks. With q = 65,536 and Planck-length ticks that is about 10⁻³⁴ seconds (K1/REPORT-D9; *extrapolated*).

**7. Smaller points**
- Section 8, item 2 has two headings. Delete the first.
- "Direction 11" and "direction 6" (section 9) are unexplained.
- Section 3 B: the one-to-one version lasted 25 ticks at strength 10, and 34 only with a longer search. Up to 3% of cells stayed unmatched.
- Section 1, "independently": add "but they are the same AI model, so agreement counts for less".
- Section 3 A: "General relativity avoids this because…" has no label. Add *(argued)*.

## Labels of eight claims

| Claim | Label right? |
|---|---|
| 4.1, q values and whole numbers | Yes (R6, R2). Wrong rule name, see 1 |
| 4.1, any function of the sum | Yes, two critics. The *Meaning* goes too far |
| 4.2 | Yes (R1) |
| 4.5 | Yes (L2/REVIEW-L1) |
| 4.6 | Yes for the net. For continuous space I found no outside check: write *(proof on paper, unchecked)* |
| 4.9 | Yes (C9) |
| 4.10 | Yes for the balances (R5). The step to gravity is a paper proof |
| Gravity forces one speed | Yes (K1/REPORT-D20). Add: "The Newton case needs a field that acts at once" |

## Hard sentences

| Text | Clearer |
|---|---|
| "states that don't record places and ticks" | "a description in which the numbering of places and moments has no physical meaning" |
| "a label that isn't the driving energy, read through a hidden medium" | "an outside reading that shows the inside energy without steering the motion" |

Define once: light cone, surface gravity, Unruh temperature, spin-2, tensor field, hidden noise, q, and the issue numbers.

## Is the answer fair?
Mostly. "No, not today" is supported. Two things tilt it. Against OI: a rule that isn't the selected one stands for OI, and changing nets are untested. For OI: "OI's unrounded waves" sounds native, although the papers leave their link to the basic rule unproved.
