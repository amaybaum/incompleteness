# Which geometry can conceal the remote influence?

An extra conditional result after comparing the three first attempts. It uses the contour mechanism in [the construction](CONSTRUCTION.md) as a candidate physical architecture. It removes its assumed Euclidean sphere, angular distribution, dimension and rotational symmetry from the selection calculation. It keeps substantive kinematic and access hypotheses.

## 1. Physical requirements before the mathematics

* Commands specify a closed excursion in a finite real displacement space V of dimension $d\ge2$. Reversing a leg takes the same time and scaling it scales the time. Let that duration be $\tau(v)>0$ off zero, continuous, even and homogeneous for positive scalars. Put $\tau(0)=0$. No triangle inequality is needed for the exact result. A random phase uniform in elapsed time supplies the current velocity $h=v/\tau(v)$, on the shell $S=\{\tau=1\}$. Require all out-and-back legs and triangular excursions, including both traversals. They can be finite separate preparation commands.
* The incoming field adds to one fresh independent impact U. The impact has the same speed standard, $U\in S$ almost surely. Its distribution is unknown and **common to the different analyzers**. More weakly allow $\tau(U)\le1$ for an upper dimension bound. It does not depend on source, leg or choice. There is just one irreversible comparison before the live fields can be read. No external bias can be added.
* An analyzer can compare any linear projection of the sum to zero. For each real nonzero covector f, take the bit $B=-\operatorname{sgn} f(h+U)$ with sign of zero fixed to +1. Both f and −f are physical commands, including their treatment of ties. A covector is a linear meter scale, requiring no chosen angle or state-space metric.
* The same response kernel is used irrespective of the contour that supplied h. A sender's choice of closed path must leave the receiver's bit distribution unchanged at each fixed f. This is a **hypothesis tested by varying the sender**. It compares these specific physical commands. In the proposed world the additional requirements on *all* records matter too.

Real superposition of displacements at the comparator, free choice of meter weights and sampling proportional to time are physical inputs. The result makes no assertion that a finite alphabet or the published update supplies them. Finite or sparse command menus need independent justification.

## 2. Exact selection proof

Let $M(f)=\max_{h\in S} f(h)>0$. The shell is a continuous radial image of a sphere in auxiliary coordinates and is compact, connected and centrally symmetric. Thus all projections from −M to M occur. For fixed f write $K(h)=P(B=+1|h)$. No-signalling makes the average of K on every contour a constant k. The function

$$g(v)=\tau(v)[K(v/\tau(v))-k],\qquad g(0)=0$$

is odd by a two-leg return. A triangle with edges $v,w,-v-w$ gives additivity. Positive homogeneity then gives a linear functional. On the kernel of f the comparator has the same law at opposite velocities, so g vanishes there and is proportional to f. Thus $P(f(U)<-t)$ is affine in $t\in[-M,M]$.

There is no atom at the bottom −M because the strict distribution function there is zero and agrees continuously with its interior affine limit. Testing the actual reversed covector excludes an atom at +M. Hence the projected impact is uniform on $[-M,M]$. This proves sharpness at the extremes as well as

$$E[B|h,f]=-f(h)/M(f),\qquad M(f)^2=3\,E[f(U)^2].$$

The second identity determines the geometry. In any linear coordinates write $Q=3E[UU^\top]$. It is positive definite because every nonzero f has positive support width. The support function of the closed convex hull of S equals that of the ellipsoid $x^\top Q^{-1}x\le1$, hence the hull is this ellipsoid. Each exposed point of that ellipsoid must be in S since a linear maximum is attained there. A radial shell has exactly one point per ray. Consequently

$$\tau(x)^2=x^\top Q^{-1}x,\qquad E[\tau(U)^2]=\operatorname{tr}(Q^{-1}Q/3)=d/3.$$

**Unit-speed impacts therefore force exactly three dimensions.** Bounded impacts alone force $d\le3$. A projected uniform three-dimensional sphere on a two-dimensional disk illustrates the slack with variable radii. The one-dimensional case lacks intermediate projections and was excluded at the outset.

In the derived orthonormal coordinates, all one-dimensional projections match those of the uniform two-sphere in dimension three. Uniqueness of characteristic functions gives equality of the laws. Conversely a uniform unit sphere in three dimensions has these band probabilities and the velocity average around each closed contour vanishes. The construction proves the rest of the operational protection for its specified apparatus. This gives an explicit model within the class.

For a binary excursion with directions ±a the sign A is fair and $h=Aa$. Writing b for the unit direction representing the calibrated f, $E[AB]=-a\cdot b$. The CHSH bound now follows by adding two norms and using $|b_0+b_1|^2+|b_0-b_1|^2=4$. Orthogonal b's and aligned bisectors attain $2\sqrt{2}$. This includes the single-partner target at the axes in the construction. The four correlations alone could never force the continuous contour and meter premises.

## 3. Robust exclusion with finite tolerance

Here assume a norm duration and no projection ties, in addition to the same unit-speed impact and common comparator. Let δ bound TV between a contour and its reverse for every receiver bit and every triangle or segment. Normalize f by M, choose b with f(b)=1, and choose h with $s=f(h)\in[0,1]$. Use edges $h,-sb,sb-h$. Their perimeter is at most $2(1+s)$. In the difference of the two traversals the last, transverse contribution is zero. The second contributes s before normalization, and the first contributes $-P(|f(U)|\le s)$. Thus

$$|P(|f(U)|\le s)-s|\le2(1+s)\delta.$$

Integrating against $2s$ gives $|3E[f(U)^2]-1|\le10\delta$. Undo the normalization. With $a=10\delta<1$, the ellipsoid of Q lies between the norm balls scaled by $\sqrt{1-a}$ and $\sqrt{1+a}$ by the support-function bounds. Therefore

$$\frac1{1+a}\le E[U^\top Q^{-1}U]=d/3\le\frac1{1-a}.$$

**A uniform reversal difference below 1/40 forces d=3** under these extra assumptions. This is a sufficient tolerance, with no claim of optimality. [Review controls](BOUNDARIES.md) remove the no-ties condition under actual comparator reversals and exhibit the failure of this uniform implication on irregular nonconvex shells. A finite list of tested axes cannot certify the uniform premise by itself.

## 4. Two controls that break selection

* **Only segments.** The smaller-radius example in the construction changes both the menu and the speed. To isolate the menu, keep the unit sphere, allow all meters, and take the common impact uniform in area on the opposite caps $U_1^2+U_2^2\le1/16$. Inversion symmetry and absence of projection atoms keep every segment and fallback fair. The axes 1 and 2 have impact magnitude at most 1/4 in projection. With segments along their sum and difference, normalized, the signal dominates either projection. The four products are (−1,−1,−1,+1). An equilateral excursion with projections (1,−1/2,−1/2) on axis 1 gives mean +1/3, exposing the change.
* **Only separate blocks.** Take the maximum of two three-dimensional Euclidean norms on six coordinates, with two independent uniform unit spheres as the single impact vector. Permit projections inside either block, including all rotations there, but no linear combinations across blocks. Every available projection is uniform on its full range. All contours are therefore protected and each block gives sharp tests. Yet take sender directions $(z,z),(z,-z)$ and read z in the first or second block. Products have means $(-1,-1,-1,1)$. Full joint no-signalling of the ports survives by the same disjoint matching argument. Adding the summed meter with f the average of the two z projections exposes the defect. Its impact has a triangular distribution on $[-1,1]$, with second moment $1/6$, violating the selected law. Two blockwise tests on the same live sample would also change the apparatus.

This illustrates why complete **access to alternative meter settings** can constrain what the hidden dynamics may do while access to a second **simultaneous record** can destroy the protection. These requirements act in opposite ways. The unproved physical bottleneck is to justify that particular division of capabilities.
