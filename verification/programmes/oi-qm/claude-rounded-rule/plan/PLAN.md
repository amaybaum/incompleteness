# Can OI's rounded rule carry matter? Literature assessment and costed plan

29 December 2026. For the owner's approval. No experiment has been run for this plan.

## 1. Summary

- **Literature on A:** partly answered. Each required property has been achieved, but I found no model that has all of them at once. The remaining gap is narrow and stated in section 2.
- **The compact survivor among the 160 starts:** it may be a simple standing pattern, not bound matter. Section 3 gives the reason. It is quick to check, so that check comes first in B2.
- **B1 has a sharp question:** does the rounding noise fade at long wavelengths? A hand estimate says that if it doesn't, waves gain nothing from physical scale in three dimensions.
- **Recommendation:** approve B1 and B2 as the core, and A as a small counting question only. Total: 90 minutes, 1,200 processor seconds, six participants.

## 2. Literature

I searched with general terms only and named neither OI nor the owner. "Read" means that I read the relevant passages in the original. "Abstract" means only the abstract or a catalogue entry.

| Work | Exact reversal | Exact energy, with binding | Exact momentum | Three or more bound particles | Basis |
|---|---|---|---|---|---|
| Hardy–de Pazzis–Pomeau type lattice gases | yes | no binding | yes | no | earlier round |
| [Levesque and Verlet 1993](https://link.springer.com/article/10.1007/BF01048022): molecular dynamics on whole numbers | yes | **no**, only approximate | yes, if each pair's force is rounded once for both partners (my inference) | yes | abstract, and [a later paper by Hoover](https://arxiv.org/abs/1801.09899) |
| [LaBudde and Greenspan 1976](https://link.springer.com/content/pdf/10.1007/BF01396562.pdf): particle systems in discrete time | not on a finite state set; it uses real numbers | yes | yes | yes | abstract |
| [Yepez 1993/1996](https://arxiv.org/abs/comp-gas/9403004): lattice gas with attraction and heat particles | yes, in one version | **no**: "imperfect tracking of interaction energy" | yes | short-lived clusters only | read |
| [Nozawa and Kondo 2009](https://arxiv.org/abs/0802.4365): reversible molecular automaton | yes | yes | **no**, stated explicitly | yes | read |
| [D'Souza and Margolus 1999](https://arxiv.org/abs/cond-mat/9810258): reversible cluster growth | yes | yes, with latent heat | not claimed; the cluster doesn't move | yes | abstract, parts read |
| [Chopard 1990](https://iopscience.iop.org/issue/0305-4470/23/10): moving "strings" | yes | elastic energy | not confirmed | yes, as chains | abstract, and [his later review](https://ergodic.ugr.es/jmarro/fisico/pages/Automatas&LattBoltzm.pdf) |

**Three lessons for us**

1. **The gap in A.** I found no local, exactly reversible model on whole numbers that keeps energy, binding included, and momentum exactly, with at least three particles whose bonds can form and break. Yepez named this improvement as future work in 1993. My search wasn't complete, so this doesn't show that nobody has done it.
2. **A warning for A.** In Yepez's reversible version the attraction disappears once the heat store is half full. A lasting body therefore needs a heat store that is large or cold.
3. **A link to OI.** Chopard's solids use the same kind of update as our wave rules: average of the neighbours, twice, minus the earlier value ([formula in a later paper](https://arxiv.org/abs/1211.1732)). But there the value stored in a cell *is* the particle's position. So these solids move in value, not from cell to cell. They don't answer B2.

**For B1 and B2**

- Localized vibrations in lattices ("breathers") need a minimum energy in two and three dimensions for many laws ([Flach, Kladko and MacKay 1997](https://arxiv.org/abs/patt-sol/9701003); exceptions in [Kastner](https://arxiv.org/abs/nlin/0304058)). In a warm lattice their lifetime grows exponentially with their energy, visibly so above about ten times the local thermal energy ([Archilla, Bajārs and Flach 2025](https://arxiv.org/abs/2411.06044)). **So small starts may be the wrong place to look:** B2 must include strong ones.
- Systems driven in time steps can heat extremely slowly when the steps are fine ([Pizzi, Nunnenkamp and Knolle 2021](https://arxiv.org/abs/2104.13928)). The rounded rule has no step size to refine, so this can't be assumed here.
- Reversible rounding of simple rotations is well studied ([Lowenstein and Vivaldi 1998 and later](https://web.ma.utexas.edu/mp_arc-bin/mpa?yn=00-148)). I found no study of heating in a rounded, reversible wave rule in three dimensions.

## 3. What we can say before computing

**The rule.** New value = (sum of the six neighbours ÷ 3, rounded) − earlier value, modulo q, in three dimensions.

**Standing patterns (short paper proof).** Measure values from a uniform background away from the ends of the alphabet. If every neighbour sum is −1, 0 or +1 in both starting slices, the rounded term is zero everywhere. Then each value simply changes sign every two ticks, for ever. Such a pattern stays compact, but nothing binds it and it can't move.

**What this means for the survivor.** The search used blocks of 2×2×2 cells, 40 starts for each of the largest values 1, 2, 3 and 6. The record gives only the count, not which start survived. It was followed for 36 ticks. A standing pattern of the kind above is the simplest explanation, but this is a prediction, not a result. The program has a fixed random seed, so the start can be regenerated exactly.

**Heating (estimate).** The rounding error is −1/3, 0 or +1/3 per cell and tick. If it behaved like independent noise, it would add 2/27 of energy per cell and tick, which matches the 0.0734 measured earlier. Then in three dimensions the number of periods a wave survives would depend on its amplitude, but **not on its wavelength**. A gain with physical scale is possible only if the noise is weaker at long wavelengths.

**One open inconsistency.** Earlier runs at amplitude 30 gave an error of 0.126 after 100 ticks and 0.74 after 400. Independent noise would give about 0.25. So the simple picture is incomplete, which is a good reason to measure.

## 4. The three investigations

### B1. Does conservation improve with physical scale?

**Two separate programs** by two investigators who don't see each other's work.

- **Varied one at a time:** wavelength 16 to 128 cells, amplitude, alphabet size q, box size, duration, and a cold or warm background.
- **Measured:** heating per cell, absolute and relative; energy drift and fluctuation inside blocks of growing size; the strength of the rounding noise at each wavelength; the coherence life N, counted in wave periods.
- **Physical scale against resolution:**
  - *Physical scale:* longer waves at fixed amplitude, q and background.
  - *Resolution:* larger amplitude and q together. This makes the rounding relatively smaller and counts as better numerics, not as physics.
- **Useful lifetime:** N as a function of wavelength. It must grow, because the number of periods is already the lifetime relative to the travel time.
- **Controls:** the exact linear rule (no heating); random rounding (noise equal at all wavelengths); rounding on the links between cells (noise that must fade at long wavelengths); exact reversal of every main run.

### B2. Is there compact matter, and can it move?

One investigator, in this order:

1. **Regenerate the survivor** (a few seconds). Test it against the standing-pattern rule, follow it for much longer, and disturb it.
2. **Paper work on obstructions.** Can a body that repeats itself after moving exist, and what minimum size or strength would it need? Both exact and approximate bodies.
3. **Search, exact movers:** small starts, also with the background at the *end* of the alphabet, where the wrap-around gives a strong force. The earlier search left this out.
4. **Search, approximate bodies:** strong and extended starts, with and without a push. A body counts as localized while at least half of its energy stays within a fixed radius.
5. **Interactions,** only if a candidate exists: a hit by one small carrier, two bodies, a warm background.

All searches state their size and limits. Finding nothing is evidence for that range only.

### A. Reversible bound matter, counting only

- **Question:** for three particles with two bonds that may break, does a local step exist with exact reversal, energy with binding, and momentum? For every fixed surrounding, the number of incoming and outgoing states must be equal in each energy and momentum class.
- **Result wanted:** one explicit step, or a proof that none exists in a stated class.
- **Kept for later:** the physical test, whether a pushed body keeps its speed for longer than sound needs to cross it. It needs a complete law and doesn't fit into this budget.

## 5. Decision rules, fixed in advance

**Scale gain (B1).** Fit N as proportional to $\lambda^{s}$, with wavelength λ, at fixed amplitude, q and background.

- **Gain:** s ≥ 0.3, with the 95 % range above zero, in both programs. In addition, the drift of the long-wave energy per period must not increase with wavelength.
- **No gain:** the 95 % range lies below 0.3 in both programs.
- **Undecided:** everything else, or if the programs disagree by more than their errors.

**Matter (B2)**

| Level | Meaning |
|---|---|
| M0 | nothing compact beyond the standing patterns of section 3 |
| M1 | a compact body that does more than that, but doesn't move |
| M2 | a body that moves at least three of its own diameters and stays localized for at least ten sound-crossing times, in at least 90 % of 100 slightly disturbed starts |
| M3 | M2, and it survives at least half of the hits by a small carrier |

**Consequence for the rounded rule**

| | M0 or M1 | M2 | M3 |
|---|---|---|---|
| **Gain** | retain; next round on matter | retain; next round on impacts | **promote** to leading candidate |
| **Undecided** | retain; repeat the unclear point | retain | retain; next round on scale |
| **No gain** | **deprioritize** | retain; ask whether matter needs the waves | retain; ask whether matter needs the waves |

- *Promote* means a dedicated programme, not adoption. Adoption is a separate decision.
- *Deprioritize* means no further round unless something new appears. It isn't a proof against the rule.
- Reduced heating per cell alone never promotes. Steady heating per cell alone never deprioritizes: the measure is macroscopic.

**My prediction, to be tested:** the survivor is a standing pattern, and there is no gain with scale. I will not tell the investigators this.

## 6. Resources

| Role | Processor seconds |
|---|---|
| B1, first program | 300 |
| B1, second program | 250 |
| B2 | 320 |
| A | 60 |
| Critic, for the central claims of all three | 120 |
| Coordinator, joining and final check | 50 |
| Reserve, not to be used for searching | 100 |
| **Total** | **1,200** |

**Basis:** the earlier search in a box of 80³ cells handled about 400 million cell updates per processor second. A wave of length 128 followed for ten periods needs about 2 seconds.

**Time, 90 minutes:** 10 for setting up and freezing the questions, 40 for the investigations, 5 for freezing the first returns, 15 for criticism, 20 for joining and correction.

**Participants, six:** coordinator, two for B1, one for B2, one for A, one critic.

**Trade-offs**

- **One critic and no fresh final reader.** The last round's final reader found 36 points. You could leave out A and use its place for a final reader. I recommend that only if you value a cleaner report more than the start on A.
- **B2 has one investigator.** A positive result would be checked by the critic with a separate program. A negative one would rest on one search.
- **Wavelengths stop at 128 cells.** This gives a factor of eight. A slow gain could be missed and would count as undecided.

## 7. Stopping conditions

- **B1:** stop a series when a control fails; stop when the 95 % range decides "gain" or "no gain"; stop when the background heat reaches the ends of the alphabet, because after that a different effect rules.
- **B2:** stop step 1 as soon as the survivor is explained; end the search at its budget; go to step 5 only with a candidate at M1 or above.
- **A:** stop at the first valid step, at a proof, or at 60 seconds.
- **The whole round:** stop at 90 minutes, at 1,100 processor seconds without the reserve, at a conflict over files or records, or if protected material is met.

## 8. Independence and records

- Fresh investigators get only their question, the rule and the definitions. They see no earlier results, no predictions and no literature conclusions. The B2 investigator gets the old program and its count.
- First returns are frozen with checksums before anyone compares them.
- Unpublished results, constructions and working branches of Codex and of your separate investigation are not consulted.
- No manuscript change, no new assumption, no release, no merge. #2095 and #2103 stay open and unmerged.
- **Needs your permission:** at the end, one comment on issue #2099 and one push of the new record, in its own folder, to the branch of #2103. That push starts one automatic check run. Without it, the results stay in files that I send you.
