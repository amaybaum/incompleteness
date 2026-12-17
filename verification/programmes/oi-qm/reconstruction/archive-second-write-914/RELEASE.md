# The later record · A witness and an exact release test

F1-A · Analytical argument for the [fixed apparatus](SCOPE.md). These statements concern records at specified sites and times. They do not install a downstream operation. The test below treats the full release equation, including the return from the delay line.

## 1. Reduce the views without discarding a usable key

In the bipartition with $S$ of colour zero, colour plus tick modulo two is preserved backwards through every operand. The sector containing $x,y$ has exactly one initial coordinate per site. Under the product law the opposite sector is independent of the **whole** relevant sector. It cannot serve as a key. The five possible labels require five disjoint nonempty sets of relevant-slot values for exact decoding. Thus that slot must be a permutation of the label alone. Conversely this suffices. At the archive the relevant slot at ticks 4 and 6 is the lag carrying the preceding current.

A lag first enters its own current by subtraction one tick later. Along a unique shortest path a first influence passes through successive translations and permutations, since no other entering operand has yet been reached. For fixed surroundings the destination current is a permutation of that input. With all relevant stock fixed, the first current records at both recipients are permutations of $x$ at tick 3. The later signal cannot arrive at $F$ before tick 7 or $H$ before tick 9. This also checks conditional ignorance of the full earlier prefixes. The signals have full independent support. The test does not allow selecting attempts.

Write $g(u)=u^3$ over $\mathbb F_5$. This is a multiplicative involution, including at zero. Subscripts on a whole site name denote time.

## 2. A homogeneous calibration proves U

Fix the twelve signal-sector stock positions at zero. The fourteen other positions can be arbitrary constants or independent uniform symbols by §1. Put $t=g(x)$. Then $g(t)=x$. The initially undisturbed arms carry scalar multiples of $x$ on even cuts and of $t$ on odd cuts until contact with the later signal. The following identities hold on the entire input support, including $x=0$.

At tick 1 the two near sites $h1,f1$ carry $t$ and $H_1=F_1=0$. At tick 2 the two outer arm sites $h2,f2$ carry $x$, the relay is zero and $S_2=g(2t)-x=2x$. At tick 3 the near sites carry $g(3x)-t=t$ and $H_3=F_3=t$. At tick 4,

$$
 S_4=g(2t)-2x=x,\quad (h2)_4=(f2)_4=g(2t)-x=2x,\quad R_4=g(2t)=3x,\quad (d1)_4=x .
$$

At tick 5 the near sites again carry $g(3x)-t=t$. The archive and actuator now differ by the input from the delay line.

$$
 H_5=g(2x+3x)-t=-t,\qquad F_5=g(2x+3x+x)-t=0 .
$$

Their neighbours at tick 6 give

$$
 (h2)_6=g(t-t)-2x=-2x,\quad (f2)_6=g(t)-2x=-x,\quad R_6=g(-t)-3x=x .
$$

Meanwhile $(d2)_3=0$ and $(d3)_4=-g(y)$ by first propagation from $Y_1=-y$. The delay therefore delivers

$$
 (d2)_5=g(x-g(y)),\qquad (d1)_6=g(g(x-g(y)))-x=-g(y).
$$

Thus

$$
 F_7=g(-x+x-g(y))-0=-y,\qquad H_7=g(-2x+x)-(-t)=0 .
$$

This proves U. The interacting old contribution cancels in the actuator input. The archive keeps $x$ through tick 6 but its local record disappears at 7 because the return and subtraction coincide there. This last statement concerns this calibration only. A failure of H on this preparation cannot establish that H or J is impossible.

## 3. The unrestricted release equation

Now use arbitrary fixed stock. Define

$$
 B=F_5,\quad A=(f2)_6+R_6,\quad D=(d2)_3,\quad e=(d1)_4,\quad \eta=(d3)_4.
$$

The first-arrival check makes $e$ a permutation of $x$ and $\eta$ a permutation of $y$. $D$ precedes both influences. $A,B$ can depend on $x$ but precede $y$. Applying the recurrence at $d2,d1,F$ gives

$$
 F_7=g\big(A+g(B-D+g(e+\eta))-e\big)-B .
$$

In particular, the sufficient condition in the [design reassessment, R8](https://github.com/amaybaum/incompleteness/blob/6ccc29b2e4246a2e287dfcd3ee8fdd7a616e05ec/research/h5-review-handoff/claude/reviews/REVIEW-F1-r2-measurement-resources-design.md#L1) follows from involution. The next argument locates precisely where a stronger necessity claim would need more information.

**Criterion.** The output is a permutation of $y$ independent of $x$ exactly when there exists a field element $k$ such that

- $A=k$ for all $x$,
- $B=D$ whenever $e\ne k$.

The equation places no additional condition on $B$ at the unique label with $e=k$. This is freedom in the equation. The physical recurrence may constrain that value.

**Proof.** Use $e$ in place of $x$ and $u=\eta$ in place of $y$. Let $T_v$ add $v$ and $Q_v=gT_vg$ be its conjugate, with maps composed from right to left. Set $b=B-D$. As a permutation of $u$ the output shifted by $D$ is

$$
 W_e=T_{-b} Q_{A-e} T_b\,g T_e .
$$

If all $W_e$ equal $W$, fix any one $u$. Exactly one $k$ satisfies $W(u)=g(k+u)$. At $e=k$ the conjugated translation before $g T_k$ has a fixed point. A nonidentity translation and its conjugates have none. Hence $A(k)=k$ and $W=gT_k$ as maps. For every $e$ it follows that

$$
 T_{-b} Q_{A-e} T_b=Q_{k-e}.
$$

For $e\ne k$ the right hand side generates the order-five group of the $Q_v$, so $T_b$ normalizes this group. If $b\ne0$ then conjugation by $T_b$ has order dividing five. Its order also divides four, the order of the automorphism group of a cyclic group of order five. Hence $T_b$ commutes with all $Q_v$. Every permutation commuting with the five-cycle $T_b$ is a translation, since its value at zero determines all values by repeated addition of $b$. This would make all $Q_v$ translations. Then $g$ normalizes translations and $g(z+1)-g(z)$ is constant, forcing $g$ affine on the prime field. The cube fixes zero and one but sends two to three. Contradiction. Thus $b=0$ and $A=k$. At $e=k$ the fixed-point step already gave $A=k$.

Conversely, these conditions give $W_e=gT_k$ for every $e$, since $Q_0$ is the identity even when conjugated. Thus $F_7=g(k+\eta)-D$ is the required permutation. The proof uses a nonaffine involution on this prime alphabet and the full independent ranges. It does not assume linear propagation, an arbitrary programmable relay, or a restriction to decoders of any particular form.
