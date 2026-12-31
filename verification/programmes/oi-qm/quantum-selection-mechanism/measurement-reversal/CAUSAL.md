# What must still be able to predict the copy?

Writer calculation, #2131 · WP-2 · goal #1973 M2 and M4. This is a comparison of physical resources *inside a proposed undo*. No quantum-state postulate is used.

## One archived bit

A sharp return test X reads the two X poles perfectly. The Z poles both give a fair sign on X. Calibrate a weaker first measurement, actually copy it to R and let R escape. Use signs ±1. Its mean is ±g on the X poles and zero on each Z pole, $0<g\le1$. A noisy copy is allowed if these are its **delivered** means. Y is a later X reading on the returned system. Choose the same intervention for all four inputs. Include failures, with a fixed rule to report a sign. Neither the controller nor the late meter gets an extra preparation label. A separate referee may score both outputs.

Compare two equiprobable mixtures, X poles versus Z poles. The total variation (TV) distance of the observable joint laws is at most $\delta$. This is a physical protection hypothesis or a measured tolerance. Individual concealment does not imply it. The records have to be comparable *within* the protected experiment. Let the late reading err with average probability e on the X poles. Then

$$
P_Z(R=Y)\ \ge\ (1+g)/2-e-\delta .
$$

Indeed R agrees with the prepared sign on X with probability $(1+g)/2$. Disagreement between Y and that sign can cost at most e, regardless of dependence. Transfer the agreement event to Z. This proof even tolerates a late choice correlated with the apparatus provided the tested transcript protection and calibrations apply to that procedure. Claiming restoration for freely chosen tests would require more.

A full return to **fresh operation** on Z would give fair Y conditional on the actual pole H and R. Even a biased Y independent of R given H gives agreement exactly 1/2 because R was fair there. Thus

$$
\underbrace{\mathbb{E}_{H|Z}\operatorname{TV}(P_{RY|H},P_{R|H}P_{Y|H})}_{\text{dependence still required}}
\ \ge\ [g/2-e-\delta]_+ .
$$

With g = 1/2 and exact X recovery and protection, the late experiment on the equally mixed Z poles must predict a saved fair answer with success at least 75%. A 1% X error and 1% protection loss still require 73%. This differs from asking how well Y reports its **own** intended input on Z. The late marginal on Z can be perfect.

Suppose the archived answer is beyond reach during the return test. At an intervening cut let L include **every** variable needed to generate Y with fresh independent resources, such that $R\to L\to Y$ at each H on Z. This is a classical statistical screening assumption. The observer need not read L. By data processing and the binary error bound,

$$
I(R;L\mid H,Z)\ \ge\ 1-h_2(\min(1/2,(1-g)/2+e+\delta)).
$$

Here $h_2$ is binary entropy in bits, with zero terms omitted. To see this directly, the error bit and Y determine R, so $H(R|Y,H,Z)$ is bounded by the entropy of the error. At g = 1/2 and zero errors this costs about **0.18872 bit per independent fair answer**. Even infinite physical memory will not help if its law has actually been refreshed independently of R at the fixed pole. A return cable, a pre-existing common cause and correlated fresh supplies are all possible places to carry the dependence. Include them in the cut or drop the bound on that proposed subsystem. No energy units are implied.

The bound is tight at zero errors as an information bound. At an X pole x store a bit U=x. At a Z pole generate a uniform U. Also store a bit W which is the Z label there and uniform at X, independent of the uniform U on the mixed ensemble. Give X by U, Z by W. Copy U with independent flip probability $(1-g)/2$. Undo the temporary operations while leaving the copy outside. The physical pair of stored bits has exactly its old value. Both equally weighted ensembles give the same uniform array, even if the entire array is later examined. Conditional on a Z pole, the needed correlation with U is exactly the stated amount. This mechanism passes **all** further tests of that array but does not give fresh information about which ensemble was used. Conditioning on a particular earlier answer changes the distribution of U. The model fails stronger preparation and measurement menus, as explained in [the general test](SECTORS.md).

## Many records across a single physical cut

Use n slots in one block, completing all archives before producing the late answers. No assumption of independent dynamics is needed for the first bound. On the all-Z ensemble suppose the delivered archive has conditional entropy $H(R^n|H^n,Z)=b$. At slot i use the above X calibration and X error when just that slot is switched to the X mixture. Let $\delta_i$ bound the TV change in that slot's joint record on switching it back to Z. Count the same controller, correlations, losses and scheduling on those trials. For a complete classical bottleneck with K values screening the two words conditional on $H^n$,

$$
\log_2 K\ \ge\ I(R^n;L|H^n,Z)
\ \ge\ b-\sum_i h_2\!\left(\min\{1/2,(1-g_i)/2+e_i+\delta_i\}\right).
$$

The error word and late answers determine the archive. Subadditivity of error entropy proves the result. A memory bit read n times does not constitute n bits of b. This concerns simultaneous live correlations. A stream processed with renewal and a new cut per answer need not use that much peak storage.

**Exact state count under stronger block controls.** On the all-X ensemble let the pole word be uniform. Here compare entire words before pooling over hidden source labels for the per-pole calibration. The law used for the rank bound then averages over all labels. Require the archived bits conditional on this word to have independent binary flip noise with probability $p=(1-g)/2$ and a faultless return of the pole word. Require protection of the *whole* observable pair of words when switching from all X to all Z. Its joint matrix on Z must be

$$
Q=2^{-n}
\begin{pmatrix}1-p&p\\p&1-p\end{pmatrix}^{\otimes n}.
$$

If L now screens the words **unconditionally on the Z ensemble**, summing K independent-product terms gives ordinary matrix rank at most K. The two eigenvalues of the one-bit factor are 1 and g. Hence

$$
K\ge 2^n \qquad (g>0).
$$

This is n bits of capacity even for a very weak but exact archived reading. Independent copies of U as the cut for predicting the X answers attain it. W additionally supplies the Z labels in that implementation. The rank proof makes no separate storage claim for them. Unconditional screening must count latent source labels if they furnish a common cause. The conditional entropy bound above avoids charging the given labels. Neither result implies n **additional** bits beyond the premeasurement world. A physical volume estimate needs a separate alphabet, causal geometry and completeness argument. For a cut of m sites of alphabet size a with no bypass, $m\log_2 a\ge n$ in the exact rank test.

**Finite accuracy.** Let the actual Z law have distance D from Q. One may add a whole-word calibration error, the probability of any return mistake on X, and a whole-transcript protection error to bound D by coupling and the triangle inequality. Put $\tau=\operatorname{TV}(P_R,\mathrm{uniform})\le D$ for the actual Z archive word. With $V_k=\sum_{j=0}^k {n\choose j}$ and $F_k=P(\mathrm{Binomial}(n,p)\le k)$,

$$
K\ \ge\ 2^n [F_k-D-\tau]_+/V_k,\qquad 0\le k\le n.
$$

Under Q, the event that the words differ in at most k places has probability $F_k$. At archive r the real probability is at most the largest of the K decoder probabilities of the radius-k ball around r. This maximum lies in [0,1]. Averaging it against a uniform r costs at most $K V_k/2^n$, by replacing max by sum and counting how many balls contain each decoder output. Changing the averaging distribution costs at most $\tau$ **once**. This proves the inequality. It applies to stochastic decoders. It is a lower bound, with no finite-error optimality claim. For fixed $p<1/2$, $D+\tau$ bounded strictly below one and increasing n, take $k/n$ approaching p from above more slowly than $1/\sqrt n$. Concentration and $V_k\le2^{n h_2(k/n)}$ for $k\le n/2$ give a rate of at least $1-h_2(p)$ bits of capacity per slot. At fixed n a sufficiently small g can instead be approximated with K=1. The exact rank statement is discontinuous at g=0. For example n=16, g=1/2 and D,τ at most 1/100 give K at least 168 by k=1. The unconditional cut is crucial. See REVIEW.md for the counterexample with label-dependent correlations.

## Limits of the inference

Without joint protection, two fresh independent meter readings may expose the mixture. With protection only up to a deadline, comparing the record beyond it changes the question. Without joint calibration a shared controller can give one output repeated n times. Without a closed cut an external source can deliver the archive itself. With a nonclassical joint resource or no screening description the rank proof does not apply. The hypothetical equal mixtures are specified interventions. An observer's ability to prepare them, isolate the copy and span the proposed cut is not derived from OI.

**Decision.** For the small menu, an intact hidden variable allows exact physical restoration of the measured part and a retained result. A reset that destroys or decouples *all* predictors of that result on the Z input cannot do the same job while keeping the calibrated X response and the joint protection. This is a distinction between returning old material and renewing it independently.
