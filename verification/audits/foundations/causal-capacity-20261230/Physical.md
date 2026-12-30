# B. What limits a reusable recorder?

**Goal link.** For #2136 B, test a proposed physical origin of finite capacity without a quantum postulate. The #1602 timing example varies both precision and storage. Hold the reading error allowance, duration and excitation energy fixed instead. Count messages available under one common decoder in one reading. Ask for a bound uniform over apparatus sizes. The observer in Main §1.2 can be finite in every individual test.

## B1. Fixed energy and reuse leave a loophole

**Verdict.** Arbitrarily large finite alphabets survive uniform read faults in a classical local model. The missing resource is access to distinct low-cost modes.

Use three adjacent registers on a directed triangle. Each has N parallel binary channels. Register values rotate one step per tick. Prepare a single active channel i at the source and blanks elsewhere. Each cycle has three steps.

1. The memory holds the pulse. Read three copies of each logical bit. At most one sensor output per triple may be wrong on each reading. Majority voting always recovers the full word, hence i.
2. The pulse activates output channel i. The memory is blank.
3. The source holds the pulse again. The actuator and memory are blank.

The logical pulse costs one unit including all three rails. Blank channels cost zero. The permutation conserves excitation energy exactly, with no fresh input during reuse. The label can be chosen anew by replacing the pulse at the source. Replaying a fixed input does not produce a fresh independent signal. The actuator carries the stored pulse directly. The sensors test readable storage and do not drive the actuator.

This model charges no idle equipment, addressing, fault generation or voting cost. It allows arbitrarily many channels to share the same footprint and slot time. Its robustness concerns sensor faults only. Each N gives a separate finite circuit, including its output. The counterexample isolates what a physical exclusion must charge or constrain. It makes no claim about packing such hardware into real matter.

**Lean.** In `Physical.lean`, restrict the common channel indices to the first N. All higher bits remain blank. `reuse` and `distinct` prove cyclic readout and label separation. `conserve`, `pulseBudget` and `unitFamily` verify the logical excitation account for arbitrary prefixes and times. `cap_iff` proves a uniform bound on lists of distinct affordable pulse labels exactly when all labels costing at most B lie below some finite index. With cost i+1 for channel i starting at zero, `sharp` gives exactly B pulse labels, excluding blank.

## B2. A sharp threshold with continuous modes

**Verdict (paper proof).** In a quadratic classical storage model even infinitely many modes of bounded price can coexist with finite capacity at one fixed accuracy. The threshold depends on their price relative to noise.

Let allowed real signals satisfy $\sum_i w_i x_i^2\le E$ with $E>0$ and $w_i\ge w_0^*>0$. Assume all such signals can be prepared. One reading adds arbitrary error of $\ell^2$ norm at most $\delta>0$. A finite code admits a common error-free decoder precisely when all pair distances exceed $2\delta$. Otherwise a midpoint is ambiguous. For disjoint balls use nearest codeword. This assumes unrestricted decoding. The supremum of finite code sizes is finite exactly when

$$
\liminf_{i\to\infty} w_i > \frac{E}{2\delta^2}.
$$

**Unbounded side, including equality.** Write $W=E/(2\delta^2)$. For any $k\ge2$, select k modes with weights below $c$, where $W<c<Wk/(k-1)$. This is possible whenever the lower limit is at most W. On these modes use the k words

$$
x_j=a(e_j-\mathbf{1}/k),\qquad 2\delta^2<a^2\le E/[c(1-1/k)].
$$

Each has energy at most E. Each squared separation is $2a^2>4\delta^2$. The interval is nonempty even for weights approaching W strictly from above. This gives arbitrarily large finite codes. No single decoder for infinitely many messages is needed. A three-register rotation also transports these words with fixed total signal energy and no accumulation of sensor errors.

**Bounded side.** Beyond the first d modes choose a uniform lower price $c>W$. Every tail has squared norm at most $r=E/c<2\delta^2$. Set $g=2\delta^2-r>0$. Partition the head cube $[-\sqrt{E/w_0^*},\sqrt{E/w_0^*}]^d$ into M cells of squared diameter at most g. For $d>0$ one can take $M=\lceil 2\sqrt{dE/(w_0^*g)}\rceil^d$ by equal subdivisions. For $d=0$ take $M=1$.

In any one cell the tails y and z of distinct words satisfy $\|y-z\|^2>4\delta^2-g=2r+g$, so $2\langle y,z\rangle<-g$. For m words in the cell,

$$
0\le\left\|\sum_j y_j\right\|^2\le mr-\frac{m(m-1)}{2}g.
$$

Thus the entire code has at most $M(1+\lfloor 2r/g\rfloor)$ words. The finiteness threshold is sharp. This numerical ceiling need not be attained.

**Lean boundary.** `tailCap` checks the scalar counting implication for natural units, and `simplexSlack` checks the strict price margin in natural units. The Hilbert-space argument, real inequalities and physical modeling are paper only.

## B3. Pressure tests

1. **Discard exact degeneracy.** Taking $w_i=W+1/(i+1)$ leaves the count unbounded. Testing individual orthogonal pulses alone misses the equality case. The common offset in the simplex code is essential to this construction.
2. **Vary accuracy.** At one fixed E, finiteness for every positive error radius is equivalent in this model to $w_i\to\infty$. Each radius may have its own bound. Even one continuous coordinate defeats a bound uniform as the radius shrinks.
3. **Charge the device.** If each installed channel costs at least $b>0$ in addition to the unit pulse, a total budget $B\ge1$ permits at most $\lfloor(B-1)/b\rfloor$ channels in B1. This is a sufficient assumption. A universal lower cost, restriction on the mode spectrum, clock limit or gravitational backreaction relation has yet to be derived. Storage damage, internal error correction and the cost of decoding would need explicit dynamics.

**Classification.** B1 extends the geometry control to a reusable energy-accounted toy circuit. B2 supplies a conditional selection test for this signal model. Neither result establishes the physical spectrum or a fundamental information density. No part of the argument assumes a global finite state space.
