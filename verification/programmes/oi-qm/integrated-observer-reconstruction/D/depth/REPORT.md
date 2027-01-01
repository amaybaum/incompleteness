# D · Which old record counts in a two-photon test?

**A physically surviving record needs a fixed identity.** In the driven rounded cylinder, the same physical port gives a first sign at tick 4 and a second at tick 52. A distant port answers at 57, even if its question is supplied at 53. The first sign and a different, equally old bit both survive in outgoing packets. Using the designated address bounds the expected win rate at **75%** when the four settings are equiprobable and independent of the prepared response history. Substituting the other address on one later setting reproduces **all 32 probabilities**, including **79%** wins, of a partially marked interferometer comparison. The genuine early indication, both saved digits and the entire field remain intact. The substitution can be made during later analysis. No physical rewriting or retrocausality is needed.

The quantitative result below gives the exact worst-setting error when launch laws can change and the earlier response is only partly protected. The lower bound applies to local field dynamics and includes failures and memory. The native control implements selected event tables. It has no photon mode, optical splitter or physical gate between a photon and a marker. The matching construction uses externally prepared response tables and all the indicated supplies. It demonstrates a hazard in identifying histories. It leaves open how inhabitants could build and certify the controls, how photon contact and readout might arise, and why a world would obey the comparison law. No measured data are reported.

## 1. Observable and score

Use the first D account's comparison. In each block, two successive balanced single photons contact the same unread marker. Its real initial amplitudes are u,v with \(u\ge v\ge0,\ u^2+v^2=1\). The contact negates the component with both digits 1. Write \(V=u^2-v^2\) and \(D=2uv\), the unconditioned fringe coefficient and calibrated path-tag correlation. The first signal read is Y, yielding r. The second is \(cX+xsY\), yielding a, with \(x=\pm1,\ c,s\ge0,\ c^2+s^2=1\). The marker question y is Z or X, yielding b. All three signs and failure flags are kept with the trial identity. Fix the first sign before the two settings can affect it. Permit arbitrary local detector memory. A second detector body is unnecessary.

For completeness, the joint comparison vector with both contacts and deferred local projections is \(u|++\rangle|0\rangle+v|--\rangle|1\rangle\), where ± are X eigenstates. For Z on the marker the two signals are in the same X eigenstate conditional on b. For X the off-diagonal term acquires two factors of i from \(\langle+|Y|-\rangle\). Using the quantum readout rule gives

\[
 P_{xZ}(r,a,b)=(1+bV+aA+ab c)/8,\qquad
 P_{xX}(r,a,b)=(1+aA-xrab\,\beta)/8,\qquad
 A=Vc,\quad \beta=Ds .
\]

Earlier projection commutes with the later contact on other factors in this comparison. A readout followed by arbitrary feedback is a different protocol. The formulas are target specifications, with the probability rule imported. The one-use arm, eraser, timing and inverse tests in D's first account are needed to interpret the coefficients. The same first-contact vector can come from two different reversible gates with distinct results at the second contact.

Win on Z if \(ab=1\), on X if \(-xrab=1\). A missing, invalid, rejected or mistimed trial scores zero. Complete absent local signs arbitrarily at the proper deadline before applying the validity flag. Under the ideal law the two Z win rates are \((1+c)/2\), and the two X rates are \((1+\beta)/2\). Their sum is \(2+c+\beta\). At \(V=c=4/5,\ D=s=3/5\) these are 9/10 and 17/25. Their mean is 79/100. In particular the pair \(a,b\) alone has zero cross moment in X. The informative quantity there is the triple. Later sorting cannot change an already sealed event.

## 2. Sharp error with a partly trusted latch

A deterministic background λ includes all relevant material, installed programs, clock and reference phases, seeds, earlier records, cooperation, waste, timing and preallocated future apparatus. It defines four possible scripts. The ordinary final signs have the forms \(a_x(\lambda), b_y(\lambda)\) when the remote setting cannot reach each local read. The reported earlier sign in the two X contexts may be \(r_+(\lambda),r_-(\lambda)\). These can be different. The validity flag may depend jointly on the script. Let \(p_{xy}(\lambda)\) be the conditional background laws on the same set of response histories. The two settings themselves are the specified interventions, excluded from the background. The particular decomposition matters. Merely conditioning on an endogenous setting label cannot establish an independent intervention.

Take finite backgrounds, or aggregate by complete response table for the finite test, retaining any extra status distinctions needed. Define
\[
 m_\lambda=\min_{x,y}p_{xy}(\lambda),\qquad
 \rho=1-\sum_\lambda m_\lambda,\qquad
 f=\sum_{\lambda:r_+\ne r_-}m_\lambda.
\]
Thus ρ is missing four-way overlap. The marginal setting frequencies alone cannot determine it. The common mass with different reported tags is f. It is an absolute mass, measured before dividing by \(1-\rho\). If cross-signals are possible, include among the faults every background where either final answer changes under the opposite input, taking the union. These quantities are model conditions. Usually one cannot directly see a counterfactual record. In the constructed installation below the two potential records coexist.

**Lower bound.** For a common, fault-free row the signed sum is
\((a_++a_-)b_Z-r(a_+-a_-)b_X\), at most 2. Equivalently at least one of the four settings loses. Invalidating trials cannot increase all-attempt wins. Every such background therefore costs at least \(m_\lambda\) summed loss. If \(W_{xy}\) are actual win probabilities,
\[
 \sum W_{xy}\le 3+\rho+f .
\]
This is still true when the two local readings in the same laboratory depend on each other as strongly as causality allows. The argument has no quantum premise. If the TV of each raw observed law from its ideal is \(\epsilon_{xy}\), a win event changes by at most that amount. Therefore
\[
 c+\beta-1\le \rho+f+\sum_{x,y}\epsilon_{xy}.
\]
TV here is the supremum over events, or half the absolute probability difference sum, on the tested signs with a failure symbol. Enlarging the alphabet cannot decrease the discrepancy. A sharper term in each context is its positive win-probability shortfall. If the two Z win probabilities already agree, only the two X errors can contribute.

**Exact value.** With upper budgets \(\bar\rho,\bar f\), define \(\delta=(c+\beta-1-\bar\rho-\bar f)_+\). For this four-context sign menu the smallest possible maximum TV is **δ/4**. It is **δ/2** if all pairs agree on the ideal no-failure alphabet. This second lower bound needs just the Z win rates fixed. The equalities refer to arbitrary deterministic response backgrounds with the specified freedoms. They also hold at the ordinary reported ports of the supplied rounded realization below. They need not hold for its richer readout including both archive labels and all controllers. Under strict common launches and fixed addresses the values are 1/25 and 2/25 in the example.

**Construction.** Put \(g=(c+\beta-1)_+\), \(z=\min(g,\bar\rho+\bar f)\). Choose \(f=\min(z,\bar f)\) and \(\rho=z-f\). Use the same two displayed laws as in §1 with the coefficient of ab changed to C and the magnitude of the X triple changed to B, keeping V,A fixed. For equal errors choose
\[
 C=c-\delta/2,\qquad B=\beta-\delta/2.
\]
For exact pairs choose \(C=c,\ B=\beta-\delta\). Each TV equals half the corresponding coefficient change. No other term moves.

The following branches explicitly generate these modified laws. Store signs \(K,J\) for marker questions Z,X. Within each branch take every fair sign and every additional indicated draw independent unless a formula connects them. Bits can be deterministic functions of initial uniform integer seeds on a finite rational menu.

| Branch | Mass | Stored signs and response |
|---|---:|---|
| Opposite second answers | \(w=1-C\) | K has mean \((V-A)/w\). Draw fair T,J. Return \(a_x=xT\). Set both old signs to \(-TJ\) times a sign of mean \((B-z)/w\). |
| Equal second answers, one old sign | \(n=C-z\) | K has mean \(A/n\). Draw fair J and one fair old sign. Return \(a_x=K\). |
| Two old signs | f | K,J fair. Return \(a_x=K\) and store \(r_+=-KJ,\ r_-=KJ\). Select the indicated archive address. |
| Setting-dependent preparation | ρ | K,J fair. Return \(a_x=K\). In the joint launch law put the same sign \(-xKJ\) in both old slots. This is a different conditional preparation for each x. |

Skip zero-mass branches. On the violating side \(C+B=1+z\) so \(n=1-B\) and \(B-z=w\). The inequalities \(A+\beta\le1,\ V-A=V(1-c)\le1-C\) ensure valid weights. If \(c+\beta<1\), take \(z=0,C=c,B=\beta\). Then \(0\le B\le w\) and the extra sign in the first branch tunes the smaller triple.

The two common branches give marker mean \(V-A+A=V\), signal mean A and zero old-sign bias. The equal-answer branches give the entire correlation C with K. In the X column, the opposite answers give \(B-z\) of the desired signed triple, the last two branches give z, and the remaining branch gives zero. Every other X pair or cross term vanishes by the independent fair signs. The setting-dependent rows have disjoint supports across the two x values when K and J are retained. The other rows are common. This proves sharpness. In particular an audit that compares addresses cannot certify independence of the launches.

| Maximum common tag fault | Maximum missing overlap | Optimal TV | With exact pairs | Fixed / late-address / audited mean wins for the TV optimizer |
|---:|---:|---:|---:|---:|
| 0 | 0 | 1/25 | 2/25 | .75 / .75 / .75 |
| 2/25 | 0 | 1/50 | 1/25 | .75 / .77 / .75 |
| 0 | 2/25 | 1/50 | 1/25 | .77 / .77 / .77 |
| 2/25 | 2/25 | 0 | 0 | .77 / .79 / .77 |
| 4/25 | 0 | 0 | 0 | .75 / .79 / .75 |
| 0 | 4/25 | 0 | 0 | .79 / .79 / .79 |

Audited means count an X-column discrepancy between the reported sign and the designated first sign as a loss. Keep both in the raw log. This audit never raises the score above using the designated sign. At \(f=4/25,\rho=0\) the discrepant X cases comprise 1/25 of all launches, exactly the excess wins. Holding a protected early reference and swapping addresses at analysis time are physically distinguishable.

## 3. A single prepared field with two addresses

**Geometry and resources.** This combines A's short selector and archive with D's timed test. In the comparison with B, the entire outward train is part of the final stock. In the comparison with C, the accessible response tables are material records whose settings and timing require separate control. All sites have six nearest neighbours. The update takes the rounded neighbour sum \(\lfloor(S+1)/3\rfloor\), subtracts the previous digit and adds that tick's supplied drive modulo 8. Use background 3 on both slices at −6 and −5. The binary control uses S itself, modulo 2, with the entire preparation and drives reduced modulo 2. The cylinder has transverse periods 4,4 and integer axial coordinate w. The one-block finite check uses axial period 320, safely beyond the finite read cones. All prescribed drives and departures from background occur in one parity sector \(i+j+w+t\) even.

A stripe of signed amplitude d at w adds \((-1)^j d\) to the current digit at \((-j,j,w)\) for each j modulo 4. Apply it before that tick is scored or used in later updates. For a selector centered at L, choice time T, two incoming bits \(d_0,d_1\), and request bit q, let \(s_q=1-2q\) and \(a_i=L+3(2i-1)\). The whole drive list for this selector is

| Tick | Stripes, for each i |
|---|---|
| T−4 | +1 at each \(a_i\pm1\) |
| T−3 | \(1-d_i\) at \(a_i\) |
| T | +1 at \(a_i-s_q\), −1 at \(a_i+s_q\) |

Physical signs +1 and −1 correspond to bits 0 and 1. In the rounded check a direct output level is 4 minus the bit at \((0,0,w)\). Other levels at a declared read fail. Supply a word of six bits for \(r_+,r_-,a_+,a_-,K,J\). The complete schedule is

| L | T | Input bits | Requested bit | Ordinary read |
|---:|---:|---|---|---|
| 0 | 0 | first two | always 0 | r at 4 |
| 0 | 48 | next two | 0 for positive phase, 1 for negative | a at 52 |
| 73 | 49 or 53 | K,J bits | 0 for Z, 1 for X | b at 53 or 57 |

The later variant places the remote request after the second local click. Each selector needs ten stripe slots including zero amplitudes, or 120 physical site slots for three selectors. The initial quiet ring uses 5,120 sites times two slices. Fixing all these raw digits instead of drawing uniformly costs 30,720 bits of initial departure at q=8 and 10,240 bits at q=2. This is a sufficient preparation, with no optimality claim. Add the word source, distributed controller, question generators, clocks, references, trial identifiers, output records and old inputs. The data and switch commands are supplied externally. Recording the digits during the check is a mathematical read. No internal apparatus for making these simultaneous additions or collecting all the readings has been proved.

**What persists.** Both slices in the first installation's \(|w|\le7\) are flat at times 42,43 in the rounded test. At 52, w=0 carries the new answer. At the very same tick, w=16 carries the original r and w=22 carries its old alternative. This follows from A's co-directed pulse formula by advancing 48 ticks and 16 axial sites. At each later selector's deadline the unrequested answer is at the center plus \(6s_q\). The two requested and unrequested values therefore determine all six word bits given the controls. The final cut at 53 contains the earlier 52 slice. In the delayed case the final pair 56,57 determines 52,53 by four inverse steps without any drive. Those steps use drives 57 down to 54, leaving the choice at 53 intact. Every recovered digit equals its saved value. The check compares both complete slices, beyond the scored signs.

**Timing and locality.** X changes only four stripes within distance four of the origin at 48. The remote command changes only stripes within four of 73 at 49 or 53. Neither reaches the opposite output in time. Even the full pair at the archive site 16 at 53 is outside both commands' cones. Thus the causal guarantee covers a fixed read there. Choosing between two stored addresses after seeing x is a different experiment. In fact no signal from the ordinary phase slot can reach w=16 by 52. The apparent-law construction assumes the records travel to a later collector, where a conditional address is selected. It cannot claim that the substituted digit occurred at the earlier fixed port.

**Controls.** The sparse simulation updates every potentially non-background site of the cubic array, with no reduction to an axial equation. It checks the supports, requested levels, replay, unused digits and reversal. For each timing it covers all 64 words at all four settings. At q=8 all 256 launches pass early indication, clearance, exact replay and recovery of all six labels. Four words win all four settings if one can substitute the old address. No word does so at the fixed address. Setting the four special words to eight copies each, plus the common weights given by the construction, yields the 200-atom example checked in Lean. The fixed read scores 600 of 800, the alternate read 632 of 800. Each setting has 200 atoms. These counts come from exact enumeration.

At q=2 the two signs of the directional drive coincide. Write the requested physical levels as bits and the supplied word as \(p,m,u,v,k,j\). For all tested launches the two old sites both give \(1\oplus p\oplus m\), A's new requested answer is \(1\oplus p\oplus m\oplus u\oplus v\), and B gives \(1\oplus k\oplus j\). Thus the old digit replays even when it was the wrong one. Half the launches show the intended first indication, half pass the clearance test, none recovers the six supplied labels in the declared order, and no late-address selection wins all four. This excludes the matched wiring for the task. It gives no universal binary resource limit.

Both rules return exactly to the two initial slices when the field is inverted with the actual drives. Omitting just the tick-48 command from the inverse leaves a residual in every one-block check. A local idle display does not restore all the input material. Even a successful mathematical inverse presupposes access to the control history and all the required outgoing field. Reversing the dynamics while exporting copies differs from restoring the entire prior world, which would also remove those copies.

A further 64 two-block rounded checks repeat the first station with blocks 96 ticks apart. B is at 257, the axial period is 1,024, and the post-click request is used. These checks pair each word with its complement, cycle the four choices per block, verify both blocks' earlier labels on the final pair using the known directions, then invert the entire history. They do not exhaust all two-block words. A's separated outgoing trains suggest longer supplied sequences with growing quiet stock and station separation. No repeated independent launch generator, recycling of spent material or isolated perpetual operation has been established.

**Direction change.** The first combined timing check used B at 64, or 256 for two blocks. It produced the same reported scores, but that even center with an odd command tick used the other parity sector. I changed both centers to odd values, enlarged the one-block ring, and added assertions on every driven and non-background site. This removes reliance on a spare sector. The final positions also leave room for the fastest binary disturbances and the off-center read sites. The initial address substitution idea required changing a register late. The two accessible old digits made a stronger test possible without changing either one.

## 4. A proposed decision experiment

1. **Calibrate and freeze the protocol.** Independently verify both single-arm preparations, both ports, reference phase, partial marking, the marker X path read and Z eraser, and the interferometer phase pair. For the arithmetic example the two phase settings on the signal correspond to \(\cos θ=4/5,\ \sin θ=\pm3/5\). The marker amplitudes have ratio 1/3. Use a source clock and herald before the late choices. Predetermine the scheduled launches and time windows. Record failed preparation, absent herald, loss, multi-click, stale data and wrong-bin reports. Assign both choices on the declared launch sample, even for counted failures. A stopping rule that retries only successful launches changes the experiment.
2. **Check memory and the first record.** Have an independent timed copy of the first signal event, with fixed address, bit convention and trial index. Verify the designated record before the final settings can reach it. Include the address selection, clock and witness station in the cones. Keep the ordinary late report too. In the X column a missing or conflicting reference is a loss. In the Z column the sign r does not enter the win predicate. One can conservatively reject conflicts there too. Compare the fixed and late-address scores on the same records. Changes in a pointer, clock offset or array address can break continuity even when no memory cell is overwritten.
3. **Separate and vary.** Choose x and y independently and uniformly after the first event. If y follows the second click, its reader must still be outside any influence from x. Also exclude influence of y on a. This requires a justified propagation limit, timing slack, independent local controls and the absence of setting-dependent resets or shared after-the-fact filters. Save the pre-comparison signs, settings and failure flags at local deadlines, then compare later. In a microscopic model, separation must hold for every usable material and controller path. Apparent separation to users of a slower effective signal is insufficient.
4. **Run checks that can disagree.** Use one common unread marker for both contacts. Also use separate fresh markers, invert the true marking operation before recombination, and transfer a marker to a spare while retaining the old one. Include a timing flag that survives an attempted inverse. A shared phase kick alone predicts the single-use and conditional eraser counts yet can miss the triple moment. The alternative reflection gate from the first account matches all initial-contact amplitudes and changes the two-click XX and YY moments from \((1,0)\) to \((V^2,D^2)\). Fresh independent markers predict \((V^2,0)\). Check these moments alongside the full raw sign laws and reference agreement. Include each outcome of the controls. Never pool a reversal run with the ordinary run.
5. **Use a predeclared all-attempt statistic.** For example choose exactly **8,192** scheduled two-photon test blocks. Suppose the conditional settings at each block are uniform given previous records and that the declared null bounds \(\rho+f\le1/25\) at every such history, including the union of other causal faults. Then the conditional win chance is at most 19/25. Reject this null at **6,346 or more wins**. The exact integer upper tail is at most 0.000925. For fresh independent target blocks with win chance .79 the power is at least .999657. At .78 it drops to at least .880904. These are design calculations. An error budget on hidden launch laws needs an independent physical argument. This number was chosen for illustration. Under strict conditional independence and a protected latch the null is 3/4 and the alternative threshold for the same number of blocks is 6,265 wins, upper tail at most .000991. Use only the threshold selected before the run. Other tested claims or optional stopping need their own error accounting.

For the statistical bound, couple each conditional win to a fresh uniform draw on [0,1] with its own conditional threshold. Raising every threshold to the common null maximum dominates the count by a binomial. This proves validity with arbitrary detector memory and adaptive reuse under the stated *conditional* hypotheses. A one-time average bound on hidden dependence does not imply this tail guarantee. A larger verified error or failure rate can erase the predicted separation. Nor does a high score certify the full conditional laws. Compare those separately. This is a single preplanned statistic, with no evidence here that present equipment achieves its required all-attempt rate.

**Interpretation.** A violation rules out the declared deterministic response family jointly with its cone, assignment, integrity, selection and hidden-overlap bounds. It cannot by itself locate the failed premise. In a time ordering with enough communication the first D account's explicit conditional sampler is a counterexample to extending the exclusion. Even with the correct clocks, a background correlated with the setting script reproduces the full comparison on the rounded installation. The current access test is stronger than checking whether individual settings and signs are marginally independent. It remains a conditional statement about the physical preparation. Exposing both address records does not imply a general measurement of all hidden degrees of freedom. Constructibility of a phase-stable photon mode, controlled marker, complementary reads, delayed clock, independent setting process, copying device and terminal comparison in the same world is still open.

## 5. Formal scope and reproduction

The public files here are standalone. Use Lean 4.33.0 with its bundled Std and Python 3 with assertions enabled. No external data, network, random trials, local packages or build environment are needed. Run in this directory.

    lean -j1 Serial.lean
    python3 -B cylinder.py
    python3 -B trade.py
    python3 -B threshold.py

AXIOMS.txt contains Lean's output. RESULTS.txt contains the three Python outputs in that order. The standalone source imports only Std. There are 63 named theorem checks. The reported dependencies are drawn only from propext, Classical.choice and Quot.sound. Thirteen theorem checks list no axioms, including the closed 32-cell and finite-score controls. No custom axioms or proof skips are used. The terminal statements have the following scope.

| Declarations in Serial | What is established |
|---|---|
| four, localBound, weighted, robust, rational, withAudit | Pointwise and arbitrary integer-weight inequalities, event error budgets, the numerical rational instance and fixed-reference audit. Additional invalid flags can only lose wins. |
| causality, slab, undoDigit, rewind | Dependency for the local update, an axial sufficient condition and the exact one-step inverse with the actual drives for modulus 2 or 8. |
| factor, driven, protectedRead, layoutBudget, layoutOverlap | Transfer to local response laws, including the indicated times and axial margins and the fixed-address implication. |
| launchCost, launchTV | Four setting-specific integer weights per history, with missing common mass, causal or latch failures and event-law error. |
| allCells, achieved | The 200-atom example gives all 32 target counts with adaptive address selection. The two win totals are 632 and 600. |
| construct, attain, rowMass, rawWins, optimum | Symbolic cell laws, all-event upper bounds and matching lower bounds on the sum of four error budgets. |
| groupFault, sampleMass, sampleOverlap, generated, compiler, sharp | Explicit 28 seed types, the exact total mass and protected overlap, the raw counts under every event predicate, and the matching competitor inequality. |

**How to read the formal trade.** Use a common integer scale n. Each setting has \(8n\) target launches. Lean's V and A are the corresponding biases multiplied by n. Its C,B are the two reduced coefficients multiplied by n. The variables u,v raise those coefficients to the desired target in integer units. F,D represent the two defect masses times n. Here the Lean variable D denotes the setting-dependent mass, distinct from the calibrated path strength in §1. Region requires \(A\le V,\ C+V\le n+A,\ B+A\le n,\ C+B=n+F+D\). The target increases obey \(C+u+V\le n+A,\ B+v+A\le n\). These cover the violating branch and its boundary. The target cells are nonnegative natural counts, summing to \(8n\) per setting pair. The explicit laws use four-unit groups for each marker sign, plus four alternate-address rows and two four-row groups with opposite setting supports. Their total over settings is \(32n\), their protected common mass \(8n-8F-8D\). The all-event upper errors per setting are \(4u,4u,4v,4v\). Every competitor with this total trial mass and at least this protected common mass needs sum of event-count budgets at least \(8u+8v\). For u=v this gives the maximum-setting optimum. For u=0 it gives the exact-Z-column optimum when both Z budgets are zero. Preservation of the other pairs follows directly by summing out any one sign in the X triple. Finite rational probabilities follow by replication. The real-valued formulas, below-boundary construction and tail argument above are hand proofs.

The Lean worlds encode consecutive slices and drive additions, with the initial pair at physical times −6,−5 and local read index 58 corresponding to 52,53. The step hypothesis permits any graph whose axial coordinate changes by at most one on a dependency edge. Apply it on the integer cylinder. The finite torus computation uses a matching unwrapped cone over the tested time interval. Layout assumes a fixed location, read time and decoding function for each ordinary output and setting differences confined to the stated switch regions. A fixed archive reader in the X column at axial coordinate at least 10 then sees no change under x. A fixed read does not alone guarantee that its value corresponds to the actual earlier event. The exact replay equality in this installation is checked by the separate simulation. The theorem does not formalize those trajectories, the quantum target derivation, probability spaces over infinite microstates, the manufacture of the apparatus or its operational coverage under arbitrary improvements.

**Program checks and failures.** Cylinder covers both switch timings, 256 launches per timing per rule, the 64 post-click two-block controls, and the missing-drive countertest. Trade checks 800 exact combinations from two grids of five rational half-angle tangents, two arrays of four defect caps and the two error allocations. It includes degeneracies and the nonviolating branch. Threshold uses exact integer binomial recurrence for both nulls and three sample sizes. The design thresholds use the smallest integer meeting the one-sided 1/1000 criterion. The initial monolithic symbolic mass proof exceeded Lean's reduction budget. Factoring by four-row groups resolved that cost. Earlier attempts also exposed a dependent-induction issue, a missing hypothesis for truncated natural subtraction and an unavailable tactic in Std. Explicit count hypotheses, separating the list argument and case splits resolved them. Final clean execution has no warnings. No general empirical interpretation is attached to failed wirings or trial budgets.

**Source and assurance.** The sealed first-shot input manifest was checked against the supplied SHA-256 before the depth work. The D plan preceded decisive tests. Its SHA-256 is ef7417ed798de96d6cd78277fb74b02e9f0966b0f846308e412dde42fb5cd61b. Source exposure is described there. A's short selector and outgoing-record relation supply the schedule, and the diagnostic use of coexisting replies was informed by C. The distinction between the idle patch and the full stock was sharpened by B. The synthesis and checks are conditional research results. No priority, adoption or independent validation is claimed. Confidence is high for the stated finite arithmetic and the checked formal statements, conditional for the experimental exclusion and low for transfer of these access and control assumptions to an autonomous observer. The first outstanding implication is whether a single world supplies an independently switchable, timed physical comparison with demonstrably stable records and the required separation across every relevant path.
