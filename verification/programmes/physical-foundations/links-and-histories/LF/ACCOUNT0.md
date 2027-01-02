# LF: first account (before the main work, before the hints, before any other folder of this round)

**Task 1, what I expect.** `fair` is bookkeeping: right, true of any run, and about the mean of the *amounts*, nothing about angles. Its two hypotheses are both needed (without the second the device can be drained). I expect that no body-by-body equality of amounts is needed. `starts_enough` is one line of linear algebra: a vector in the span of L that is orthogonal to L is 0. I expect that `no_quantum_starts` uses more than it must: the yes/no halves needn't be checkable one by one, only the two mixtures; and the positive parts may be general weights. I expect that checkability can't be dropped (the six-place world is a counterexample).

**Task 2, approaches seen**
1. *Gentle comparisons ⇒ quantum tables, any number of bodies.* The paper proof has three steps that aren't in Lean (the after-state, pairs, the sign's "5") and one borrowed theorem from memory (gates). Most valuable: it is the strongest positive statement of the two rounds.
2. *From networks to the four hypotheses of `network`*: long bookkeeping, for a counterexample world. Less value, more cost.
3. *Ball from contact / from P*: P rests on a published classification. Poor cost.
4. *Likeness under later acts for any number of bodies*: an easy induction; little content.

**Choice: 1.** *Idea to avoid the gate theorem:* chances are non-negative for every chain "helpers, comparisons, single answers". With one helper a controlled sign comes out. With it each diagonal factor a + b·(±1 by the parity of a set S) is a physical filter. Every vector without a zero entry is exp(Σ c_S·parity_S), a product of such factors. So all quadratic forms are ≥ 0 directly, and no list of gates is needed.
*I also expect* that only quarter turns are needed for bodies; "every direction" is needed only for single questions and single preparations.

**What would prove me wrong:** a table that meets the rules and isn't quantum; a rule that must be assumed in matrix form; a wrong sign in the product rule for XY, YX; or that quantum tables themselves fail one of the rules (then the theorem would be empty).

**Danger:** the sum rule "a comparison averages like the product of two single answers, also for linked bodies" sits in the very idea of a table. It must be named as supplied, not hidden.
