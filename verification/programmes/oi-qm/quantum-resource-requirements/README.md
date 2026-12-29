# What does a world need to reproduce quantum predictions?

**WP-2 · [#2100](https://github.com/amaybaum/incompleteness/issues/2100) · QR-WP2-20261229-01**
[Authority](https://github.com/amaybaum/incompleteness/issues/1973#issuecomment-8176755363) · [Milestones](https://github.com/amaybaum/incompleteness/issues/1973) M1–M5. The goal is to identify physical resources and accessible operations needed to realize scalable predictions, and tests that could distinguish specific alternatives. Scientific assessment for the owner. No premise or integration decision.

Start with the [decision paper](DECISION.md), then apply the [review qualifications](REVIEW.md) to the preserved initial findings. The [measurement design](DESIGN.md), [exact interpretation of Lean](FORMAL.md) and [focused literature checks](SOURCES.md) separate prospective tests, formal conclusions and known precedents. The controlled scope is research only.

## Common comparison

For each claim give a preparation family, an independently described set of allowed experiments, their timing and the data retained at the output. Compare on that domain. Count failures as outcomes unless explicitly studying conditional distributions. A budget includes apparatus already present, correlations, any controller and traffic bypassing the proposed carrier. Place a cut before a later choice when a claim needs one. State whether the choice is free conditional on all pre-existing records. Distinguish the logarithm of the number of distinguishable microscopic configurations, their entropy and the information they carry about the input.

| Investigation | Decisive question | Attempt to overturn it |
|---|---|---|
| A · Memory | What grows even at fixed error when the transported quantity is classical? | Allow shared randomness, failures, environmental records and interaction |
| B · Accuracy | What local tests control a whole adaptive experiment? | Increase dimension, depth, inaccessible correlations or side information |
| C · Preparation | Can the input family actually be made and tested within the claimed cost? | Charge for programming, hidden supply, unsuccessful trials and reset |
| D · Composition | What follows in three alternatives or unequal products given the two-level sector? | Close the actual contact menu under mixing, conditioning and reuse |
| E · Experiment | What specified restriction would force a detectable discrepancy? | Include choice dependence, cumulative leakage, calibration and alternative explanations |

The order of limits matters. Hold all physical budgets fixed before increasing accuracy or size in one comparison. In the other allow stated growth and charge the resources required. A lower bound excludes a class only for the domain and error convention in its premises. A counterexample needs all the actual premises. Require a construction to identify its supplied physical inputs and its attainable observations. Keep formal statements, analytic arguments, finite calculations and proposals distinct.

## Starting points and verification

Baseline release 3.2.3 at `f6541a73076f614eb961ff7fe64ded64bddf98e0`. The [obligations index](../OBLIGATIONS.md), [method guide](https://github.com/amaybaum/incompleteness/issues/1958) and [historical index](https://github.com/amaybaum/incompleteness/issues/914) distinguish conditional results from physical sourcing. The new comparisons vary budgets and available operations together. Planning references give questions, without importing answers from parallel work. No frozen programme or observation data is used.

Preserve separate first attempts before comparison. Record failed tests. Compare original sources after sealing. Publish corrections forward. Independent reviews address the hypotheses on pushed checkpoints. Stop at a conditional proof, explicit obstruction, stated dependency or budget limit for each route. The complete evidence serves owner review only.

## A delayed experimental choice

The writer's independent derivations, before comparing the screened returns or searching the literature, are in [CUT](CUT.md), [ACCESS](ACCESS.md) and [PROGRAM](PROGRAM.md). The question is related to the established Hidden Matching problem. The graph and information calculations are research proposals. No priority claim. Sources, review and disposition follow separately.

One sector has a direct kernel proof. [Screen.exact_limit](Screen.lean) takes a full set of distinct binary rows on a vertex list, at most $2^a$ possible messages, and distinct queries labeled by a symmetric function of two different vertices. A message and a query determine some valid pair and its correct binary parity for every input in that message. Then twice the query count is at most $a(a+1)$. The proof counts representative columns in each class. Every determined pair uses a dependent column. Each such column contributes at most one edge to the representatives plus its pairs with other dependent columns. The current extension Screen.iff_basis proves the sharp feasibility criterion for binary shifts with all vertices, nonzero queries and all sign rows. A list of at most a offsets together with zero must cover every shift by pairwise XOR and such a list suffices. Screen.one_shift proves the relabeling is bijective. The theorem is deterministic and exact. Fixing independent coins on finite input support and turning a uniform translation into uniform pairs are separate probability arguments. Information bounds and quantum instrument statements remain outside this module.

With Python 3.12 and Lean 4.33.0 on PATH, in this directory run the following.

~~~bash
python3 -IB resource.py
python3 -IB cheap.py
python3 -IB access.py
python3 -IB note.py
python3 -IB frontier.py
lean -j1 -DwarningAsError=true Screen.lean
~~~

Expect exact message lengths 1, 2, 4, 5 and 9 for dimensions 2 through 32 in powers of two. The 1,048,560 posterior checks include the uniform law in addition to denominator-four laws. They use floating logs with tolerance $10^{-12}$. The table of information bounds is illustrative, rounded in bits. The finite-field label checks are exact through degree three on 256 indices, with higher degrees on smaller examples. The sign and memory test includes all 1,792 sign-query pairs at dimension eight for each memory size. The single-note calculation tests 156 Gram factors and two menus with exact fractions. [FRONTIER](FRONTIER.md) gives a finite comparison of message count, mutual information and erasures. Expect scores 0, 1/2, 2/3 and 1 for one through four deterministic entries at dimension four. [The formal scope](FORMAL.md) covers six standalone modules with all explicit theorem dependency reports.

Three implementation changes matter. The first posterior grid omitted uniform thirds. The unshifted cubic contributes on individual basis vectors even though it cancels on the target pair. A fixed input without the additional sign randomization need not give the advertised bias. Corrected controls handle each case. Earlier scripts and diagnostics are preserved privately.

## Independent exploratory reports and controls

Read the [evidence map](PROCESS.md) for all five screened returns, their scope and provenance. For the combined local checks with assertions enabled run `bash replay.sh` in this directory. Python 3.12, Lean 4.33.0 with Std, diff and Bash suffice. The final line must read "Scoped replay and Lean inventories complete." The script compares the printed dependencies against [AXIOMS.txt](AXIOMS.txt). Its passing says nothing by itself about the correctness of the informal arguments. Timings in the initial controls are diagnostic.
