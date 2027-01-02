# What portion of Maxwell propagation can the scalar rules supply?

## Decision

The rounded rule carries an exact **one-direction family of source-free lattice Maxwell fields** after a specific local decoding. Two bits share each moving plane. The choice of electric vectors is supplied by the decoder. The same data also admit a longitudinal wave. This is a conditional representation, with no evidence that the dynamics selects electromagnetism.

There is a sharp limitation. **A fixed finite-valued readout cannot give this exact Maxwell evolution indefinitely for a signal localized even along one coordinate axis.** The result covers both microscopic rules, nonlinear readouts and restricted preparations containing a distinguishable pair of this kind. For an independent uniform eight-value exterior, a related obstruction applies even to expectation values under finite preparations. The positive example extends infinitely along each coordinate axis in the sense of its projected support.

## Target and assumptions

Use the normalized second-order observer wave in papers/SM.md §§4.1–4.4 as the dispersion target. Test the following particular real, source-free lattice Maxwell equations. They require no free fit to a travel distance. Their physical identification is hypothetical. The SM hypotheses on projected closure, internal components and gauge structure do not establish this identification.

In lattice units write $D_i^+=T_i-I$, $D_i^-=I-T_i^{-1}$ for forward and backward differences with $T_i h(r)=h(r+e_i)$. Write $C^\pm=D^\pm\times$, $\Delta=D^-\cdot D^+$. Use a staggered time convention with

$$
B_{t+1}-B_t=-C^+E_t,\qquad
3(E_{t+1}-E_t)=C^- B_{t+1},\qquad
D^-\cdot E_t=D^+\cdot B_t=0 .
$$

Each divergence is constant in time by commutation of the differences, so it must be zero initially. Since $C^- C^+ h=D^+(D^-\cdot h)-\Delta h$ and likewise with signs exchanged, each component $h$ obeys

$$
h_{t+1}+h_{t-1}=2h_t+\Delta h_t/3=\tfrac13\sum_{\rm nn} h_t .
$$

Thus $\cos\omega=(\cos k_x+\cos k_y+\cos k_z)/3$, with small-wavevector speed $1/\sqrt3$ per tick. At a nonzero wavevector with simple temporal roots, either frequency branch has two independent complex electric amplitudes in the kernel of one nonzero divergence row. Faraday's equation determines the magnetic amplitude uniquely, and the curl identity gives the other equation. Repeated temporal roots are excluded from that count. The same scalar dispersion also admits longitudinal vectors when the constraints are dropped.

## Exact diagonal code in the rounded rule

Write $n=(1,1,1)$ and $u=n\cdot r-t$. Take any sequence $f:\mathbb Z\to\{0,1,2,3\}$. Use $q=8$ and representatives 0 through 7. Let $s_t$ cycle through $(1,1,-1,-1)$ and take the initial two slices from

$$
x_t(r)=2+s_t G(r)+ f(u).
$$

Here $G$ is a translation or coordinate permutation of either $F$ or $F(x,-y,z)$ from the initial mirror study. To specify the test fully, with $c=(1,0,-1,0)$ and periodic coordinates,

$$
F(x,y,z)=(-1)^y[(x+y)\bmod 2=1]c_z+
(-1)^z[y+z=1\bmod 4]c_x+
(-1)^x[z+x=3\bmod 4]c_y .
$$

The template has magnitude at most two and zero neighbour sum. Every raw value stays in range. The six-neighbour sum is $12+3f(u+1)+3f(u-1)$. Rounding after division by three is exact, and subtracting the previous slice gives precisely the proposed next slice. This proves propagation for every profile and every time. The selected additive rule instead requires $2(f(u+1)+f(u-1))=0\bmod8$ everywhere for this same history.

**Local readout.** At each site use the 16 offsets $(a,b,-a-b)$ for $0\le a,b<4$. On these sites $f$ is fixed and the minimum and maximum of $G$ sum to zero, checked on the complete period cell below. Thus half the sum of the raw minimum and maximum, minus two, recovers $f(u)$ without a clock. To read an orientation as well, subtract the recovered symbols and two on a local four-by-four-by-four block. The residual specifies the template and its coordinate permutation uniquely up to the time sign absorbed in a translation by $(2,2,2)$. This is a finite calculation on raw data. Its implementation as matter in the lattice is open.

Let $p=(1,-1,0)$, $q_0=(0,1,-1)$ and write $f(u)=a(u)+2b(u)$ for two arbitrary binary streams. In the recovered orientation use

$$
e(u)=a(u)p+b(u)q_0,\qquad E_t(r)=e(u),\qquad B_t(r)=n\times e(u+1).
$$

Permute the electric vectors with the template. The magnetic vector transforms as an axial vector under the same coordinate permutation by the cross product. This gives covariance under the cubic subgroup fixing $n$ **when the medium is transformed too**. It uses an orientation carried by the preparation. The two base mirror templates use the same table.

**Verification.** Along each forward spatial difference $u$ increases by one. Both divergences vanish by transversality. The magnetic increment is $n\times(e(u)-e(u+1))$, as required. The backward curl of $B_{t+1}$ is $n\times[n\times(e(u)-e(u-1))]=3(e(u-1)-e(u))$. Thus the full first-order equations hold. At fixed $u$ the vectors do not rotate with distance. This is a right-moving code for a single normal, with an initially encoded train.

**Where the vector physics enters.** Every transverse four-entry table would work. A linear map of the scalar symbol alone has only one variable output direction. The chosen nonlinear table can even introduce spectral components. For the period-four profile $(1,2,1,0)$ the alternating sum of the symbols vanishes while that of the decoded electric vectors is $2p-q_0$. Conversely, $E=n f(u)$ satisfies the same component wave but fails electric Gauss for every nonconstant $f$. The microscopic rule supplies transport. These readings give no selection of a transverse constraint, independent linear polarizations at one microscopic frequency or a physical coupling to charges.

**Gauge freedom.** On the infinite lattice take a discrete antiderivative $P(u+1)-P(u)=e(u)$ and put $A_t=P(u)$. Then $E_t=A_{t-1}-A_t-D^+\phi_t$ with $\phi_t=0$, and $B_t=C^+A_{t-1}$. The replacements $A_t\mapsto A_t+D^+\chi_t$, $\phi_t\mapsto\phi_t+\chi_{t-1}-\chi_t$ leave the readings fixed. This is a redundancy of auxiliary potentials. The antiderivative can be nonlocal or nonperiodic. No microscopic gauge transformation or dynamical gauge field follows.

## An obstruction for finite-valued local signals

Compare two proposed fields with a component difference $d$ nonzero somewhere on slices $-1,0$ and supported there between two finite planes perpendicular to **one coordinate axis**, say $z$. Arbitrary transverse extent is allowed. Assume exact component wave evolution forward on the infinite lattice, or with $z$ infinite and the transverse directions periodic.

Let $W$ count the integer layers of the smallest enclosing slab for those two slices. For a pair of consecutive slices, if the newer slice reaches the upper face at $r$ with value $v\ne0$, the wave equation at $r+e_z$ gives $v/3$ on the next slice. All other contributions are zero. Nothing can extend farther. Induction forces the values $v/3^m$ at $r+m e_z$ after $m$ ticks. The lower face gives the same conclusion in the opposite direction.

If neither face is reached by the newer slice, then the next pair either has a newer value at a face or its slab shrinks. More precisely, up to the first face contact each previous slice strictly contains the newer slice in axial extent, and each contact-free step to another contact-free pair shrinks the width by at least two. A pair cannot disappear because the recurrence determines the past. If the newer slice is zero, the next is the negative of the older one. Hence some contact must occur. A conservative bound is $W$ steps, allowing the zero slice.

Consequently the differences must take infinitely many distinct nonzero values. If there are at most $M$ distinct nonzero component differences, exact evolution through tick $W+M$ is impossible. The proof uses the specific nonunit front coefficient and a fixed finite set of readout levels. It permits arbitrary nonlinear processing with a bounded, finite-alphabet input window and fixed calibration, including a finite set of phases. A finite spatial edit observed locally gives precisely the slab condition. So does a finite axial pulse compared with its blank background, if that pulse changes the readings. For an all-state local decoder, constancy on all finite edits forces constancy across arbitrary inputs by copying the decoder's finite input patch.

This excludes an exact localized extension of the diagonal code under these conditions. A single infinite diagonal sheet evades the proof because its projection onto each coordinate axis is unbounded. A finite torus, continuously rescaled readings, approximate equations, material sources and other stencils require separate tests.

### A restriction even after averaging

Suppose each fixed-time reading depends on finitely many initial variables, the unprepared variables are independent uniform $q$-ary symbols and preparations are mixtures of finitely many finite edits with fixed probabilities. The edits may be deterministic functions of a finite initial patch. Assume a common finite set of real output levels. If $3$ does not divide $q$, two expectation fields differing in an initial slab as above cannot both obey the exact equations indefinitely.

Indeed every component expectation is a sum of fixed real generators (level times mixture weight) with coefficients in $\mathbb Z[1/q]$, by finite-cone counting. Include both preparations' generators. Choose a basis for their finite-dimensional rational span and clear their finitely many rational coordinate denominators by a single integer $L$. Each coordinate of every expectation difference then belongs to $L^{-1}\mathbb Z[1/q]$. A nonzero rational coordinate divided by $3^m$ eventually leaves that set, contradicting the forced ray. This argument includes $q=8$ and arbitrary real levels. It gives no such exclusion for $3\mid q$, unrestricted correlated ensembles, changing conditional normalizations or continuum limits. It concerns exact mean propagation, not the general projected dynamics with memory in SM §4.1.

## Reproduction

Run `python3 -I -B em.py` with NumPy. The integer replay enumerates both templates, six coordinate permutations and 64 translations, giving 768 distinct blocks. It checks the midrange property on all four layer classes and the phase relation. On the four-torus all 256 four-symbol period-four profiles, both templates, six permutations and four time phases give 12,288 exact rounded update and Maxwell checks. Replacing the update by the selected additive rule fails to produce the prescribed next slice in 11,520 cases. The longitudinal control fails Gauss in 252 of 256 profiles. These are exhaustive checks of these finite controls. The statements for arbitrary profiles and the two obstructions follow by the arguments above.
