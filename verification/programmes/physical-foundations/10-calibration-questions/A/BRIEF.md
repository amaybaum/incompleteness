# Task A: the thermal slope at zero frequency
You are an independent investigator. Another person works on the same question separately; you won't see their work.

*GR* bases ħ on the slope of a rate ratio at low frequency (H-slope, line 90 and later). Its lattice support is described at lines 670 to 674, with the conditions called H-Hawking.

**Model.** One space dimension, c = 1. A free massless field on a stationary background with flow v(x), horizon at v = −1, surface gravity κ = v′ there. In the freely falling frame the dispersion relation is (ω − vk)² = Ω(k)², Ω(k) = (2/ε)|sin(kε/2)|, with fixed ε > 0. Modes with cutoff-scale k start in their freely falling ground state.

**Quantity.** R(ω) = |β(ω)/α(ω)|² is the ratio of the negative-norm to the positive-norm coefficient of the stationary outgoing mode at frequency ω. Let b₀ be the limit of −d ln R/dω for ω → 0 at fixed κ and ε.

**Question.** Is b₀ = 2π/κ exactly, for fixed κ and ε > 0?
Treat at least: (a) the exactly linear flow of de Sitter space; (b) a smooth flow with the same κ, finite width and finite limits at both ends; (c) what it means that the lattice keeps its proper spacing while space stretches, and what the condition "cutoff dynamics is adiabatic relative to κ" (H-Hawking iii) carries. If b₀ differs from 2π/κ, give the leading size and the sign, if you can, and say on what it depends. Say whether the leading correction found for the simpler dispersion Ω² = k² − ε²k⁴/12 is the same.
You may use one chiral half of the field as a simplification. Then say what that leaves out.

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
