# Can the observer keep the common cause?

**Additional writer calculation during consolidation.** This extends the four-pole and triangle arguments in [Readings](READINGS.md). It was outside the checkpoint examined by the other investigators. Treat it as preliminary pending independent scrutiny, including the real-valued envelope. It makes a prediction for one fixed pair of commands and an alternative return. It does not assume spatial separation.

## The physical question

A controller might know a shared instruction L that tells two independent meters how to respond. If that instruction stays hidden in the apparatus, it is a different resource from one that an observer can save. Suppose an observer saves L, **then** makes a fresh choice.

* Read both signs using the same transverse axis after mixing with a pure partner.
* Bring back the pair and try to recover a single sign along the partner direction k.

The early step, including any change to the physical pair, is identical across the two branches. The later choice is free of the input and saved material. Both final records include L and all trials. Each experiment has a common kernel at a given input h and hides **all** closed paths. The read branch still has the calibrated marginal predictions on the sphere. Recovering the sign means telling $h=k$ from $h=-k$ with equal priors. Let V be twice the success probability minus one. Any use of L to improve that score is allowed.

**Exact finding under these premises.** If the two signs become independent given h and the saved L even just on the four poles below, the best possible V is $\max(c,s)$, where the angle is interior and $c,s$ are positive. At an equal split this gives at most **85.36% success**. A perfect echo of even this one polar distinction rules out a readable, retained explanation of that kind. A hidden variable available to a theorist need not be physically extractable by this protocol.

## Why even one polar test matters

Order the two ports so $x=c^2\le y=s^2$, with $x+y=1$. Use the transverse coordinates e,f from [Readings](READINGS.md), interchanging their names too if needed. The joint cells with signs $i,j$ must be

$$
 P_h(i,j)=\frac{1+ic\,e\cdot h+js\,f\cdot h}{4}.
$$

They vanish at the opposite poles. Each finer event including the record has nonnegative affine probability, so its ratio to a nonzero cell is constant in h. Thus there is a probability law $W_{ij}$ for L given each pair, independent of h. Use their average $\nu$ as reference. Write their densities

$$
 w_{ij}=1+iA+jB+ijG,\qquad
 \frac{dP_h^L}{d\nu}=1+c A\,e\cdot h+s B\,f\cdot h .
$$

Here $A,B,G$ are functions of the saved record. They are moments of the signs under the neutral mixture conditional on L. For general measurable records the four densities exist by domination. For the echo branch one can likewise take the finitely many coefficient densities of its affine measures, using a basis and its antipodes. Positivity checks on a countable dense subset suffice to choose common versions.

At $h_{rt}=rc e+ts f$ the relabelled table is $(1/2,x/2,y/2,0)$. Conditional independence requires the product of the two one-error cells to vanish at almost every L. Where the record itself has zero density both cells already vanish. Using the four poles gives

$$
 w_{++} w_{--}=w_{+-} w_{-+}=0 .
$$

This leaves at most a single row or a single column. **The saved record must already determine at least one sign.** The identity of that sign can depend on L. In particular at least one of $|A|,|B|$ is one. Put $S=x A^2+y B^2$. In this case $S\ge x$.

For the echo sign write the two joint densities at each L as $b_\pm+d_\pm\cdot h$. Positivity gives $\|d_\pm\|\le b_\pm$. The b's sum to one and the slopes sum to $c A e+s B f$. Reflect the k component of $d_-$, then add $d_+$. The result has norm at most one, transverse length $\sqrt S$ and polar component $v=k\cdot(d_+-d_-)$. Thus

$$
 V=\int v\,d\nu\ \le\int\sqrt{1-S}\,d\nu\ \le\sqrt{1-x}.
$$

Only the last inequality uses the exact screening of the correlation. At half exchange an accessible record that screens the signs unavoidably disturbs the alternative recovery, even if a later controller can consult it.

## An exact tolerance curve for partial explanations

Keep protection and marginal calibration exact. Measure only the remaining failure to factor given the record. At each of the four poles take the TV distance between the conditional sign table given L and the product of its conditional margins, average with the actual law of L at that pole, then average the four numbers. Denote this cost by $\epsilon$. The record is weighted before conditioning. The target is the maximum recovery subject to an **upper budget** on this cost.

With $g_0=\min(1,2\epsilon_{\rm budget}/(xy))$, the upper boundary in this model is the least concave majorant on $[0,1]$ of

$$
 F(g)=\sqrt{\frac{y(1+xg)}{1-x^2g}}
$$

evaluated at $g_0$. In particular at **equal split**,

$$
 \boxed{V_{\max}=1/\sqrt2+(1-1/\sqrt2)\min(1,8\epsilon_{\rm budget}).}
$$

Thus a perfect return still requires average conditional TV at least $1/8$ here. This is the price of residual dependence on the read branch. The contrast refers to a different experiment on the very same pre-choice preparation protocol.

### Upper bound

Let $g$ be the density of the averaged TV cost in units $xy/2$ with respect to $\nu$. At an atom with $S\ge x$, $v\le F(0)$ already suffices. Otherwise set

$$
 z=1-x^2 A^2-y^2 B^2,\qquad K=2xyAB .
$$

Then $z\pm K>0$ because $(xA\pm yB)^2\le S<1$. At each pole the TV of a two-bit table with zero double-error probability from its own product is twice the product of its one-error probabilities. Weight this by the pole's record density. Pair opposite poles using $1/(1+t)+1/(1-t)=2/(1-t^2)$. This gives

$$
 g=\frac{(1-G)^2-(A-B)^2}{2(z-K)}
   +\frac{(1+G)^2-(A+B)^2}{2(z+K)} .
$$

Combining terms gives the useful certificate

$$
 (z^2-K^2)\,[gz-(1-A^2-B^2)]
   =(zG-K)^2+4xy A^2 B^2(1-S)\ \ge0 .
$$

Since $A^2+B^2\le S/x$ and $z\le1-xS$, one has $g(1-x S)\ge1-S/x$. Solving gives $v\le F(\min(1,g))$. Average the increasing concave majorant and use Jensen's inequality. At $x=1/2$ the function F is convex, so its majorant is the chord. More generally the sign of its second derivative is the sign of $3x-1+4x^2g$. For $x\le1/4$ no concavification is necessary.

### Attainment for these two continuations

Use a record sign l that is a noisy version of the first sign with correlation parameter $a\in[0,1]$, so $w_{ij}=1+lia$ relative to a fair neutral record. This specification has a causal implementation. Put $d=ca$, $v=\sqrt{1-d^2}$ and use the filter of [Readings](READINGS.md) with strength d along e **before** the choice. It emits l with probability $(1+ld h_e)/2$. The remaining components are

$$
 X=(h_e+ld)/(1+ld h_e),\quad Y= v h_f/(1+ld h_e),\quad Z=v h_k/(1+ld h_e).
$$

The echo reads mean Z. On the other branch sample signs with probabilities

$$
 \frac{(1+lia)[1-ld X+ic(X-ld)+js v Y]}{4v^2}.
$$

Substitution gives the required probabilities $P_h(i,j)(1+lia)/2$ including the record. The filter is invertible at fixed l on the ball because $d<1$, so these are valid conditional probabilities throughout. Both branches are affine before normalizing by the record probability. This realizes $g=(1-a^2)/(1-x^2a^2)$ and $v=F(g)$ including both endpoints. Independently mixing two such protocols with the selector retained attains the upper hull. At half exchange just mix the exact-screening and full-recovery endpoints.

This implements the **tested records** with an engineered internal state and a joint readout. A reversible preliminary mixer and its inverse can supply the incoming field again before filtering. The construction does not realize arbitrary separated settings on ordinary local matter or explain how raw fields or random seeds stay inaccessible. The earlier record must be available to the observer on both alternatives. If a record is generated only when the signs are read, it cannot be inserted into the other branch of this argument.

## Evidence boundary

`record.py` uses rational arithmetic to test 2,275 record refinements, 105 points of the curve before mixing and 585 causal implementations. `Record.lean` verifies the half-contact scalar identity, cost inequality and a pointwise chord bound with rational upper approximations t to $1/\sqrt2$ satisfying its stated inequalities, for example 707107/1000000. The conditional-density reduction, geometry, integration, optimality and physical interpretation are paper arguments. The finite code and the Lean module were written by the coordinator. This extension needs separate non-author review before use as an established result.
