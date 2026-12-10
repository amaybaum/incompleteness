# Readiness and retention at both donor contacts on one ring

**Goal under #914 and #1059.** Test whether independently arranged holder stock can prepare two capture slots, acquire and retain both calibration residues, and leave the original target records intact on one additive two-slice ring. The delayed-spare result supplies the stock and retention comparison. The Born result supplies the joint quantity the contacts must acquire on a common preparation. Keep physical arm selection and actual joint reading explicit in the sourcing assessment. Scientific execution requires a separate owner decision. [Shared-interface scope](COMMON-F3-INTERFACE-NEXT-SCOPE.md) · [Delayed-spare result](PHYSICAL-MEASUREMENT-NEXT-RESULT.md) · [Donor-calibration result](BORN-SELECTION-NEXT-RESULT.md)

## Fixed carrier and prepared support

Use only the coefficient-one update $M(p,c)=(c,Ac-p)$ on the 32-site ring over $\mathbb F_3$, with $(Ac)_j=c_{j-1}+c_{j+1}$. The holder pair $P_j$ gives the previous and current slots at site $j$. Retain the eight original binary donor coordinates at $J=\{-8,-6,-4,-2,2,4,6,8\}$, with target seed and shell increment $b=\delta=0$. Write $s_-$ and $s_+$ for the sums of the four negative-site and four positive-site loads, respectively, and $s=s_-+s_+$ in $\mathbb F_3$. The original target pairs at site 0 are $(0,s)$ at cuts 8 and 10. [Pinned donor response and geometry](BORN-SELECTION-NEXT-RESULT.md#one-ideal-joint-calibration)

Install one stock pattern $w_-$ at contact $j=-5$ and one $w_+$ at contact $j=5$. For each contact $j$, allow both slots at $j-2,j,j+2$ and fix every other stock coefficient to zero. These six coordinates avoid the reserved donor sites. Use one pattern of each kind across the full support

$$
X(d,k_-,k_+)=(0,\textstyle\sum_{i\in J}d_i e_i)+k_-w_-+k_+w_+,\qquad
d\in\{0,1\}^8,\quad k_-,k_+\in\mathbb F_3.
$$

The two stock coordinates and donor loads vary over this Cartesian support. This is arranged preparation. A physical mechanism to prepare it and a law over it are open. The installed stock is the same in both labelled arms. The accepted donor calibration compares separate matched attempts. Simultaneous raw fields on a paper trajectory supply a test of coexistence for those arms. [Preparation and matching requirements](BORN-SELECTION-NEXT-RESULT.md#physical-scope-and-stop)

## One hand calculation with two specified readiness criteria

1. **Whole-pair comparison.** Test $P_jM^2X=(0,0)$ for both contacts on the full support, using the delayed-spare fixture's ready-pair criterion. Test the fixed donor columns first. Report the first incompatible row if the pair criterion fails. This comparison has its own verdict.
2. **Current-slot candidate.** Require $w_-^c(-5)\ne0$ and $w_+^c(5)\ne0$, so each recording slot can start nonblank from its independent stock. Require the current slot of each contact to be zero at cut 2 for every $d,k_-,k_+$. Keep the previous slot in the declared record and account for its role in the native update. The two-slice rule can propagate a new current field from a pair with a nonblank previous slot. The candidate tests readiness of that current slot as part of the recorded trajectory.
3. **Acquisition, retention and target control.** For each contact require $(0,s_\pm)$ at cut 3 and $(s_\pm,0)$ at cut 4. Use the same decoder $D(p,c)=p+c$ at both cuts. Check both ordered pairs and require the two target pairs at site 0 at cuts 8 and 10 to stay $(0,s)$ with both holders installed. Use the original unstocked trajectories, blank donor loading, and a single loaded donor on each side as controls. The zero-stock control also tests the required initial nonblank capacity of the current slot. Include the cross-contact contributions and retain every failed row in the comparison. [Retention and stock method](PHYSICAL-MEASUREMENT-NEXT-RESULT.md#stock-constraint-and-witness)

Reuse the pinned finite-cone formula to test the fixed donor columns and assemble the stock constraints at the listed cuts. Stop a criterion at its first incompatible fixed row. For the surviving current-slot candidate, use the row-span test on the two prescribed six-coordinate stocks and give one witness or an obstruction to the required nonzero initial slots. Both readiness verdicts refer to this one layout. A successful current-slot calculation would establish ready, acquire and retain identities for declared raw fields while preserving the target snapshots.

## First physical source and limits

Check whether the pinned evidence supplies one native loader for the same joint donor law across physically independent calibration and target choices, conditional on the declared prior record and readiness. If that source is available, check whether the contacts have a physical reader that makes both retained residues available together while carrying unreadiness, missed reads, delivery failures and any accessible side fields in the complete record. Stop at the first unsupported physical link and keep the raw verdict at its own evidence level. The selection of a physical probability law requires evidence beyond calibration. R-SEL remains conditional on D1. [Integrated observer criterion](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7463632907) · [Born source stop](BORN-SELECTION-NEXT-RESULT.md#physical-scope-and-stop)

Use the common interface as the candidate for later measurement incompatibility only after physically selectable settings and complete calibrated records are sourced. The later comparison requires matched classical disturbance and allowed communication on the full physically available measurement menu. **Physical measurement sourcing remains NOT PASSED.** No new physical premise is adopted.

**Bound.** One fixed layout, the six cuts $0,2,3,4,8,10$, two stock patterns with at most twelve coefficients altogether, and at most 60 minutes of paper work. Use the stated controls and one hand calculation. No numerical experiments, Lean runs, additional layouts, read times or decoder variants. Obtain one independent plan review before separate execution approval and one independent result review if executed.
