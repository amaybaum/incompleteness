# #1913 · Recurrence and rigidity of periodic profiles

[Authorization and freeze](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7666887019) · [Plan](PLAN.md) · [Proof](PeriodicProfile.lean) · [Axiom reports](LEAN-CHECK.txt) · [Reproduction](BUILD.md)

**Goal link (§A.47).** Under which conditions does a recurring profile have to be static? How does the prepared W2 wire meet them? These questions separate the return of a whole state from the behavior of one observable on that state.

## General theorems

1. **Recurrence.** `PeriodicProfile.periodic_of_finite_description` concerns a deterministic trace $z(t+1)=T(z(t))$. Assume $T$ is injective on the visited states and that these states admit an injective code in a finite type. Then there is a positive $p$ with $z(t+p)=z(t)$ for all $t$ from zero. The proof applies [the existing return theorem](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/lean-mathlib/OIBridge/CombRealization.lean#L79-L91) to the orbit subtype, which is closed under $T$. The ambient space can be infinite. A finite record that merges distinct visited states would fail the coding hypothesis.
2. **Rigidity.** `PeriodicProfile.rigid_of_periodic` takes a positive period for profiles on the integer line with values in a partial order. Suppose all sites that ever change have a common upper bound. At each site, if the right neighbour is constant in time, require the site's values to be monotone or antitone throughout time. Then every profile equals its initial profile. The order direction can differ across sites. If a site varied, the greatest such site would have a constant right neighbour. Its value one tick later would lie between the current value and that same value a period later. Antisymmetry forces equality at each step.

The second theorem can apply even if infinitely many sites lie to the left of the bound. It requires neither a local update law nor a proof of reversibility. The first theorem supplies the period when its independent hypotheses hold.

## Application to the W2 digit law

**Kernel-checked.** `PeriodicProfile.W2.rigid` takes an integer profile $d_t$ on the entire integer line. Assume the phase is $t\bmod 4$, the digits at every cut belong to $\{0,1,2\}$ and all digits outside one fixed finite interval vanish throughout the trajectory. At sites where $x-(t\bmod4)$ is odd the law adds
$$
\left\lfloor\frac{d_t(x-1)-d_t(x+1)+1}{3}\right\rfloor
$$
to the digit. Other sites carry their value over. Then $d_t=d_0$ at every cut.

Injectivity and a period are derived. The clock phase can be recovered, and the two neighbours used in an update were carried unchanged. Subtracting the drive therefore recovers the old digit. Recording the phase and the digits on the interval distinguishes every visited state because the exterior is zero. The first theorem gives a period. A constant right digit of zero permits only nonnegative increments, two permits only nonpositive increments and one forces zero. The second theorem now applies.

The [195-line module](PeriodicProfile.lean) passed in Lean 4.33.0. All three target reports list only `propext`, `Classical.choice` and `Quot.sound`.

## Scope

- The application checks [#1919 §2, condition 1 implying condition 2](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/particle-internal-motion-1913-20261213/RESULT.md#L26-L50) at the level of the reduced law. The [derivation from the two-slice lattice](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/oi-qm/reconstruction/particle-internal-motion-1913-20261213/RESULT.md#L9-L24), the distance-two characterization, the least period of the complete pair and the scalar count results retain their paper status.
- The conditional conclusion is static contrast against a prepared wire. The phase can continue changing. A moving window or unbounded motion need not satisfy the fixed-interval hypothesis. This proof makes no claim about K2 or other media.
- [ENERGY-INV Module 1](https://github.com/amaybaum/incompleteness/blob/f67ec41287fa365790a94d6fb3ae8427a74720fd/verification/programmes/gravity/energy-inv-lean-873-20261212/RESULT.md#L7-L25) concerns a specified linear Laurent matrix. No such representation is supplied here. The proof uses the existing orbit lemma and makes no energy or mass assignment.
- Formation, dynamical selection and physical access to the digits remain unresolved. No new premise is adopted. Physical measurement sourcing remains **NOT PASSED**. P-C is unresolved. Node 3, Stage 1 and Q2R remain stopped.
