# I3: which variables carry waves, energy and momentum, and can an internal apparatus measure them?

**Answer.**
1. *Released rule* (x+ = neighbour sum - x-, mod q). Energy and momentum exist and balance exactly, cell by cell. So do infinitely many
   other quadratic quantities. But they are remainders mod q: no sign, no size, no budget. In d>=2 no compact carrier exists: every finite
   disturbance spreads without bound. Exact travelling beams exist, but only as wide prepared patterns. Nothing scatters.
2. *Measuring there.* An apparatus reads linear combinations only. Reading and back-action are exactly equal in amount, for any two regions
   and every time. Energy of a region can be read only by reading every digit of that region.
3. *Stable integer waves.* A linear integer law without exponential growth has only straight carriers with finitely many fixed velocities.
   It has no direction-independent sound. Real sound in an integer world therefore needs a nonlinear step.
4. *A nonlinear law that works* ("node rule" below, not the released law): exact positive energy, exact scalar and vector balance, straight units
   (speed 1), sound (1/sqrt d), objects at rest. A small internal object records a passing unit and leaves it unchanged. But an
   undisturbed carrier gives away only its value mod d. The object is used up, and gas destroys it at a known rate.
5. No common limiting speed follows. Causal bound, unit speed and sound speed are three different things here.

| mechanism | law | result | status | extras charged |
|---|---|---|---|---|
| energy, momentum, far-range family | released, any q, d | one identity w_t - w_{t-1} + div J = 0 | Lean (identity), calc | none; values only mod q |
| compact carrier | released, d>=2, any q | impossible on Z^d (d=1: possible) | paper, calc to t=12-16 | - |
| beams c(n_perp) f(n1-t) | released, d>=2 | exact, speed 1, no dispersion; centre right for t<=h+1 at half width h | paper, calc | transverse pattern, width |
| ordinary long waves | released on integers | growth 5.83 per tick (d=3); one cell passes 2^15 at t=8 | paper, calc | - |
| reading = back-action | every linear second-order rule, symmetric A | equal rank, any two regions | paper, Lean (zero case), 216/216 | - |
| reading energy | same, q odd prime | all 2m digits needed | paper | nondegenerate region |
| normalised wave rule | real numbers | group speed <=1/sqrt d in every direction and band; mass block <= mu/sqrt d; no dispersion on body diagonal | paper | real numbers |
| rounded rule, warm | paper's d=3 rule | sound 0.576-0.577; heats 0.0734 (theory 2/27) per cell and tick | calc | background away from the wrap |
| rounded rule, vacuum | same | exact breathers (periods 4, 10, 14); one cell of size 3 ignites: energy 58 -> 110292 from t=10 to 100 | paper/calc; no claim for t->inf | - |
| rounding on bonds | smallest change of (rounded) | sum of (x+ - x) exact; same speed; heats 0.445 | paper, calc | odd divisor |
| reflect unless divisible | integers | exact energy, but long wave decays, no usable wave | paper, calc | - |
| node rule | integers, d=2,3 | see point 4 | paper, Lean (energy), calc | 2d numbers per cell instead of 2; tie rule |

**Speeds, kept apart.** *Causal bound*: 1 cell per tick; octahedron, tight on the axes for every q. *Straight carriers*: speed 1 (beams, units).
*Sound*: 1/sqrt d for normalised, rounded, bond (K=3) and node rules. It did not change with mean density, drift or temperature (node rule).
*Common speed*: not generic. Two rest numbers per cell change sound to 1/sqrt 3 in d=2 (measured 0.5775); units still move at 1.
Two waves locked by a spring get one common coefficient only if their inertias or their speeds agree.

**Damping (node rule).** Along an axis amplitude decays as exp(-k^2 t/8) (d=2) and exp(-k^2 t/3) (d=3): predicted, then measured (0.126; 0.338).
Along a body diagonal there is no damping: plane sums of the forward numbers move one plane per tick exactly, in any state (proved).
Lifetime therefore depends strongly on direction. In warm matter without mean density energy does not travel with the sound; it diffuses (D about 0.97).

**Strongest construction.** Node rule: cell holds 2d integers a_c moving in direction c, S = their sum. If d divides S: a_c -> S/d - a_{-c}. Else
no change. Then stream. Four units on one square with zero sums bounce for ever ("ring", energy 4m^2). It is recorder and memory.
- Vacuum: right line and right time parity -> ring gone for ever. Many cases leave the carrier exactly unchanged. Wrong parity: nothing.
- Fixed test (source 20 cells away, read at tick 28, prebuilt ring): gone|no signal, gone|signal =
  0/1 (vacuum, 1 bit); 0.100/0.980 (gas 0.001, 0.69 bit); 0.657/0.919 (gas 0.01, 0.08 bit). Predicted 0.106/0.974 and 0.674/0.915.
- Causal use: the record in A decides whether a second ring B survives a later reading unit (130 of 768 layouts). Without A: no effect.
- Straight unit without ring (relay): keeps nothing at the place. No signal, no gas (inactive control): ring stays.
- Formation: rings form from the gas; equilibrium density 2 p1^4 p0^4 per square (366 predicted, 330-397 seen). Unconditional: rare.
- Renewal: free units can form a ring only if something else leaves (reversibility). Smallest price 4m^2 energy plus a helper unit.

**Strongest obstruction.** (i) Released rule: points 1-2. (ii) Node rule, residue lemma: two values that both cross unchanged at every node leave the same
device state unless they differ mod d. So for d=2 the sign of a unit is not readable (0 of 1022 random devices; presence: 120 of 1653). In d=3 it is
readable (explicit device). Amplitude, energy b^2 and momentum of a carrier are thus not readable in full without touching it.
(iii) Size does not help: 16 rings at spacing 6 in gas 0.002: at least one left at t=250 in 1 of 16 runs, against 0.90 if independent.
Debris of one ring kills the next. Lone-ring loss: 4n (d=2), 8n (d=3) per tick (measured 3.9, 7.3).

**Strongest counterexample to my own answer.** The residue lemma demands "unchanged at every node". A device could change the carrier, read it and
restore it. A random search (0 of 5057, only the final carrier checked) found none; that excludes nothing. For the released rule: wide beams plus an apparatus supplied ready can store transiently;
my no-compact-carrier theorem does not say that a region forgets.

**Predicted wrongly.** Rounded pulses freeze (they ignite). Reflect rule kills waves in one period (about six). Even bond divisor has unbiased speed (0.490,
not 0.499). Units of size 2 leave rings alone (they split into units). Random d=2 devices read a sign (impossible at the node; lemma found
afterwards). Loss rates in two crowded runs (debris forgotten); repeated cleanly.

**Additional assumptions.** Infinite lattice for the no-carrier theorem. Rounded rules without wrap. Node rule: larger cell state, rest frame,
two uncoupled parity halves, row sums of the vector current conserved (too many invariants: side waves do not travel), vacuum or thin gas,
prebuilt ring, supplied timing, reading rule fixed from outside. Damping formulas assume that divisibility is uncorrelated with the state.
Nobody inside "wants" to read; the outside check of ring presence is replaced only once, by ring B.

**Next test most likely to change the answer.** Search in the node rule for a device that disturbs, copies and restores: does any d=2 device record the
sign of a unit that finally leaves unchanged? Yes would leave preparation cost as the only limit. A proof of no would be a real measurement bound.

I had not seen a proposed solution. Processor time 156 s of 260.
