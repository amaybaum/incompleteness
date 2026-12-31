# A finite test for two readings and a later recovery

## 1. What is meant by independent?

There are three different experiments.

* Two meters on the two outputs may be independently chosen. Their **results** can require a specific joint law.
* Two independent samples conditional on a fixed incoming direction h and a fixed partner k would have the product of their calibrated conditional probabilities. This is the hypothesis challenged here. Allowing a further shared variable, then averaging it out, can change that product. A deterministic microscopic theory can be conditionally independent given its entire microstate.
* Two separately prepared signals supply two incoming samples. The previous single-insertion protection law does not apply to that changed supply without a new argument. Copying a completed outcome also differs from taking a fresh sample.

We test one insertion. A hidden sender can choose among specified closed paths. Each leg of length L contributes with probability L divided by the total length and supplies its unit direction h. The measured conditional law at fixed h must be the same across implementations, including the time and every jointly accessible record. For the causal version, the sender’s private path choice must stay invisible at the receiver before ordinary communication can convey it. The joint statistic itself must be available within that protection window. Later comparison does not put it there retroactively. Alternatively use a local preparation equivalence hypothesis for those same path mixtures. If the receivers cannot combine the two readings within the protection requirement, only requiring each marginal to conceal the path is inadequate.

## 2. One partner, one meter direction, two path choices

Start with the [conditional contact prediction](../contact-followup/PHYSICAL.md) for an input h and a fixed independent pure partner k. Let $c=\cos\theta$, $s=\sin\theta$, with $0<\theta<\pi/2$. Assume only the two marginal formulas, including when both registers are read,

$$
u=c^2h+s^2k+cs(k\times h),\qquad v=s^2h+c^2k-cs(k\times h).
$$

Choose the **same** unit meter direction a on both outputs, perpendicular to k. Define the orthonormal pair

$$
e=c a-s(k\times a),\qquad f=s a+c(k\times a).
$$

The sign means are $c\,e\cdot h$ and $s\,f\cdot h$. Write $x=c^2$, $y=s^2$. Use four unit directions $h_{rt}=rc e+ts f$ for signs r,t. These are two out-and-back paths. Either sample the two with $rt=+1$ equiprobably or sample the two with $rt=-1$ equiprobably. The direct leg is $h_{++}=a$. At half contact the other line is along $k\times a$ up to sign. The marginal means at each pole are $rx,ty$.

**The joint law is forced on all four poles.** At $h_{rt}$ relabel the two recorded signs as $R=rA$, $T=tB$. The letters r,t are preparation labels used in the analysis. The meters receive just their local commands. Put $q_{rt}=P(R=T=-1)$. Then

$$
rt\,E[AB]=4q_{rt}+E[R]+E[T]-1=4q_{rt}.
$$

The difference in the probabilities of $AB=+1$ between the two path choices is therefore exactly $\sum_{rt}q_{rt}$. If the outcomes hide this choice, all four wrong-pair cells must vanish by positivity. The unique table, in order $++,+-,-+,--$ **after relabelling**, is

$$
(1/2,\ x/2,\ y/2,\ 0).
$$

No entangled-state representation, abstract prohibition on copying or ideal joint probability rule was used. The two path means already agree separately for both meters. The product of their outputs is the additional statistic. The proof works on the four actual preparations. It needs no uniform assumption on a continuum.

**The independent alternative.** Independent readings with the calibrated means give $q_{rt}=xy/4$. The total variation between the two **sign-pair** laws is exactly $xy=c^2s^2$ since both single signs are fair in each path mixture. The optimal equal-prior guess succeeds with $(1+xy)/2$. At a half contact this is 62.5%. On each fixed pole the independent table lies TV $xy/2=1/8$ from the required one at that angle. Independence generates a detectable event that the protected contact must exclude. Additional records can increase both distinguishability and guessing success. Away from equal splitting these two paths need not be worst cases. At either endpoint this particular test loses power.

**Robust and sharp for calibrated contamination.** Suppose the path TV is at most δ. On each pole let the sum of the two relabelled means be at least $1-L$. Then $\sum q_{rt}\le\delta+L$. If a fraction $w_{rt}$ at each pole takes independent samples with the **specified target means on that branch**, then

$$
xy\,\overline w\le\delta+L,\qquad \overline w=\tfrac14\sum w_{rt}.
$$

With exact marginals and the same fraction w on each pole, mixing the unique table with the product table gives equality. At half contact even 1% TV permits at most 4% of these calibrated independent readings. This interpretation fails if the conditional biases may change on the putative independent branch. Arbitrary joint tables admit mixtures of deterministic pairs. One TV error ε per one-bit marginal allows $L=4\epsilon$.

## 3. A physical implementation of the restricted readings

For this fixed pair of meters one coin and one comparison suffice. Draw an independent fair sign J. Test h once on the axis $c e+Js f$ and call the outcome A. Put $B=JA$. The meter can be the previous comparator, adding one independent isotropic unit impact and taking a sign. The axis is unit. Thus

$$
P(A=i,B=j\mid h)=\tfrac14(1+i c\, e\cdot h+j s\, f\cdot h).
$$

Both retained output bits are real records. They share the underlying trial. The pair and any subsequent processing that uses only these records and independent resources hide every closed path. The coin itself equals AB. Raw impact, intermediate field or a second reading would be different resources. This sampler illustrates the compatible joint law. It consumes h when making the comparison. It does not preserve two freely manipulable coherent registers for later return or implement arbitrary choices at separated stations.

Under full closed-path protection with a common kernel, the displayed table is forced for **every h** in this setting. The [single-insertion argument](../separated-correlations/SELECTION.md) makes each joint cell affine on the sphere. A cell has value zero at the opposite pole and 1/2 at its own. A nonnegative affine function on the unit sphere that vanishes at a pole has slope along the opposite radius and slope norm equal to its intercept. Thus each cell is fixed. The same argument applied to any subevent in a cell makes extra accessible records simulable from the joint outcome. This last statement concerns one fixed experiment and statistical simulation. The four-point test alone does not give it.

## 4. Keeping an early reading while restoring the signal

Consider a different continuation. Make any intervention on the surviving pair, keep a record, then try to undo the mixing. From the early record form a sign R and from the later apparatus a sign B. Both may be scored after the run. Their generating operations, including earlier choices, must be fixed across the compared preparations. R must be available in the same experiment as B, unchanged if B is chosen later. Include any erasure or selection failures. Define

$$
G=\tfrac12(E[R|e]-E[R|-e]),\qquad V=\tfrac12(E[B|f]-E[B|-f])
$$

for orthogonal unit e,f, with advantageous signs. These are discrimination contrasts. Success on the corresponding equal-prior antipodal test is $(1+G)/2$ or $(1+V)/2$. Optimizing R for a pair of record laws gives their TV distance.

Choose positive $u,v$ with $u^2+v^2=1$ and set $L=1+u+v$. For each sign pair r,t allow the source to prepare the triangle with successive displacements

$$
ru e,\qquad tv f,\qquad -ru e-tv f .
$$

Let $M_{rt}$ be the joint outcome law on that triangle. Denote the conditional joint law at h by $P_h$. Nonnegativity of the third leg gives

$$
uP_{re}(r,t)+vP_{tf}(r,t)\le L M_{rt}(r,t).
$$

Sum over all four labels. If all four triangle laws are within pairwise TV δ, replace the four diagonal entries on the right by those of the first law, at total cost at most $3\delta$. The left is $u(1+G)+v(1+V)$. Therefore

$$
\boxed{uG+vV\le1+3(1+u+v)\delta.}
$$

This allows arbitrary bias of the readings. For $u=3/5,v=4/5$, an early contrast 1/2 and perfect transverse recovery require a path difference of at least 1/72. This is a four-triangle experiment, distinct from the two segments above. The bound concerns the joint output, including all branches of the protocol. Small errors in creating the intended mixtures must be budgeted separately.

**Finite sharpness.** For $0\le G,V\le1$ start on these directions with signed cells $(1+rG\, e\cdot h+tV\, f\cdot h)/4$. On the first two legs they are probabilities. Write $q=[uG+vV-1]_+$. At the last direction the only possible negative entry is the designated cell. Add $q/4$ there and remove $q/12$ from each other cell. This is feasible because $1-|uG-vV|\ge q$. The original affine parts all average to the same law. Any two corrected triangle laws have TV exactly $q/(3L)$. This proves optimality for these four triangles, without asserting safety on larger menus.

**All triangles.** Exact protection for all ratios gives

$$
\boxed{G^2+V^2\le1.}
$$

If every later direction is restored perfectly and can be chosen after forming the same retained record, this kills every antipodal distinction in the record. With protection for all closed segments, the common mixture law then makes the entire record independent of the incoming direction. With recovery error ε on each antipodal binary test, $0\le\epsilon\le1/2$, and exact triangle protection, the retained antipodal TV is at most $2\sqrt{\epsilon(1-\epsilon)}$. Perfect restoration of one known commuting reading alone does not suffice.

**Equality construction.** Write h as $xe+h_\perp$, choose $G^2+V^2=1$ with G,V nonnegative and emit r with probability $(1+rGx)/2$. Update the remaining field to

$$
h'_r=\frac{(x+rG)e+V h_\perp}{1+rG x}
$$

on positive-probability branches. The unused denominator-zero branch can be set arbitrarily. The squared norm is at most one because the squared denominator minus squared numerator is $V^2(1-\|h\|^2)$. A later test along f has contrast V. The longitudinal sign is recovered sharply on the e poles. Multiplying the update by its outcome probability cancels the denominator. Every resulting joint cell for an arbitrary later linear meter is affine in h. Further such steps preserve affinity by composing the linear updates on unnormalized masses and first moments. This is a deliberately supplied update with opacity between steps. It shows tightness of the tradeoff, without deriving a unique post-measurement rule.

**Physical interpretation.** Both outputs can survive while still providing no permanent record *before* a perfect echo. Returning coherent degrees of freedom can carry information that an intervening irreversible read must disturb. If the early record retains positive contrast on a given axis, a later recovery on a perpendicular axis loses contrast or some allowed preparation becomes distinguishable. A saved coin independent of the input need not cost anything. The later score must be obtained with the intervention present. Physical processes might enforce that loss by disturbing phases, consuming an excitation, or making part of the apparatus indispensable to reversal. This argument identifies a necessary trade. It does not select one of those dynamics.

## 5. Scope of the formal checks

`Poles.lean` checks the rational identity, rigidity, loss and independent-branch inequality. The branch lower bounds on wrong-cell mass and the signed observable gap are supplied explicitly. `FourContours.lean` checks the rational diagonal sum, weighted inequality and numerical consequence. The physical construction of the conditional laws, the TV interpretation, the real continuum limit and the equality realizations are paper arguments. `poles.py` checks the finite controls and rational examples.
