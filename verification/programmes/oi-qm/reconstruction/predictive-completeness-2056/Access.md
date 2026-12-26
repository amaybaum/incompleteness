# What could an observer actually test?

Post-disclosure analysis for #2056 and its #2055 application. These are paper deductions, using the two frozen returns and the proposals in 8099241245 and 8103797954. No experiment or formal verification is claimed.

## Challenge the inference first

Take a fair advance sign r, set a = r and b = r s_xy u, where s is −1 on the diagonal and +1 elsewhere and u is an independent sign of mean 5/11. This reproduces all 100 target probabilities. Alice is fully predictable on every trial. Replacing all reports by +1 gives the proposed modified score 25. The inference to a predictable fraction at most 3/11 fails because Bob's conditional law given r depends on x. This is a countermodel to inference from unsorted statistics alone. It requires access to x at Bob's response or equivalent dependence, excluded by appropriate causal premises.

Even with conditional no-signalling, the proposed 21/22 construction has modified score 25(21/22) + 55/22 > 25 when one can replace the predictable branches. Thus the modified ceiling is substantive. Observing the original score 25 supplies neither that ceiling nor the permission to act on a hidden label.

Specify which port an embedded observer can read, when, with what reference data, latency, accuracy and back action. A mixture label in a proof supplies no such port. Distinguish obtaining a list, knowing whether a list is reliable, transmitting a common bit in time, and actuating two reporting devices. A common bit may summarize many distinguishable records and reveal no predicted sign. A private list may be useless for joint control. Count accessible side information, including usable history, when imposing a record budget. Finite capacity gives no particular two-value bound. A memory interrogated differently after learning x is a different experiment.

## An imperfect flag with an observable penalty

Work at a fixed past history. Require fresh independent uniform settings independent of all current advance information. Require no-signalling on each raw conditional law given that history and the effective record, including any informative flag or predictor data. Include independent local random seeds as needed. Let F be a precommitted binary flag, f its mean and g_i a committed Alice sign for each setting on flagged trials. Measure e = P(F=1, a ≠ g_x) over **all** trials. Write

- W = 2J − 5I, L = 5J − 13I and S = W·C for raw product expectations C.
- D is mean diagonal agreement. D_F = P(F=1, a=b | x=y) is its flagged contribution. S_F uses E[F ab | x,y] in place of C.

For any conditional table, S − 2D = (2/5)L·C − 1. The no-signalling guessing inequality gives L·C ≤ 60 + 160 P(a ≠ g_x). To check it, let m,n be the two vectors of marginal means. The loss 140 − L·C dominates the sum of |L_ij| |m_i − s_ij n_j| by sign mismatch. Threshold both vectors at the same uniform absolute level, keeping the sign above threshold and zero below. Expected distances are preserved. For ternary Alice vector v of support k and sum h, minimizing a Bob column gives the lesser of 5k + 3|v_j| and 28 − |5h − 13v_j|. Summing and taking h = −k, −k+2, …, k gives minima 0,28,56,76,80,80 for k from zero to five. These dominate 16k. Integration and E[a g_x] ≤ sum_i |m_i|/5 give the inequality.

Consequently S_F ≤ 23f + 2D_F + 64e. Define the ideal report as (+1,+1) when flagged and the original pair otherwise. Then

    S_ideal = S − S_F + 25f ≥ S + 2(f − D_F) − 64e.

This uses actual predictive performance, without certifying K. The coefficient 64 is necessary for this form on unrestricted no-signalling tables. Flag every trial of the fair perfect-product box C=s, where S=55, D=0 and e=1/2.

Suppose actual implementation loses at most κ score units against ideal and the actual modified experiment independently satisfies S_actual ≤ 25 + γ. Then

    f ≤ D_F + (25 + γ + κ − S)/2 + 32e.

For example κ = 150η suffices if actual and ideal reported pairs differ with probability at most η under uniform inputs on the same trials. An average conditional pair total variation bound η also suffices. This allowance does not repair dependent setting choices.

If only a classifier of T = 1[K=5] is available, let α = P(F=1,T=0), β = P(F=0,T=1). True positives obey the zero-error bound by existence of the list. False positives have S ≤ 55. Thus replace 64e by 32α above and obtain

    P(T=1) ≤ D_F + (25 + γ + κ − S)/2 + 15α + β.

Here K refers to the stipulated conditional information. Preserve that definition when calibrating a classifier. Neither α nor β is generally observable from finite hits. For a perfect flag and implementation at the exact target with γ=0, D_F ≤ D = 3/11 recovers the claim. Small unrecorded independent Alice noise can erase all exact certainties. No finite run of successes establishes them or the exact quantum three-implies-five rule.

## Matched interventions and statistics

Randomize after preparation among bypass, a sham matching loading and timing, genuine read with private logging, and genuine read with common flag delivery. In the latter compare disabled and enabled reporting switches, delivering identical flag information. Use matched delays and dummy traffic in controls. Commit the forecast before the choices. Log received bits and raw local signs upstream of isolated reporting switches. Generate both settings afresh after the flag deadline, keep all five options physically available on both sides and execute even on flagged trials. Record the actual reports independently. Offline replacement checks the arithmetic. A physically deployed switch tests usability. Neither warrants a ceiling on new operations without an independent argument.

Define trials by an external clock or an upstream herald unaffected by the arm. Keep every trial. Use predeclared local fallback signs for no-click, double-click and timeout, and a default forecast and no flag for a missed read. Count late or asymmetric delivery against implementation fidelity. Retain failure categories and commanded versus realized settings. The binary test then concerns these assigned outputs under commanded choices. A lost setting log or compromised randomness can invalidate the test. Never rescue it by coincidence filtering.

Compare the **raw**, unsorted joint laws in all 25 cells, including marginals, failure patterns and setting execution. Predeclare equivalence tolerances, require simultaneous intervals inside them and report inconclusive comparisons. Test reference correlations and independently randomized preparation and device checks on matched calibration runs. Where justified, trusted complete state and instrument probes strengthen the comparison. Even exact table agreement allows a reader to replace a source by another with the same law. It cannot certify persistence of hidden states, all operator products, untested choices or future sequences. Changed raw statistics restrict inference to the read arm. Deliberate report replacement has its own measured effect.

Use these single-trial scores in the enabled arm, with raw a,b and reported a',b'.

    Z = 25 W_xy ab + 10 F 1[x=y, a≠b] − 64 F 1[a≠g_x]
    Y = 25 W_xy a'b'

The diagonal term estimates 2(f − D_F). The bridge predicts E[Z−Y] ≤ κ. The ceiling predicts E[Y] ≤ 25 + γ. Test them separately as well as the combined E[Z] ≤ 25 + γ + κ. Z lies in [−139,85] and Y in [−75,75]. Independently, with guesses on every trial, 25 L_xy ab + 160 1[a=g_x] has mean at most 220 and range [−200,360] under conditional no-signalling alone.

For randomized arms multiply each score by the indicator of its arm divided by its known positive assignment probability given the past. This estimates the corresponding arm mean at that history. For cell probabilities also multiply the joint event indicator by 25. Bound ranges after weighting using a prespecified probability floor. With range width B and fixed N, the one-sided margin B sqrt(log(1/δ)/(2N)) covers the difference between sample mean and average history-conditional mean except with probability δ, by the bounded martingale inequality. Allocate error across tails, contrasts and planned looks. Memory and drift are allowed under the conditional premises. These contrasts average over encountered histories. They do not identify long-run effects of always reading if interventions change later preparations.

## A classical positive control

Program separated classical responders before the choices. With probability 2/7 load the same constant + list on both sides. Otherwise load a uniform Alice list of sum one and its negative on Bob. Multiply both lists by one fair orientation sign. Diagonal products average −3/7 and distinct products average 2/7 + (5/7)(1/5) = 3/7. Both marginals are fair.

Give the observer the unsigned template and an independent gate bit F of mean w. Open the orientation channel when flagged and send an independent decoy sign otherwise, matching timing. Keep the true orientation isolated from the observer on closed trials. The same responders now give K=5 on open trials and K=0 on closed trials. The raw score stays 165/7, D_F = 2w/7 and ideal replacement raises the score by 10w/7, saturating the bridge. Injecting an unannounced orientation error of probability ε between zero and one half gives e=wε and destroys open-trial certainty while leaving the score gain intact. As a disturbance control, deliberately redraw the orientation during readout and export the new sign. The raw table still passes. A protected upstream orientation reference on calibration runs detects the redraw.

Thus one unchanged response mechanism can exhibit deterministic and probabilistic conditional predictions. This establishes an access effect in a local control, without explaining the five-setting nonlocal endpoint or establishing fundamental randomness. No microscopic evolution law, finite total state, reversibility or linearity is inferred. Any OI application still owes independent grounds for the usable record, preserved operations, conditional constraints and any ceiling under control. Assuming quantum conditioning supplies a benchmark and leaves quantum selection unexplained.
