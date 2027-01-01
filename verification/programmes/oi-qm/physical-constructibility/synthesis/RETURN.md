# What a copied bit costs when signals can return

## Experiment with one physical use

Take the [same source, launch and two tests](../PROTOCOL.md). A graph is an installed, finite, undirected collection of ordinary binary vertices, with no switches or directed couplings. A site at graph distance d needs at least d ticks to have an effect. The apparatus does not choose its edges. Initial data and readiness are supplied independently. The graph is not assumed embeddable in the one-dimensional cycle. The **literal ring** has no sites for installing this extra hardware. The comparison is with the announced fixed-graph extension.

Each box in the diagram has a second, parallel path with the same neighbours at its entrance. Each path has eight vertices. An arrow denotes signal flow before a return. Every edge itself works both ways. All downstream inputs use only the first of the two upstream paths.

~~~text
                   A₁   →   A₂ … A₈       one tick of delay from 8
                   ↑     \
   ring at 8 ──────┘      \       B₃ at 6 holds X       C₁ at 7 holds X xor Y
                           B₁ → B₂ → B₃ … B₈     ───→  paired C paths
   ring at 9 ─────────────/      ↑                  \
                          B₂ at 6 holds Y           └→ paired H paths
                                                           ↑
                      supplied late command ───→ vertex J ──┘
~~~

The drivers of A are site 8. Those of B are site 9 and A₁. Those of C are B₃ and B₂. Those of H are J and a **fixed** subset of B₃ and B₂. Use menu 0 for neither, 1 for B₃, 2 for B₂, 3 for both. These are four separately wired layouts, never a selection after learning J. There are 12 + 64 + 1 = **77 vertices** with 154 binary slots, 80, 82, 82 or 84 edges, maximum degrees 4, 6, 6 or 6. Hardware stays connected. Treat the common tick and the assignment of launch and sampling times as given. A physical timing mark can be added at separate cost as in [the repeated instrument](../receiver/WAVES.md). There is no automatic timed latch or autonomous fresh choice source here.

At cut T = 6 retain the entire equipment. Let U and V be the currents at B₃ and B₂. A legitimate query requires the current of J to be zero at this cut. Immediately after the cut an independent external input adds the requested bit j to that current, with no other change. This is a paid boundary input. At tick 7 the previous slots of B₃ and B₂ hold U and V. The current at C₁ should equal $U+V$. The current at H₁ should equal $L(U,V)+j$, where L adds the selected inputs. At 8 the results are in the previous slots of C₁ and H₁. These two actions use only the exterior state at 6. No source slot enters the last step. Presence of the permanent connections alone would not establish that fact. Acquisition is autonomous on the supplied layout. Timing the new input, provisioning apparatus and fabricating the graph remain additional resources.

### An explicit load with finite protection

Use equal twin starts on A and B, and equal starts at depths 1 through 6 on each C and H pair, both slots. Leave J's previous bit free and set its initial current to zero. On each of the two positive consumer paths C and H, set one further sum $q_8(0)+p_7(0)$ to zero, with subscripts here denoting depth. These are 59 independent binary checks on 130 equipment slots. They have pairwise zero alternating pairing. Draw uniformly subject to them to define the baseline. The untied tail sites can first affect depth one at tick 6. Before then the paired returns into B and J cancel. The position J alternates its two initial slots through 6, so its current is ready. A, B and the source have their intended trajectories through tick 6. A load present at 6 can first alter B at 7.

For either consumer the entrance obeys
$$
q_1(7)=\mathrm{drivers}(6)+q_2(6)+p_1(6)
=\mathrm{drivers}(6)+q_8(0)+p_7(0).
$$
The second equality follows by telescoping one edge per tick, valid for arbitrary contents and returning waves. Thus both consumers operate on the *actual* records, even when they are wrong. No mathematical decoder is doing the comparison. The unpaired tail below the consumer can feed back into B at 7 and into the ring first at 9. The sign of that disturbance can matter to a later user. [Exact propagation](device.json) confirms the first possible change at site 9, tick 9 for each layout under the specified finite load, including after calibration. This is a deadline guarantee.

As in [the two-sensor proof](../receiver/WAVES.md), the signal contribution to U,V is exactly X,Y on the prescribed ring stock. On unrestricted launches the two rows are $q_0(0)+p_{11}(0)$ and $q_1(0)+p_0(0)$. Compute each remaining contribution with source set to zero. These two parity checks depend on apparatus alone. The independent checks have hex masks given in [device.json](device.json), vertex order in [device.py](device.py), low 77 bits for q, high 77 for p. Their restrictions to common twin data are independent since the A,B equal-twin dynamics with zero source is bijective through 6. No consumer reaches B in time to change them. Fixing both checks at zero supplies the exact two records. Each adds one paired constraint to the budget of [CAPACITY](../receiver/CAPACITY.md), because its variation on the equal A,B pairs has an independent partner among the original equality rows. Any single nonconstant combination adds one. The direct Gram calculation confirms ranks 0, 2 and 4. Fixing one or both signs to one realizes deliberate inversions.

The explicit exact launch has prevalence $2^{-11-61}$ on fair raw slots at the specified graph. That is not the best possible prevalence. No process to find, flag or load these rare starts is supplied. On admitted stock all assigned trials return bits on time, without selection. For each XY and j the 2,048 starts hit either all or none according to
$$
U=X+e,\quad V=Y+f,\quad C=U+V,\quad H=L(U,V)+j.
$$
Here e,f are the actual calibration errors and all sums of bits are XOR. The two-record hit indicators are $1-e,1-f,(1-e)(1-f)$. For noisy stock average the conditional table with the specified launch weights. [Machine tables](device.json) use lexicographic XYj. These expressions also describe repeats on the same loaded graph only within their declared window. A second set of assignments needs fresh inputs and a ready device. All outgoing signals, previous slots, unused query material and future returns remain in the dynamics. No work or heat unit has been specified.

## The general return test

This is a paper theorem. It strengthens the information count when the equipment has *additional* physical duties. All spaces and ranks are over the binary field. Consider any finite time-independent linear symplectic tick G on source and apparatus, and passive source symplectic tick P. Write
$$
\pi_S G^t=[P^t\ B_t],\quad 0\le t\le h.
$$
This **unrestricted source transfer** is an extra hypothesis. In the graph it follows from exact cancellation with zero apparatus on every source. The generalized statement below need not hold in this form if fidelity has been checked only on the prescribed subpopulation. The apparatus starts independently on an affine support. Demand exact reproduction of the passive source through h. At $T\le h$ also demand calibrated values of a simultaneous exterior linear bank F whose rows pair to zero at that cut. F may contain parities and may include the exterior pullbacks of later physical uses. Separate known command effects. Require any command impulse to be silent at the source through h and check that the desired source coefficients agree on the allowed source stock. Here these checks hold and all required apparatus right sides are zero. Nonzero prescriptions must also be consistent.

Write $[0\ F]G^T=[M\ L]$, with T a time exponent. Thus M gives the signals and L their apparatus noise. Let W be the row span of the $B_t$. The forced apparatus constraints have span $K=W+\operatorname{row}(L)$. Every independent ready stock meeting these duties satisfies these constraints, by varying its inputs. Conversely the uniform solution set meets them. Hence the **minimum number of fixed linear checks** is $\dim K$ and the **minimum paired budget** is half the rank of the alternating form on K. These minima are simultaneous. For an arbitrary distribution on the affine solution set additional bias cannot improve those minima. This calculation does not identify a self-loading machine.

Write $J_S,J_A$ for the matrices interchanging q and p in the two spaces. Define the return matrix by stacking the blocks $B_t J_A L^{\mathsf t}$. Then

$$
\boxed{k_{\min}=\operatorname{rank}\operatorname{stack}_{0\le t\le h}
(B_t J_A L^{\mathsf t}).}
$$

*Proof.* For $t\ge u$ the cross-pairing of the two full source row banks equals $P^{t-u}J_S$ by preservation and unrestricted transfer at lag $t-u$. The source pieces alone already contribute this, so $B_tJ_A B_u^{\mathsf t}=0$. Transpose for the opposite order. Thus W is isotropic. At t = T the full source and exterior rows are orthogonal, giving $B_TJ_A L^{\mathsf t}=P^T J_S M^{\mathsf t}$. The L rows pair among themselves by $L J_A L^{\mathsf t}= M J_S M^{\mathsf t}$ since F is isotropic. Any combination of L rows pairing to zero against W must therefore have zero M combination and pairs to zero against every L row too. If the stacked rank is l, choose l independent pairings and reduce their cross matrix to identity. This gives a nonsingular $2l$ block with zero W–W corner. The remaining W and L combinations are in the radical. The half-rank is exactly l.

**Independent route to the same minimum.** The same rank is the rank of the vertical stack
$$
M^{\mathsf t},\qquad
\pi_S G^{t-T}\binom{0}{J_A F^{\mathsf t}}\quad(0\le t\le h).
$$
Indeed subtracting the source term $P^tJ_SM^{\mathsf t}$ from the full cross-pairing leaves the previous block. At T the impulse term is zero and $P^T J_S$ invertible, so this row elimination works in both directions. Each column is a conjugate perturbation of a requested readout. The part for earlier t is a **mathematical** backward trajectory. It does not authorize a physical reversal. Thus distinct ways to influence the source can raise the calibration price even when no additional source bit is copied.

## Sharp prices for this installation

Take F successively to include the J blank, then U,V, then C at 7 and finally H at 7 before the additive j offset. The last two rows at the cut are sums of neighbour currents and the previous slots of their respective consumers. Neither consumer's own current is in the other tested rows. The bank is entirely exterior and isotropic. This check matters. Calibrating both slots of a general site need not have that property.

| Protected through | J blank only | Add two correct records | Also compare | Also reply on menu 1 or 2 |
|---|---:|---:|---:|---:|
| 6 | 13 / 0 | 15 / 2 | 16 / 2 | 17 / 2 |
| 7 | 15 / 0 | 17 / 2 | 18 / 2 | 19 / 2 |
| 8 | 17 / 0 | 19 / 2 | 20 / 2 | 21 / 2 |
| 9 | 19 / 0 | 21 / 2 | 22 / 3 | 23 / 3 |
| 10 | 21 / 0 | 23 / 2 | 24 / 3 | 25 / 4 |
| All times | 49 / 0 | 51 / 2 | 52 / 3 | 53 / 4 |

Entries give **independent checks / paired budget**. Menus 0 and 3 have the same counts except that the last column's paired cost stays at three from tick 9. They do not single out X or Y. A reply here is the specified physical XOR operation, not a perfect selector. In particular the 61-check explicit stock is convenient but wasteful. For passive preservation through use at 7, impose the 19 independent equations whose rows span K. Their common nullspace has dimension 111 in 130 equipment slots. This is an explicit prescription via the code. Under product fair raw slots the largest fraction meeting all those fixed conditions is $2^{-30}$ including ring preparation. Through all time the analogous fraction on menu 1 is $2^{-64}$. Neither fraction establishes a physically realized sorting yield.

The critical change at 9 and 10 has a short explanation. Subtract the U,V and blank rows from the two consumers as appropriate. What remains in each case is $q_2(6)+p_1(6)$ on its own path. Its conjugate perturbation has a current at depth one and a previous bit at depth two. In reverse it moves outward and cannot reach the ring by launch. Forward it goes toward the B taps. Via B₂ it reaches 9 in three steps. Via B₃ the first arrival needs four. The parity consumer supplies the first route. The H consumer contributes a second independent response precisely when its B selection is one of the two singletons. On menu 0 its J path cannot feed the ring, since a change at J loads identical H paths. On menu 3 its B response duplicates C's, by equal path lengths and cancelling J returns. The blank row's conjugate also cannot reach the source. Extra checks are imposed by protection of a trajectory, not by a new independent fact about the original bits.

[Direct calculation](horizon.py) propagates every source row and prices the full set of constraints. [Return calculation](returns.py) uses independent numbering, impulses, backward transport and null-space enumeration on at most five columns. They agree. The first uses the 154-dimensional installed field plus the 24-dimensional reference, checking through 184. A row sequence of this joint operator satisfies a recurrence of order at most 178 by Cayley–Hamilton. This covers the homogeneous inputs. Separately the impulse response to the late J is checked for at least 154 ticks and vanishes. The second checks all six earlier times and forward lags through 154. These suffice for the all-time source claim. This is not an all-time storage or reloading guarantee. Higher prices on this wiring are not a universal lower bound on all comparator designs.
