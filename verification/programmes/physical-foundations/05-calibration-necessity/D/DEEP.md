# D, depth phase
Unreviewed. Added files: Rot.lean, run3.txt (one run, 0.7 s, about 1.1 s CPU). Signs as in X7: a = action scale, Omega = angular velocity, eta = s'(A).

## 1. X7: it stands, with three corrections
**Algebra, signs: right.** For omega < n Omega both sides change sign together (superradiance).

**What the attack found**
| Point | Verdict |
|---|---|
| **Is l = ħn put in through the response?** | No ħ is put in. But the response ln R = -tau(omega - n Omega) is **more than H-slope**. A slope in omega alone gives only d(e - Omega l)/d omega = a, hence e = a omega + e0(n) and l = l(n), *any* l(n). The step l = a n sits wholly in the extra input that **the rates are equal at omega = n Omega** *(PROVED)*. So X7's "this is H-slope for a rotating horizon" should read "H-slope plus the threshold condition" |
| **Infrared limit** | omega isn't small near n Omega; only omega - n Omega is. The energy clause is then expanded in e/M and l/J, not in omega. At fixed horizon the second-order terms, about n^2/s_H, don't vanish as omega -> n Omega. So take **the large horizon first**. Valid for abs(omega - n Omega)·tau much bigger than n^2/s_H *(ARGUED, order of magnitude)* |
| **Same eta at both horizons** | X7 assumes it. **Not needed with three horizons** (below); with two and no equality it fails |
| **Two horizons needed?** | Yes, without other input. One horizon leaves e = a omega + Omega q, l = a n + q, q arbitrary. If l depends on n only, e on omega only and l(-n) = -l(n), one horizon suffices |
| **Are n and l independent?** | Yes: n is a property of the wave, l the horizon's change in J. Common to both is the *same angle* (first law and wave). That n is an integer is never used: any wave number works |
| **Frame** | The relation keeps its form under phi -> phi - Omega0 t if e, omega and Omega are all changed. Between two holes the frame must be the same; a mismatch goes straight into l. Cleanest case: the two horizons of *one* rotating black hole in de Sitter, where Omega1 - Omega2 doesn't depend on the frame |
| **State** | Use rates, not populations: for omega < n Omega a thermal population would grow without limit. So my "populations instead of rates" (FIRST P2) **isn't available here** |

**Corrected and stronger statement.** *PROVED; LEAN `three_rotations`.* Inputs: first law for E and J; at each horizon i, ln R = -tau_i(omega - n Omega_i) to leading order for a large horizon, threshold included; each horizon may have **its own** a_i. A probe has the same (e,l) for given (omega,n) at all of them. If one transition with n = 0 and one with n ≠ 0 are usable at **three** horizons with different Omega, then all a_i are equal, and l = 0, e = a omega for the first, **e = a omega, l = a n** for the second.
*Proof.* e - Omega l = a_i omega and e' - Omega l' = a_i(omega' - n Omega). Eliminate a_i: a quadratic in Omega with leading coefficient l·n and three roots. All coefficients vanish. ∎
*Two are too few* (LEAN `two_not_enough`): Omega = 0, 1 and a = 1, 2 are satisfied by a probe with e = 1, l = -1 at omega = 1, n = 0. If l = 0 is given for n = 0, two suffice.
So portability in both charges **implies** the common scale and equal eta. X7 had put equal eta in.

## 2. All charges together, and the energy clause
**Single horizon.** Let xi be the generator of the horizon's own flow (here time shift + Omega × rotation), Q(xi) the exchanged charge, W(xi) the wave's rate of phase along xi (here omega - n Omega). Rates see only Q(xi).
**J1 for all charges, weakest form:** *the horizon's booked change (dE, dJ) may miss the probe's (e, l), but only along the direction with dE - Omega dJ = 0, up to small terms.* *PROVED (first law).* At one horizon, energy and angular momentum needn't be booked separately. For the split at several Omega with one probe, the miss must vanish in both.
**Weakest condition on the hidden count:** for each allowed exchange, delta s = -(tau/a)·W(xi_h), with one a for all horizons h. Then the count has no first-order dependence on *any* change that leaves Q(xi_h) alone. In (E,J) terms: s constant along exchanges that keep the area, same s'(A). Consequence *(PROVED)*: s = eta A + const on each set connected by exchanges, if tau = 2 pi c/kappa. Shape, spin, orientation and motion may enter only at higher order.
**A wider reading, IDEA with one limit:** charges are linear in xi. If Q(xi) = a W(xi) holds for generators that span a set, it holds on all of it. The static-patch generators of *one* de Sitter space, for all its observers, span its whole symmetry algebra. So energy, momentum, angular momentum and boost charge would share one a without a rotating hole. **Limit:** these generators don't commute, so one wave has no definite rate for all of them; the argument works only for short waves (p = a k), which goes beyond an infrared slope. X7 is free of this problem: time shift and rotation commute.

**Is a cubic lattice compatible?** Two separate questions.
- *Dynamics: perhaps, approximately (ARGUED).* The lattice keeps l only modulo 4 about an axis. A leak is rare but large (four units), so the measure is its probability P: needed P much smaller than abs(omega/Omega - n). Anisotropic terms are of relative size (eps·kappa/c^2)^2, about 3e-77 for a solar-mass hole (GR §8.5). That bound is for free waves. Interactions and the horizon region itself are open. Exactly, the condition fails.
- *Count: not in the naive form.* The number of crossed links isn't a function of area for l = 4 shapes (X6). Rotating holes have such shapes at higher order in spin, and the result would depend on the axis against the lattice. This doesn't shrink with eps. A count that groups states by area (E find 3) avoids it, but then "s depends on area only" is an assumption, not a result of link counting.

## 3. P7 sharpened: which comparisons carry content?
For stationary horizons with dimensionless shape data x (mass ratio, spin): a = (c^3/4G eta)·Phi(x, eta A). Dimensions leave Phi free. For large horizons universality says: **Phi doesn't depend on x.** *PROVED given limits; classification ARGUED.*

| Comparison | Can one probe visit both? | Content |
|---|---|---|
| Empty de Sitter, different Λ | no | **none at leading order**: no x. Only size corrections 1/(eta A) are tested, by comparison alone |
| Schwarzschild, different mass | yes | none at leading order for tau and beta; does exclude logarithms and other running in A |
| Empty de Sitter against Schwarzschild | not directly | one number |
| Schwarzschild-de Sitter, one Λ: both horizons, all masses | **yes** | **a whole function of m/E_dS**; A and kappa vary independently |
| Rotating holes, one background | yes | a function of spin, **plus the unit of angular momentum** |
| Moving hole, fixed lattice | yes | tests the lattice frame; empty if the law has exact boosts |
| Same horizon, other clock | – | none |
| Same horizon, different probes | – | none for the count; tests that tau doesn't depend on species |

- **Within one background** (Λ fixed) an exchange or a transported probe turns universality into a consequence of portability and fixes s'(A) on (0, A_dS).
- **Between backgrounds** nothing travels. "The same ħ for every Λ" is a statement about constants in the law, or a postulate. GR's remark that ħ doesn't depend on the calibrating H is of this empty kind.
- **Correction to FIRST P7:** I named "different kinds of horizon" as the serious test. Better: *horizon families with at least one dimensionless shape parameter*. One background with a black hole already suffices.
- **Limit:** in Einstein gravity with s = eta A, Phi = 1 follows from first law and tau. The content is a test of the hidden count and of the state, not of geometry.

## 4. Do E's find 4 and X6 contradict one ħ?
No. They contradict a conjunction: (entropy = number of links crossed by the surface drawn in one fixed lattice) + first law + first-order clause + thermal slope + portable probe. In the language of section 2: slow acceleration of a hole changes E and P with dE - v dP = 0, so the count may not change, yet the link count changes by -v^2/(3c^2). An l = 4 deformation at fixed area is the same kind of failure. For the naive count the damage is even larger than E says: one emitted momentum p changes v, which adds about (v/3)p to the energy combination e - v p. For light that is a direction-dependent shift of order v/(3c), first order in v *(ARGUED: Schwarzschild, s = beta M c^2/2, flat embedding)*. An average over directions may cancel it. So this is a real objection to the **literal link count as the entropy that varies**, not to one ħ. GR §3.1 already says that the link count gives a mean density for the empty state and not the change in an exchange; read that way there's no contradiction. But then nothing in the lattice yet supplies the needed dependence on area alone. A lattice falling freely with each horizon would also escape, at the price of no longer being one fixed lattice.

## 5. Strongest points and gaps
1. PROVED/LEAN: three rotation rates and one portable probe give common a, e = a omega and l = a n; equal eta follows.
2. PROVED: l = a n rests on the threshold omega = n Omega, not on H-slope.
3. PROVED: the clause for all charges concerns only dE - Omega dJ at one horizon.
4. Open: threshold and slope for an OI law; booking of J by any lattice law; an isotropic count; portability itself.
