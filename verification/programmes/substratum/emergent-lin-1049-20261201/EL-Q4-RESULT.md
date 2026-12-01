# EMERGENT-LIN Q4 common-history result

**Standing.** Paper result for #1049 and draft PR #1698. The owner approved the common-history reading and Q4a–Q4b, with H-DITHER and H-ARCH provisional. This record uses the reviewed Q4 members, preparation class and decision rule. It supplements the stopped reading in EL-RESULT §8. The earlier results and their review remain in their original records. This is a paper derivation. [Owner decision](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7315988827) · [Reviewed plan](https://github.com/amaybaum/incompleteness/blob/f072db0fa0e55b0a464adca5bb22790b8451447b/verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md#L304-L345) · [Prior result](https://github.com/amaybaum/incompleteness/blob/4f1b2040f8e5b8c71f6ba7667a9c28357f0619fe/verification/programmes/substratum/emergent-lin-1049-20261201/EL-RESULT.md#L104-L129) · [Prior independent review](https://github.com/amaybaum/incompleteness/blob/4f1b2040f8e5b8c71f6ba7667a9c28357f0619fe/verification/programmes/substratum/emergent-lin-1049-20261201/EL-RESULT-REVIEW.md#L136-L160)

**Goal link (§A.47).** Determine whether the rounded reversible update maintains mean linearity under its own evolving coarse-history law. This tests a candidate for observer-level linearity under the declared mathematical readout and preparation.

## 1. Measured residual and assumptions

Let $X_i(t)$ be the fine integer amplitude. Use the three-dimensional nearest-neighbour geometry and set $L=\frac13\sum_{\rm nn}$, where the sum is the operator over the six directional neighbours. We use tori with six distinct neighbours for the Fourier estimate and side at least five for the counterexample. Both also apply to the corresponding finite stencils in $\mathbb Z^3$.

Write $z_i(t)=\lfloor X_i(t)/m\rfloor$ and $\rho_i(t)=X_i(t)-m z_i(t)\in\{0,\ldots,m-1\}$. Let $\mathcal F_t=\sigma(z(0),\ldots,z(t))$. The initial coarse pair is fixed by the chosen preparation. The initial dither used below is uniform on $\{0,\ldots,m-1\}$, independent across sites and the two initial slices conditional on that pair. It is supplied once. All later laws are those of the deterministic evolution and conditioning on the resulting history.

Under H-ARCH the update used here is RZ. For $R_q$ the same integer identity holds wherever the full prepared support stays in the no-wrap representatives' window for the ticks in question. Around the finite-alphabet reference background $c=q/2$, the correspondence follows from $G(6c+s)=2c+G(s)$ and reduction modulo $q$. The integer identity is
\[
 X_i(t+1)=G(S_i(t))-X_i(t-1),\qquad
 S_i(t)=\sum_{j\sim i}X_j(t),\qquad
 G(s)=\left\lfloor\frac{s+1}{3}\right\rfloor .
\]
Thus $r(s)=G(s)-s/3$ is periodic modulo three, with values $0,-1/3,+1/3$ at residues $0,1,2$, respectively. The owner-approved residual is
\[
 D_i^{\,\mathrm{mean}}(t)
 =\frac{\mathbb E[X_i(t+1)-(LX(t))_i+X_i(t-1)\mid\mathcal F_t]}m
 =\frac{\mathbb E[r(S_i(t))\mid\mathcal F_t]}m .
\]
Subtracting the fixed background in each amplitude mean cancels because $L\mathbf1=2\mathbf1$. The forecast of the next filtered mean equals $\mathbb E[X_i(t+1)\mid\mathcal F_t]/m-c/m$ by the tower property. The earlier amplitude uses its mean given $\mathcal F_t$, which may differ from the mean given $\mathcal F_{t-1}$. The bound $\varepsilon_K$ is uniform over the stated preparations and positive-probability histories for the $K$ updates, beginning at $t=1$. The defect at one such history gives a lower bound on it. [Definitions and hypotheses](https://github.com/amaybaum/incompleteness/blob/4f1b2040f8e5b8c71f6ba7667a9c28357f0619fe/verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md#L75-L181) · [Integer correspondence](https://github.com/amaybaum/incompleteness/blob/29e3f44b1e624b66fa7e289b5e11afb80cd2019d/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L268-L280) · [Finite-alphabet scope](https://github.com/amaybaum/incompleteness/blob/29e3f44b1e624b66fa7e289b5e11afb80cd2019d/verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/REPORT.md#L199-L207)

H-WIN supplies the declared smooth reference and coarse preparation in the bounded regime. H-READ supplies R-MEAN as a mathematical observation interface, with its physical sourcing gap still open. The initial H-DITHER here is mathematically consistent and lacks independent physical or empirical support in the plan. H-ARCH is likewise provisional. All bounds below refer to this mathematical setting.

## 2. Q4 controls

- **PC-1 and MC-1.** The real linear comparator obeys $X(t+1)=LX(t)-X(t-1)$ pathwise. Its common-history residual is zero at every step for any admissible residual law. This follows from linearity of conditional expectation, including for R-MEAN at $m=3$.
- **KA-1 and MC-2.** The rounded update inside the window has site defect $r(S_i(t))$. At $m=1$ the coarse data include the amplitudes themselves, so the mean residual is exactly this site defect, whose absolute maximum is $1/3$. The scoped attainment example is already in EL-RESULT Lemma 2.
- **NC-1 and NC-2.** Use the recorded uniform-mode controls at constant fine inputs. Shift both constant slices by $a\in m\mathbb Z$ with all compared values in the unwrapped domain. The maximum drive changes by $a$, while the XOR of six equal neighbours is zero in both X-NL inputs. After subtracting the earlier slice the changes in the new slice are zero and $-a$, respectively. The coarse shifts at the first two slices are $a/m$, so with $L\mathbf 1=2\mathbf 1$ the common-history defect changes by $-a/m$ and $-2a/m$. This is the gapped uniform-mode comparison, at the fixed-input control's scope.
- **TC-1 and TC-2.** This calculation keeps the stipulated coarse data and conditioned fields. It introduces neither a whole-torus eigenfunction nor a conserved substitute for preparable observer states. Their prior N2 and N1 exclusions still apply.

[Q4 controls](https://github.com/amaybaum/incompleteness/blob/4f1b2040f8e5b8c71f6ba7667a9c28357f0619fe/verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md#L385-L404) · [Prior site-defect result](https://github.com/amaybaum/incompleteness/blob/4f1b2040f8e5b8c71f6ba7667a9c28357f0619fe/verification/programmes/substratum/emergent-lin-1049-20261201/EL-RESULT.md#L49-L55)

## 3. Q4a at the first update

For $3\mid m$, the existing one-step calculation in EL-RESULT Proposition 10 gives zero conditional mean rounding under initial dither. The sum of the residuals is uniform modulo three conditional on the joint initial coarse history. The approved reading therefore gives $D_i^{\,\mathrm{mean}}(1)=0$ for $m=3,6$. This recovers the recorded one-step identity.

For $3\nmid m$, keep the phase in Proposition 10's Fourier calculation. Let $B=m\sum_{j\sim i}z_j(1)$ and $\omega=e^{2\pi i/3}$. A uniform residual $\rho$ has
\[
 \mathbb E[\omega^\rho]=
 \begin{cases}1/m,&m\equiv1\pmod3,\\
 (1+\omega)/m,&m\equiv2\pmod3.
 \end{cases}
\]
As $(1+\omega)^6=1$, the six independent draws give
\[
 \mathbb E[\omega^{S_i(1)}\mid\mathcal F_1]=m^{-6}\omega^B .
\]
Since $r(s)=-\frac{2}{3\sqrt3}\operatorname{Im}\omega^s$, the exact residual at each initial coarse phase is
\[
 D_i^{\,\mathrm{mean}}(1)=m^{-7}r(B),\qquad
 |D_i^{\,\mathrm{mean}}(1)|\le\frac{1}{3m^7}.
\]
This specializes the existing bound to six distinct neighbour draws. A repeated-neighbour stencil needs its weighted characteristic product. For the approved powers of two $m\ge2$, take $z(1)=h$ plus an increment of one at a single neighbour of $i$. Then $\sum_{j\sim i}z_j(1)=6h+1$, so $B$ is nonzero modulo three and the bound is attained. Section 4 gives a smooth reference construction of that coarse preparation at every $\ell\ge 8$ with fixed amplitude for each $m$. The first-step bound therefore stays positive at fixed $m$ as $\ell$ increases when taken uniformly over the allowed class. [Existing one-step calculation](https://github.com/amaybaum/incompleteness/blob/4f1b2040f8e5b8c71f6ba7667a9c28357f0619fe/verification/programmes/substratum/emergent-lin-1049-20261201/EL-RESULT.md#L123-L128)

## 4. Admissible coarse preparations and windows

Here is a construction for the coarse histories used in §§3 and 5, using only the plan's $\mathcal P_{\rm res}$ class. Set $h=\lfloor c/m\rfloor$ for an integer background $c$ and take $A=2m+2$. Fix the initial coarse slice $z(0)=h$ everywhere. The second coarse slice has $z(1)=h+1$ at a specified finite set of marked sites and $z(1)=h$ elsewhere. The marks below are distinct even on a torus of side five.

The fine reference for $z(0)$ is the constant $mh$. To realize $z(1)$, choose a smooth bump $\chi$ that is one at zero, is between zero and one, and has support in a ball of radius $1/4$. In coordinates $x=n/\ell$, use a function $u_\ell$ equal to minus one plus twice the sum of $\chi(\ell x-p)$ over marked sites $p$, with the periodized translates for a torus. The supports are disjoint. The first three derivatives of $u_\ell$ are bounded by constants times $\ell$, $\ell^2$ and $\ell^3$. Use the unrounded fine profile $mh+m-\tfrac12+\lambda_\ell u_\ell$ with $0<\lambda_\ell<1/4$ chosen small enough that all three derivative bounds after division by $A$ are at most one. Subtracting $c$ and dividing by $A$ also gives zeroth-order bound at most one. At unmarked lattice sites the reference rounds to $mh+m-1$, and at marks it rounds to $mh+m$. Neither is a tie. Their coarse bins are exactly $h$ and $h+1$. The initial fine residuals are drawn independently after this choice of coarse bins. This construction works with the same $A$ for each $m$ at every $\ell\ge8$. It uses fine profiles near a rounding threshold, which the declared class admits. It gives a uniform-class witness and does not assert typicality or a bin-margin result.

The entire initial dither support lies within $c\pm A$. In the unwrapped update on deviations from $c$, a uniform absolute bound $M_t$ gives $|G(\sum_{j\sim i}(X_j(t)-c))|\le2M_t$, since $G$ is nondecreasing and has $G(\pm6M_t)=\pm2M_t$ for integer $M_t$. Thus the first two updates are bounded by $3A$ and $7A$. For finite $R_q$ at $c=q/2$, any permitted $q$ with $q/2>7A$ makes that entire support no-wrap through the second update. We never discard wrap histories by conditioning on their future values. H-ARCH permits the full wave horizon in the integer model. The finite-$q$ window claim by itself is only for the first two updates. This bound does not assert that the same fixed-$q$ preparation support is inside the window for growing horizons. [Preparation class and regime](https://github.com/amaybaum/incompleteness/blob/4f1b2040f8e5b8c71f6ba7667a9c28357f0619fe/verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md#L110-L152)

## 5. Q4b after the initial dither

### 5.1 The dither law itself fails to persist

Take both coarse slices constant $h$, with independent uniform initial residuals. Put $b_u=\rho_u(1)$ and $a_j=\rho_j(0)$. At any site $j$,
\[
 X_j(2)=mh+G\left(\sum_{u\sim j} b_u\right)-a_j
       \ \ge\ mh-(m-1).
\]
The coarse event $z_j(2)=h-1$ has positive probability, since the six current residuals can all be zero and $a_j=m-1$. On that event the residue $\rho_j(2)$ cannot be zero. This excludes a uniform conditional marginal given the observed history, and hence excludes the continuing independent uniform product law, for every approved $m\ge 2$. Failure of this law alone leaves possible cancellation of the mean rounding term. The next witness checks the mean directly.

### 5.2 The second common-history residual has a positive lower bound for $m=3,6$

Use a torus of side at least five, set the tested site to the origin, and write $N$ for its six neighbours. Choose one exceptional row $j_* \in N$. Mark the five private outward sites $2j$, for $j\in N\setminus\{j_*\}$. For $m=6$ also mark the origin. These marks describe $z(1)$ as in §4, with $z(0)\equiv h$. Each marked outward site belongs to only the row of its own $j$ among these six stencils. The origin belongs to all of them. Put $s=m/3$ and let $d_j$ count the marks in row $j$'s stencil. Then
\[
 s d_j=m-2 \quad (j\ne j_*),\qquad s d_{j_*}=m-2-s .
\]
The first update at these rows is
\[
 X_j(2)=mh+s d_j+G(\sigma_j)-a_j,\qquad
 \sigma_j=\sum_{u\sim j}b_u.
\]
Consider the observation event $E=\{z_j(2)=h-1\text{ for every }j\in N\}\in\mathcal F_2$. At each of the five marked rows the formula gives $X_j(2)\ge mh-1$. Its bin on $E$ therefore forces $X_j(2)=mh-1$.

Condition temporarily on the initial residuals in the six current stencils and the five earlier residuals at $j\ne j_*$. Call this information $\Gamma$. The remaining earlier residual $a_{j_*}$ is still an independent uniform draw before applying $E$. If the five forced rows meet $E$ and $g_*=G(\sigma_{j_*})\le s$, then the possible exceptional values on $E$ are
\[
 X_{j_*}(2)=mh-1-k,\qquad 0\le k\le s-g_* ,
\]
each arising from one of the $m$ equally weighted values of $a_{j_*}$. Indeed, its minimum is $mh-1-s+g_*$, the bin ends at $mh-1$, and its support reaches that bin end when $g_*\le s$. The other cases contribute zero to the expectation multiplied by $\mathbf 1_E$. On $E$ the tested neighbour sum is $6(mh-1)-k$ and contributes $r(-k)$. For $k=0,1,2$ these values are $0,+1/3,-1/3$. Every prefix sum with final index at most $s\in\{1,2\}$ is nonnegative, and the prefix ending at one has sum $1/3$. Consequently $\mathbb E[r(S_0(2))\mathbf 1_E\mid\Gamma]\ge 0$.

To make the prefix end at one, set $b_u=0$ throughout the tested stencils except at the private outward site $2j_*$. Set that residual to zero for $m=3$ and two for $m=6$. Then $g_*=s-1$ and all other $G(\sigma_j)$ are zero. Take $a_j=m-1$ at the five other rows. This fixes 19 current residuals and five earlier residuals. The 19 sites are the origin, six outward axial sites and twelve two-axis sites. The choices therefore have probability $m^{-24}$. On this event the conditional contribution is $1/(3m)$. Integrating over $\Gamma$ yields
\[
 \mathbb E[r(S_0(2))\mathbf 1_E]\ge\frac1{3m^{25}}.
\]
In particular $E$ has positive probability. Since $E$ belongs to the coarse history, the tower property gives
\[
 \mathbb E[D_0^{\,\mathrm{mean}}(2)\mid E]
 =\frac{\mathbb E[r(S_0(2))\mathbf 1_E]}{m\,\mathbb P(E)}
 \ \ge\ \frac1{3m^{26}}.
\]
There is consequently a positive-probability coarse history attaining at least this lower bound on a finite torus. Conditioning on the entire coarse history rather than on the six local bin events alone cannot erase the uniform bound, by this averaging identity.

## 6. Verdict and limits

| Scope | Q4a | Q4b and uniform ME |
| --- | --- | --- |
| $m=3,6$ | Exact one-step identity under initial H-DITHER | The conditioned dither fails after the first update. The second-update defect gives $\varepsilon_2\ge1/(3m^{26})$ on the declared preparation class. |
| Fixed $m=2^k\ge2$ | Exact phase formula and sharp class bound $\varepsilon_1=1/(3m^7)$ in the unwrapped six-distinct-neighbour model on the preparation class used above | The conditioned dither fails after the first update. The first-step bound already obstructs uniform vanishing at this fixed $m$. |
| Real linear comparison | Exact for any residual law | Its corrected conditional mean residual is zero at every step, by the microscopic linear recurrence. |

**ME-NEGATIVE-SCOPED** for R-MEAN at each approved fixed $m$ on the full declared coarse preparation class under H-ARCH and the initial H-DITHER used here. The positive lower bounds are independent of $\ell$ and occur before $K=\lceil\ell\sqrt3\rceil$. The corresponding first- and second-update obstructions also hold for finite $R_q$ whenever the stated full-support no-wrap conditions apply. A bound along fixed-$q$ families confined to a no-wrap window throughout growing horizons would need its own admissibility argument. The one-step positive identity for $m=3,6$ is retained at that scope. The evidence yields no exclusion for physically sourced narrower preparations, other readouts, bin-margin classes or laws that condition on less information. It supplies no physical reason to adopt H-DITHER, H-ARCH or R-MEAN. The linear comparator shows that the residual measure can return zero under history conditioning, through its pathwise law. Q4c and the existing site and block results retain their prior evidence.

## 7. Independent-review checklist

- Check the common conditioning of all three time slices, the six-neighbour phase factor and the sign of $r$.
- Check that the marked coarse pair is in the stated smooth-reference class, with fixed amplitude, no rounding ties and independent initial residuals.
- Check the two geometries of the marks, uniqueness of the private outward site, the five forced rows, and the exceptional row's prefix average before conditioning on the observed history.
- Check the 19-site count, the $m^{-24}$ cylinder probability, the tower-property use of $E$ and the conversion to coarse units. Check that the two-update finite-$q$ window is sufficient for the whole initial support.
- Check that the verdict concerns the declared uniform class and fixed $m$, and keeps the physical source gaps and prior accepted findings at their respective scopes.

The exact earlier plan, result and review support the readout, controls and stopped prior reading. The integer dynamics and finite-alphabet lift are cited at the pinned corpus source. The owner record supplies authority for this supplement. The new statements here are paper derivations for independent review.
