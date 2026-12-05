# H6 and H7 under general deterministic evolution

**Goal link.** Determine whether the hidden predictive memory and capacity results depend on microscopic bijectivity. [Dependency audit issue #1741](https://github.com/amaybaum/incompleteness/issues/1741) · [Owner authorization for independent plan review](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7383778847)

## Fixed claim scope

Use the stated finite observation horizon and a faithful deterministic realization of the same visible joint law. Its complete admitted state is the pair (X_t, H_t), with a fixed visible projection, a finite counted hidden carrier of size m, an arbitrary supplied initial law including correlations, and one forward map of the full state. Any clock, controller or record influencing later evolution belongs to that state. Replace bijectivity by a function and hold the other hypotheses fixed. State where finite hidden capacity enters the bound.

## Two proof dependency checks

- **H6.** Start with the Main theorem's conditional hidden laws at equal visible endpoints for positive-probability histories. Check faithful transfer of the joint visible law, conditional pushforward under the fixed-endpoint next-step function, the total-variation contraction, and the chain of one-step information and capacity inequalities. Identify any step requiring an inverse, injectivity, an invariant measure or a special preparation. [Main theorem and proof](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/papers/Main.md#L618) · [Existing Lean theorem](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/lean-mathlib/OIBridge/HiddenMemory.lean#L1)
- **H7.** Apply the same dependency check to the complete remaining visible future on the fixed horizon. Verify the conditional data-processing step and the exponentiated bound m >= 2^I*, with I* the supremum over times of past-future conditional mutual information given the current visible value. Use the existing readout-function bound and identify the scope of the current Lean wrapper. [Main theorem and corollary](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/papers/Main.md#L518) · [Existing capacity lemma](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/lean-mathlib/OIBridge/C3Necessity.lean#L1) · [Reviewed dependency rows H6 and H7](https://github.com/amaybaum/incompleteness/blob/8cf878d4ffe50d5952530311e85e9eef8155ec5b/verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md#L224)

## Single non-injective control

Check a candidate finite deterministic trajectory pair with visible transcript (b, blank, b, blank) for two supported bit values, common visible endpoint before readback, and an actual state merge only after the final bit read. Give a full counted state and forward rule including the stage, verify faithful visible records and specify the finite horizon. Use the pair to check the distinction between predictive memory through a read and permanent microscopic information preservation. If a genuine dependency appears in H6 or H7, retain it and give the exact failing step or a scoped counterexample.

## Review and authorization

This is a paper check of two existing claims and one control. It uses the reviewed dependency reasoning and leaves formal Lean signatures, manuscript wording and the posit ledger under their existing change gates. Return the plan for a separate execution decision after independent acceptance.
