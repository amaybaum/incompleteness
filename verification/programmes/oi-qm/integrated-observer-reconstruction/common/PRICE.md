# One extra reading tests three different hypotheses

[The first polarity test](BRIDGE.md) used only valid digits 3 and 4. A complementary control found by C is stronger if **the event of digit 4 on all launches** can be scored. It ties a resource cost, a dimension obstruction and a separated-history test to one change of command.

## Change one contact

On the same cylinder, begin with the ordinary first request. At (−1,1,2) change the addition from −1 to +1. The ordinary request has not changed at any of the other fifteen contacts. Alternatively set all four stripe amplitudes to −1, a different intervention. The raw answers in order 00,01,10,11 are now **5,4,4,3**. So the event of level 4 tests disagreement of the two bits. Digit 5 misses under the original binary code. No trials are discarded. In particular this control does not contradict the failure to obtain literal 4,3,3,4 in the restricted search. The original two binary commands already classify level 4. Treating every other level as a recorded negative requires a reliable trial denominator and reporting of absence.

See [RegimeGeometry](../C/depth/RegimeGeometry.lean) for the raw control and [Shift](Shift.lean) for its use in the two-station bound. [price.py](price.py) replays 128 two-use launch/setting combinations with the prior sign travelling outwards at the first station and the remote output at 128. A final destructive calibration can suffice. Do not assume later cycles still work.

## 1. What joint preparation cost is detectable?

At one common cut write X,Y for the fresh targets, U,V for the two potential reply bits. These are fixed by the same latent launch, even if the apparatus can eventually answer only one request. Define errors e=X XOR U and f=Y XOR V. Calibrate the two error probabilities p,q and the probability d that the extra disagreement reading differs from X XOR Y. Each uses a separate command on the same preparation distribution. Then

    P(e=f=1) = (p+q−d)/2,
    P(1,0)=p−P(1,1),    P(0,1)=q−P(1,1),
    P(0,0)=1−p−q+P(1,1).

This reconstruction does not assume independent errors. It does require the actual response identity on the supported launches. Observing a numerical fit at each setting alone cannot supply that identity. In the benchmark, invalid ordinary results would require an explicit completion checked against the enlarged command. The calibrated launches used here have no invalid ordinary results.

For each ordinary trial before the terminal diagnostic, the pre-request cut M determines the two guesses. Thus H(X,Y|M)=H(e,f|M)≤H(e,f). Applying the [open-system balance](../B/depth/REPORT.md) gives

    Σᵢ [2−H(eᵢ,fᵢ)] ≤ Pₙ.

For the closed independent case Pₙ=D₀. The gain beyond the two separate, above-chance costs is exactly the error mutual information I(e;f) per trial. A correlated additive error tape with independent pairs across time, one pair per observation, attains the bound by in-place XOR and a known controlled swap. This is sharp in that abstract permutation class. It need not be the least organization needed to build the rounded apparatus. Calibration at trial i may require a separate batch through the same random prefix followed by stopping. It cannot alter the prefix law, including the preparation by survival. This is the price on the **ordinary** sequence, with the additional laboratory costs of estimating it separate.

For the noisy launch in BRIDGE, p=q=0.15. The same accuracy corresponds to very different requirements.

| Error mechanism | Joint double error | Parity error | Required bits per ordinary pair |
|---|---:|---:|---:|
| Mutually exclusive flips | 0 | 0.30 | 0.818709 |
| Independent flips | 0.0225 | 0.255 | 0.780319 |
| Common flip | 0.15 | 0 | 1.390160 |

The bits are base-two finite entropy values rounded to six decimals, for a stock receiving **the original fresh pair**. If a loader supplies the already corrupted U,V to the cylinder, charge the loader to use this input-to-observer statement. On the bare lattice the uncorrupted target is U,V. Reading either perfectly on request then costs at least two bits per pair in the closed model. The large quiet stock and prepared drives of A are additional physical requirements.

[JointPrice.lean](../B/depth/JointPrice.lean) proves the multiplicative form on the typed sequence from B. For N total row weight, n pairs and counts nᵢₑf, replace the ticket product in the code proof by ∏ᵢₑf nᵢₑf^nᵢₑf and bound the summed ticket mass by Nⁿ times the final label count. Theorem repeated_joint proves that bound including the launch concentration. Theorem identify proves uniqueness of four-bin counts from the stated marginals and parity count. The real entropy conversion and causal calibration rule remain analytical. The finite control checks all 20,474 ordered four-bin histograms of positive total weight through 24. No observations from different experimental populations can simply be pasted together.

## 2. Can one qubit account for the extended calibration?

Even with the original command that keeps the old 3/4 code, [Unified.lean](Unified.lean) composes the kernel calculation of that port directly with C's arbitrary positive two-by-two trace model. Theorem no_common_qubit rejects a common unassisted representation of the three scores even allowing each to drop by 1/320. This holds for the whole error family b in [0,3/20], using the weights (14+w,3−w,3−w,w)/20 with w=20b. The third success target there is equality, and its success effect on equal labels is for digit 3.

With the **new** disagreement event, the third score instead ranges from 0.70 to 1. The smallest squared-bias sum is 57/50. If all three digits are separately recorded, distinguish the labels 00,01,11 by digits 5,4,3. Their correct probabilities sum to 2.1 at b=0 and 2.7 for common flips. A three-outcome measurement on one unassisted qubit has sum at most two since each density is bounded by the identity and the effects sum to the identity. These are lower bounds on what an enlarged detector can reveal. They rule out a particular identification of this station with a qubit. Neither an impossibility of a different sector nor a reason to forbid the control follows.

## 3. Is the separated fit stable under the same calibration?

Use the same latent scripts, contexts and g=4/25 excess as in BRIDGE. In particular, each y has one joint law on (r,U,V,W), **including the remote term W**, across all three commands. Merely fixing the marginal on local registers fails as shown by [opposition D](../review/D/REVIEW.md). Replace the off-diagonal flag with digit 4 of this command. Write δ for an **upper allowance** on the absolute change in its probability across remote settings. **No assumption of invariant ordinary local marginals is now needed.** The flag measures 1−Rᵧ itself. The exact minimum worst-context triple error is

    εmin(δ) = max(0, (4/25−δ)/4).

Indeed the replacement win sum is bounded by 3+δ and the target costs 79/25. The first coupling of BRIDGE attains this bound with t=min(1,δ/(4/25)). It even has that same TV on the full extra digit distribution and on the whole script. The Lean theorem serial_trit establishes the count implication for L=4 or L=12 and either specified command. The application to real distributions, attainment and physical timing are separate checks.

If each ordinary script law is within TV u of the common law at its y and each extra script law within v, use 4ε+δ+4u+2v≥4/25 for a necessary test. Four win events cost at most u each and two flag events at most v each. This is a one-sided allowance without an optimality claim. It cannot be calibrated from single-station frequencies alone. See [combined review](../review/S/REVIEW.md) for a joint-law counterexample with both station marginals fixed.

At one end independent settings give the best possible 4% worst-context error. At the other, exact matching of all four ordinary laws forces at least 16 percentage points change on the extra digit. In the attaining scripts the flag rate changes from 20% to 36%. This can indicate a dependence in preparation. A correlation is not on its own a controllable signal. In the legitimate narrower menu the extra command might not exist.

**When the change is measured exactly.** The preceding minimum under a cap cannot be used as an equality for an observed shift s=|R_Z−R_X|. For a prescribed value 0≤s≤1 the exact minimum in this same script class is

    max(0, (4/25−s)/4, (s−9/25)/2).

The distinction and the final branch were supplied by [opposition B](../review/B/REVIEW.md). Each ordinary answer has target probability 41/50 of being positive, so the common-within-setting pair has agreement at least 16/25−2ε at each setting. It cannot have agreement greater than one. This proves the extra lower bound. Below 4/25 take the original construction. Above it, hold the Z law fixed and slide the Z coupling from minimum agreement 4/5 to identical answers. The exact X law permits agreement 16/25, so this realizes all shifts up to 9/25 with zero error. Beyond 9/25 keep Z identical. In X the two transformed remote halves have mass 1/2 each. One local sign is always positive in each half. In the half where it is the other sign, lower its positive submass from 8/25 to (1−s)/2. Each local question changes in one half only. This realizes agreement 1−s with raw TV (s−9/25)/2. Restore the fair earlier sign and undo the transformation on the remote answer. The new [raw-law check](shift_check.py) constructs the full scripts, as distinct from B's check on transformed pair laws. The real-valued characterization is analytical. The Lean lower bound on the win sum was unchanged. [Measured.lean](Measured.lean) adds the upper bound for an actual measured shift, in counts, from the two ordinary marginal constraints at each setting.

**Direct decision rule.** Randomize equally over the four ordinary and two extra contexts. Score the ordinary CHSH win specified in BRIDGE, a positive flag at Z and a negative flag at X. All invalid or missing outcomes score zero, even for a negative flag. The conditional expected success is at most 4/6 for the installed class. The target together with equal flag rates gives 4.16/6. For a one-sided threshold at the midpoint 0.68, 12,953 blocks suffice for each Hoeffding error bound to be below 1% if the respective conditional mean inequalities hold every round. This calculation uses a gap of 1/75 from each mean to threshold. It requires fresh or restored stock, trusted context allocation with a stable conditional launch law, time-labelled outcomes, and accounting for missed detections, extra command faults and leakage. Choosing the test after seeing data would require new validation. No optical apparatus realizing this extra command has been derived.
