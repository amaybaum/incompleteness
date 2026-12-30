# A return test that needs no joint detector

**Question.** Suppose both signals leaving a mixer separately look neutral. Could we replace the pair by ordinary local signals with arbitrary shared randomness, release them to the same return apparatus and get the same predictions? A mean-conserving return puts a sharp limit on this explanation. The argument uses only its behavior on fresh independent inputs, plus a specific replacement hypothesis.

## 1. Experiment and score

Start with opposite unit poles $e,-e$ and mix halfway. In the preceding [contact benchmark](../contact-followup/PHYSICAL.md) both output means vanish. Let the outputs travel apart. On separate, randomly selected trials either inspect them to establish the marginal means, or bring both back unread and apply another half contact. The latter completes a swap. Both signs are known with certainty at a final polar test. An inverse contact would restore the original order instead.

Call the target direction of the first returned output n. Draw a fair independent index after the return, measure just that output along its target (n or $-n$), and score the fraction of + signs. If the final marginal vectors are $u,v$, define

$$
Y=n\cdot (u-v)/2,\qquad P(\text{correct})=(1+Y)/2.
$$

The prediction is $Y=1$. The score here tests two **alternative** readings of a returned pair. No joint detector or simultaneous determination of two components is needed. Randomly reversing the input labels tests source-dependent recovery. Both signs should be tested without sending the label to the coupler. Unread and inspection trials must have the same pre-choice preparation law.

## 2. The hypotheses

1. Fresh local signals fill the Euclidean three-ball. Their directional binary means are dot products with unit meter axes. Output means are in that ball too. Each calibration can be prepared independently of the other wing and of a fixed return apparatus.
2. On every independent pair $a,b$ the return gives bounded means $u(a,b),v(a,b)$ with $u+v=a+b$. These means are separately affine in the two input vectors. One and the same calibrated map applies on every branch of the proposed replacement. The selector cannot also change the return device. This follows if ordinary randomization is possible independently on each input, the return cannot distinguish preparations of a given local vector in that context, and averaging over the selector reproduces the randomized experiment. A hidden label reaching the return would jeopardize this inference. The convex law on observed means implies no microscopic linear update.
3. **Tested explanation.** A probability distribution of fresh pairs $a,b$ reproduces the two pre-return marginal means and the returned score on the given preparation. The mixing weights are the same for these alternatives. Correlations in the choice of a,b are unrestricted. The return for each such pair is the calibrated one, with no further source-dependent service or history. In particular the explanation works if the delivered pair for the relevant decisions is completely reducible to a mixture of independently supplied ball signals. Only those three statistics need the replacement.

With neutral pre-return means, these hypotheses give

$$
\boxed{Y\le 1/2,\qquad P(\text{correct})\le3/4.}
$$

The return need not be reversible or rotationally symmetric. It need not be the particular partial exchange. It can be dissipative and need only conserve the vector sum **in the mean** on fresh products. The result excludes any such replacement of a perfect coherent pair. It does not establish that an alternative joint resource is necessarily quantum.

## 3. Proof

Put $m=(a+b)/2$, $d=(a-b)/2$ and $f=(u-v)/2$. The two ball constraints are equivalent to

$$
\|f\|^2+2|m\cdot f|\le1-\|m\|^2. \tag{1}
$$

At $a=b=x$ on the unit sphere, $f=0$. Separate affinity makes f a constant plus two linear parts and a bilinear map. Comparing x and $-x$ shows that the linear parts have opposite matrices. The symmetric bilinear part on the diagonal is minus the constant times $\|x\|^2$, by scaling. Polarization and the identification of alternating forms in three coordinates give

$$
f=Dd+H(a\times b)+r(1-a\cdot b)
$$

for real matrices D,H and constant vector r. The cross product is a basis for the alternating terms, not a dynamical premise.

For any orthogonal unit x,y put $m=\sqrt{1-t^2}\,x$ and $d=ty$ with $0<t<1$. These inputs are unit, and

$$
f=tDy-2t\sqrt{1-t^2}H(x\times y)+2t^2 r .
$$

By (1), $m\cdot f=O(t^2)$. Dividing by t and taking its limit, then replacing x by $-x$, forces $x\cdot Dy=0$ and $x\cdot H(x\times y)=0$. For fixed y the first equality puts Dy along y. For fixed $z=x\times y$ the second puts Hz along z, since x ranges over the perpendicular circle. Linearity on sums forces $D=\lambda I$, $H=\mu I$. This is a consequence of the two output constraints at nearly parallel preparations, without any assumed isotropy of the return.

Now divide (1) by $t^2$ and take the limit again. With $R=\|r\|$, maximizing over x gives

$$
\lambda^2+4\mu^2+4R\le1. \tag{2}
$$

For any score axis n put $z=n\cdot(a\times b)$ and $p=a\cdot b$. Then $z^2+p^2\le1$. The nonlinear contribution to $n\cdot f$ is bounded by

$$
\mu z+R(1-p)\le R+\sqrt{\mu^2+R^2}\le1/2.
$$

The last step follows by squaring against $1/2-R$ using (2). The linear term averages to zero for neutral means. This proves the claim. The zero-mean condition applies separately to each preparation tested, not only after pooling its two label choices.

**Attainment in the replacement class.** Choose transverse unit vectors with $a\times b=n$, then use either $(a,b)$ or $(-a,-b)$ with equal probabilities. Use $f=(a\times b)/2$ on fresh products. The outputs $m\pm f$ stay in the ball. At unit inputs their common squared norm is $1-(1-a\cdot b)^2/4$, and separate convexity extends this to the balls. This reaches $Y=1/2$ and the same rule works on reversing n. Independent sampling of a and b in a neutral product distribution would give zero cross contribution. The upper bound charges the stronger competitor that can coordinate them.

The fixed-axis term cannot simply be discarded when deriving (2). The irreversible return $f=n(1-a\cdot b)/4$ is allowed. For unit inputs, $\|m\|=\sqrt{(1+p)/2}$ and $\|f\|=(1-\|m\|^2)/2\le1-\|m\|$. Separate convexity again suffices. It attains 1/2 for opposite pairs for its own favored n. Positivity and conservation alone do not select a coherent contact.

## 4. Accuracy, resources and a hidden history

If a full replacement has $\|\mathbb E d\|\le\eta$ and score discrepancy at most $\gamma$ in contrast, it gives $Y\le1/2+\eta+\gamma$ since $|\lambda|\le1$. This needs no unobserved branch calibration of the mean, provided the replacement matches the measured marginals to the claimed precision. A per-sign TV tolerance costs twice that amount in a mean. Here the ideal product law itself still obeys (1) and separate affinity. Small calibration residuals at a finite list of inputs do not alone prove a uniform bound. As a finite alternative for the specified return, a direct uniform product calibration $n\cdot f\le1/2+\gamma$ suffices at half contact. An independent Lipschitz bound L and a net of covering radius d would cost another Ld on that inequality.

More generally let a fraction w admit the prescribed product replacement and let the rest return anything. Let $\Delta$ bound the magnitude of the **subnormalized** contribution of the linear term from the replaced part. With extra contrast error $\gamma$ and performance $Y\ge1-\epsilon$,

$$
w\le2(\epsilon+\gamma+\Delta).
$$

This uses $Y\le w/2+\Delta+(1-w)+\gamma$. The drift cannot in general be estimated from the overall neutral marginals alone at the same precision. For the calibrated half return the coefficient $\lambda$ vanishes, so $\Delta=0$ even for biased subensembles.

**A physical loophole.** Suppose there is an extra path to a private register and a way to recognize a matching return. A coupler can keep a hidden sign when handling the two opposite labels, deliver two independent neutral registers, and route the sign back on a return. For example let a dedicated source path write that sign into the apparatus at the first contact. On the matching return it supplies the two correct poles and clears its flag. Clear the register on inspection or abandonment. Fresh trials use the reset calibration. This deliberately violates blinding of the return if the sign arrives on an extra wire. Even without a wire, the first coupler could internally discriminate the two specified opposite inputs and remember a bit. A genuinely independent reset with no other path excludes this service. Both total means vanish in the special experiment. The score is perfect. Even measuring both neutral registers reveals nothing about the sign. This finite controller requires a preparation-dependent service outside the returned local states and violates hypothesis 3. It passes the specified marginal and return checks, with no claim about other contact angles, correlated preparations, conservation on arbitrary service requests, or protection of general contours. Swapping the coupler, moving the pair to an independent return site, and randomizing paths and labels are physical challenges to that service. They do not certify that no hidden route follows the pair.

**What this distinguishes.** Conditional independence of two output detectors given the prepared signals is different from hypothesis 3. Classical conditional independence given a complete shared microscopic description can even hold trivially for deterministic devices. A failure of replacement concerns information available to a *continuation*. To see why a pair of independent readings of a single hidden input can itself be forbidden, use [the four-pole test](READINGS.md).

## 5. Checks

`return_check.py` checks product maps on a finite rational grid, both saturation mechanisms, the benchmark rotation and a scalar sum-of-squares certificate. `Return.lean` proves the scalar disk bound, its rational weighted-list reduction and the exceptional-mass implication. It takes the budget and scalar disk as hypotheses. It does not prove (1)–(2), the geometric or mixture assumptions, or the passage to real probability laws.
