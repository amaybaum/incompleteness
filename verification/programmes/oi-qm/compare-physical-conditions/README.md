# Comparative physical assumptions · #2177

Start with the [consolidated comparison](COMPARISON.md), [findings and reproduction guide](FINDINGS.md) and [review corrections](review/RESPONSE.md). The [two-table proof](ASSESSMENT.md) replaces the opening R4 test below. It removes the need for local tomography from that test. The [reports on observation](A/REPORT.md), [geometry](B/REPORT.md), [apparatus](C/REPORT.md) and [composition](D/REPORT.md) preserve the arguments as reviewed. The corrections govern their interpretation.

## Historical opening comparison

The opening scope and next steps below describe the earlier checkpoint. Current authority and status are tracked in #2177 and draft #2178.

### Which physical assumptions can a reconstruction supply?

Opening paper comparison for [#2177](https://github.com/amaybaum/incompleteness/issues/2177) · [scope](https://github.com/amaybaum/incompleteness/issues/2177#issuecomment-8300810444) · 2 January 2027

**Goal link** — #1973 M1–M5. Find an independently justified physical route to the cell hypotheses of Main §3.2. The first test is whether separate readings suffice to identify a joint state. A second test asks whether a recording interaction produces correlations beyond mixtures of independent preparations.

**Opening finding.** A sharp marginal already forces a product table of local readings under the conditioning assumptions below. Concluding that the *state* is a product needs a way to rule out differences invisible to those readings. Imposing local tomography supplies that step, but would import a conclusion the present OI route seeks to derive. This distinction also affects the proposed test of strong links.

## 1. Exact comparison at the level of states

Baseline: `papers/Main.md` §3.2 and `verification/lean-mathlib/OIBridge/CellsTwo.lean` at 0fb48b8664a1da60236bcd62d9f8c5cc694d6cfc. Main uses compact finite-dimensional convex sets, affine readings, independent products, conditioning and extensions of contacts. In this section, **local tomography** means that probabilities of joint local readings distinguish any two distinct states of the group. It is stronger in form than R6, which allows sequences of interventions before the readings. The following are paper deductions in the specified setting. They have not been verified in Lean.

### What R1 buys toward R2

Let the marginal of cell A be sharp a and the rest have state b. The R1 effect attaining one uniquely at a makes a extreme. Indeed, in any convex decomposition of a, every term with positive weight must also attain one.

For each binary reading on the rest, assume both outcomes have conditional states on A when they occur with positive probability, averaging back to a when the outcome is ignored. Extremality forces every such conditional state to be a. Hence for any A reading e and any such outcome f,

    p(e,f) = p(f) p(e | f) = f(b) e(a).

For p(f) = 0 the joint probability is zero directly. This proves agreement with the product table. If joint local readings separate states across this cut, the group state equals the product, giving R2. The argument only needs separation from the candidate product at this sharp marginal. Full tomography is sufficient and may be unnecessarily strong.

**Check on the inference.** At the level of tables, attach a hidden binary tag to a product preparation. Let every local reading ignore the tag, and let a later joint test read it. Both tags satisfy the same displayed equation. They disagree on the later test. This example tests only the inference from tables to states. It is not claimed to satisfy the full OI cell axioms. R6 permits distinct states when a permitted continuation distinguishes them.

### A conditional test for R4

For a pair, suppose that R1 and the product conclusion of R2 hold, that the two-cell probabilities separate states by joint single-cell readings, and that a particular R3 contact C with ready state r is available. Keep its required extensions to additional systems. Use pure to mean extreme, and mixed to mean non-extreme.

For sharp x and r, the product of x and r is extreme. In any decomposition, both extreme marginals must be unchanged in every positive-weight term. R2 then fixes each term to the same product. An affine bijection preserves extremality, so C sends this input to a pure joint state.

* If one output marginal is mixed, the output cannot be a product. A product with that marginal admits a nontrivial decomposition by bilinearity. Nor can the output equal a mixture of products, by extremality. Separation by the stated readings then excludes a mixture with identical readings. This gives the R4 witness for that contact.
* Conversely, if the output satisfies R4, neither marginal can be sharp by R2. Each is then in the relative interior of the nontrivial single-cell set and hence mixed.

Thus with these extra assumptions the search reduces to a sharp product input that a valid recording contact sends to an output with a mixed marginal. A random local reply alone does not certify a mixed state. A sharp state can give a random answer to another question.

**Dependency check.** Do not use `notes_of_two_facts` to obtain the separating assumption in this route. The baseline proof already uses the strong-link hypothesis through its inputs. Inspect `blank_everywhere`, `three_numbers`, `notes_of_two_facts` and `two_facts_rules` separately. The two-cell test above is an alternative conditional criterion, not a derivation of R4 from the microscopic law. Neither purification in another theory nor a Bell violation is being assumed as a native recording contact.

## 2. What transfers from the comparison?

| Line | Starting structure in the source | Consequence relevant here | Test before transferring |
|---|---|---|---|
| A · Observer resources | [Spekkens](https://arxiv.org/abs/quant-ph/0401052v2) imposes a balance between known and unknown answers. [Gonda, Fankhauser and De les Coves](https://arxiv.org/abs/2608.25800v1), §3 and discussion, specify linear symplectic structure, records and ready states. | For complete records and Poisson ready states in the latter model, prediction and retrodiction separately can be unrestricted while repeatable measurements still face a restriction. | Vary the supply of ready states while fixing dynamics. Score recovery of a past value, prediction, repeatability on the same specimen, service on fresh inputs and renewal separately. |
| A · Environmental information | [Dürr, Goldstein and Zanghì](https://arxiv.org/abs/quant-ph/0308039v1), §6, use the wave function, Bohmian dynamics and the equilibrium measure. | Their conditional distribution of subsystem positions depends on the environment through the conditional wave function. | Identify the target, environmental variables, ensemble and accessible statistic independently. Test whether adding a stored timing record or a returning signal changes the conditional law. A sufficient statistic for one time need not suffice after an intervention. |
| B · Questions and geometry | [Höhn and Wever](https://arxiv.org/abs/1511.01130v7) combine information limits with complementarity, dynamics and restrictions on questions. [Müller and Masanes](https://arxiv.org/abs/1206.0630v4) study directional systems with composition and reversible interaction assumptions. | These routes reach qubit structure in different domains. | For R1 and R5, exhibit the actual preparations and separating effects. Check all six ordered cross-evaluations for the three questions against the strict interval (1/4, 3/4). Account for any assumed continuous controls and local tomography. |
| C · Instruments | [Loveridge and Busch](https://arxiv.org/abs/1012.4362v2) examine restrictions from additive conservation in quantum measurement. [Woods, Silva and Oppenheim](https://arxiv.org/abs/1607.04591v4) include a finite quantum clock in the dynamics. | Conservation, timing error and disturbance impose different experimental conditions. | For R3, identify a conserved quantity if used, its domain, a supplied or manufactured reference, clock back-action and the cost of the next use. Test reversibility on the joint state and preservation of the question on every required input. |
| D · Composition | [Chiribella, D’Ariano and Perinotti](https://arxiv.org/abs/1011.6451v3), Postulate 1, require purification with essential uniqueness alongside five operational axioms. [Navascués et al.](https://arxiv.org/abs/1403.4621v1) examine correlations beyond the quantum set that satisfy several proposed restrictions. | Purification concerns extension of a state. R4 asks for an output of a specified recording contact. Bell experiments additionally constrain settings and causal separation. | First test the contact criterion above. Then independently check whether every physical extension is covered by one representation, including independent settings and no signalling. A bound on one Bell score cannot settle the whole family. |

## 3. Independent follow-up

Use the source papers and pinned baseline for separate initial accounts. Record prior exposure. The opening writer saw the owner's discussion, including summaries of earlier OI work. This text is an initial comparison, not an independent replication. Keep live reader work and Claude's investigations separate. No unpublished comparisons, shared results or changes to those threads.

For each proposed implication, list its inputs, observable conclusion, domain, accessible controls and a counterexample if one input is withdrawn. Trace the operational target backwards and the proposed dynamics forwards. At the first mismatch, classify the condition as derived, additional premise, unresolved or incompatible within the stated domain. Distinguish physical implementation and empirical evidence from mathematical sufficiency.

**First review question.** Can sharp-marginal product separation be proved independently for all permitted continuations, without postulating general local tomography? For R4, can a concrete separating inequality on the observed table replace tomography altogether? A strict bound on all products extends to their mixtures by affinity and would certify a particular witness. Failure of one proposed inequality would leave other witnesses open.

Before formalization, check for existing lemmas on extreme marginals, products and contacts. A useful Lean target would state exactly which restricted separating hypothesis suffices and expose every use of it. Literature attribution and physical availability require separate checks. The next decision is whether to authorize the four investigations, their critical review and formalization. No change to premises or scientific status follows from this draft.
