# A. First pass on records and observers

I started from the assignment alone. I have read no issue comments, other investigations, or source text for this pass. I will use the pinned public `papers/Main.md`, public papers on Spekkens’s toy theory, Gonda et al. (arXiv:2608.25800), and Dürr, Goldstein and Zanghì on quantum equilibrium. Prior familiarity with elementary hidden variable and conditional probability arguments informs these hypotheses.

## Competing hypotheses and tests

1. A bound on accessible information at each time also bounds what all later records can show about an earlier state. This predicts that any later record identifying that state would violate the current bound. Try an invertible interaction that replaces a hidden coordinate while retaining its old value in memory.
2. The bound only restricts the current state conditioned on a specified record. In this case adding a new simultaneous record might invalidate the bound, but coarsening a sufficient environment cannot. Test this by counting possible current and past states separately on record fibers. Look for a distinction between a fresh random output and a reproducible output.
3. A stronger process restriction, such as retaining the earlier state or reversibly decoding it from the current state with the records, transfers a bound to the past. Predict that injectivity on each relevant fiber suffices for a finite support bound. Check whether the converse requires a universal quantifier over preparations.

I will separate inference about a past microstate, forecasting a future outcome, repeating a test, retaining an apparatus for further use, and making another apparatus. I will check what each paper actually constrains and whether an example uses physically allowed operations. A finite obstruction or example alone cannot certify a quantum reconstruction.
