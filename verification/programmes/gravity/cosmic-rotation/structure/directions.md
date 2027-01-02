# Which slab orientations allow transmission?

## Result

For the exact normalized component wave on the infinite cubic lattice, a difference taking finitely many real values and initially confined between two parallel planes can propagate out of its slab **only for a body-diagonal normal**. There the propagating part must be constant across each layer. The plane may have any real normal, including one with irrational coordinate ratios. This is a restriction on the difference of two solutions, with slab confinement at two successive ticks. It does not cover every plane wave or every finite simulation.

An exact family of such finite-level localized Maxwell pulses covering a continuum of directions is impossible for this stencil. Even a compact three-dimensional pulse in one direction would also be slab-localized along a coordinate axis and is excluded. Infinite diagonal sheets evade that argument.

## Proof

Let $d$ obey $d_{t+1}+d_{t-1}=\sum_{\rm nn}d_t/3$. By sign changes, rescaling and relabeling, use layer coordinate $s=x+b y+c z$ with $1\ge b\ge c\ge0$. For $b=c=1$ use the [diagonal classification](diagonal.md). In the Maxwell case its plane-uniform part separately obeys the divergence equations because the averaging operator $A$ there commutes with translations. The two normal field components must be constant between layers and hence zero, using the finite slab support at every finite time. For reflected diagonals one must also transform the oriented difference stencils when making this particular transversality statement.

**Front selection.** For any nonzero such wave fix $0<\epsilon<1$. At some forward step the newer slice has a nonzero point within $\epsilon$ of one end of the smallest closed interval enclosing the $s$ coordinates of the current pair. Indeed each finite-time pair lies within a bounded interval by locality. If two successive pairs both miss such contact, each interval's ends are determined by its older slice. Therefore the second interval shrinks by at least $\epsilon$ at both ends relative to the first. Two zero slices are impossible by reversibility. A zero newer slice is followed by the negative of the older one. This works for suprema and infima that are not attained.

**One largest projection.** If $b<1$ take $0<\epsilon<1-b$. At a selected upper point $r$ the value at $r+e_x$ on the next slice is exactly $d_t(r)/3$. Every other contributing location was beyond the upper end. The end can advance by at most one, so the new point is again within $\epsilon$ of the end. Iteration forces infinitely many values. The lower end works with the opposite shift. Thus even a nonzero difference is impossible.

**Two largest projections.** Let $b=1>c$. Write $T$ for translation through $e_x-e_y$ within a layer and consider $h=(I+T)d$, a finite-valued wave with the same initial slab bound. If $h$ is nonzero choose an end strip as above with $\epsilon<1-c$. The whole line parallel to $e_x-e_y$ through the selected point lies in this strip. Moving the line outward by one $x$ step each tick, its values after $m$ ticks are

$$
3^{-m}(I+T^{\pm1})^m v ,
$$

where $v$ is the nonzero initial line of $h$ at contact. Only the two extremal neighbours contribute, by the same support estimate. The supremum is bounded by $(2/3)^m\|v\|_\infty$. Since $h$ takes finitely many values, the line eventually vanishes. This is impossible. Write $v=(I+T)w$ for the bounded line of $d$. Vanishing would give $(I+T)^{m+1}w=0$ since $T$ is invertible. Multiplying the sequence by $(-1)^j$ at line index $j$ makes its ordinary difference of order $m+1$ zero. A bounded polynomial sequence is constant, so already $(I+T)w=0$.

Hence $h=0$. The contributions from the four $x,y$ neighbours cancel, leaving only the $z$ pair divided by three. If $c>0$, apply front selection with $\epsilon<c$ and advance by $e_z$ or its negative. The reduced recurrence advances the end by at most $c$ and again forces successive divisions by three. Thus $d=0$. If $c=0$ the residual equation acts entirely within each layer, so nothing leaves the initial slab. Nonzero trapped differences really exist for the scalar equation, for instance an alternating sign along $x$ times $\cos(\pi z/2)\cos(\pi t/2)$ on $x+y=0$, zero elsewhere.

This exhausts the orientations. The [diagonal code](em.md#exact-diagonal-code-in-the-rounded-rule) with a single nonblank plane shows attainability along $(1,1,1)$. The classification requires finite levels and exact closure. The [error bound](accuracy.md) quantifies one departure from exactness on a coordinate axis.
