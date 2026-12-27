# Task C: what is counted at the horizon
You are an independent investigator.

*GR* counts one boundary mode per area ε². Its lattice reading counts links that cross the horizon (H-link, line 120). It says that this density depends on the orientation of the surface. The conclusions on ħ and on the entropy coefficient use a count that goes with the area.

**Questions.**
1. Is there a count of boundary modes on the cubic lattice, made from the lattice and the surface alone, whose leading term depends on the area alone and not on shape or orientation? Define the class of counts that you treat, as widely as you can, and prove your result for it. Include counts over longer links with weights.
2. If a class can't do it exactly: how close can it come, and what does that cost?
3. Go through *GR*'s conclusions that use the count (ħ, the coefficient 1/4, the same ħ at all horizons, the local gravity argument in line 176, black holes). For which family of surfaces does each one need "area alone"? What is the weakest dependence that is enough for each?
4. The calibration needs the change of the entropy in one exchange, and a fixed set of links doesn't change. What must a count supply so that it gives both the density and its change? Keep apart what the lattice supplies and what is assumed.

**Material.** TEXT.md has passages of the paper *GR* with line numbers, and short extracts of earlier records. Treat what they take from elsewhere as imported. The records can be wrong; check what you use.
**Not allowed.** Any other file of the project, any other branch, any website or search, other agents, changes on GitHub. Don't commit or push. General textbook knowledge is allowed; say where you use it.
**Tools.** Paper calculation and Python (numpy, scipy, sympy, mpmath, if present). Keep each run under a minute. Scripts stay in a new folder `work/`.
**Exposure.** Before opening TEXT.md, write down in one to three sentences what you already know about this paper, its author's work, and the published answer to the question, if any. Put this at the end.
**Rules.**
- Assume nothing that the question doesn't give. If a step needs a further premise, name it exactly and go on conditionally.
- Keep apart: proved, computed, argued, imported from the literature, not decided.
- State the class for which each result holds. "I found none" isn't "there is none".
- Test your own favourable result: look for the case where it fails.

**Return, as your final message, at most 1100 words, plain short sentences:**
1. The answer in two or three sentences, with its verdict.
2. The derivation, step by step, so that a reader can repeat it.
3. Conditions used, each with its line in *GR* or "not in the passages".
4. The strongest objection to your result, and what remains of it.
5. What *GR* may say on this basis, and what it may not say. No text proposals beyond that.
6. Numbers, with the control that could have failed. Add the decisive script if it has at most 50 lines.
7. Exposure.
**Time: 20 minutes at most.** An honest "not decided, because …" is a good result.
