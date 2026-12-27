# X: review of A and B
My corrections override the authors. Replayed with the same results: A/geom.py, B/Count.lean. B/count.py was read and its out.txt checked, not re-run. My own answers were sealed first (OWN.sha). Every quoted GR line was checked in PACK.

## A
| No. | Verdict | Reason |
|---|---|---|
| 1 two first laws | **holds** | Own proof, Lean `sds_first_law` (fixed Lambda, exact cubic; no small-M step). |
| 2 E = c^4R/G is Lambda-work | **holds** | Own work-term computation. GR:446 already says this energy is twice the mean density. |
| 3 slopes and curvatures | **holds** | Recomputed: -2 beta/E for F, +beta/E for L. The exponent terms are -beta e^2/E and +beta e^2/(2E). |
| 4 total E can't be varied | **holds narrowed** | M + E_H = E_0 is right (spherical, vacuum at the horizon). "Lambda sets its value" is a choice of zero. The point is: Omega_H's argument is the hidden share. GR:58 writes Omega_H(E-e_i), so GR has that already. |
| 5 probe position | **holds** | Coefficient 1/(2x)-1+x^2 rechecked, minimum 0.19 > 0. |
| 6 frame | **holds** | E = e + H r p, same as B's P7. |
| 7 access | **holds narrowed** | "No classical one-system process" is too strong. The time reverse of leaving is entering through the *past* horizon. It exists in the full static patch, but not at finite times in the expanding flat slicing. So GR:70 lacks a named source for its upward steps. It isn't refuted. The calibration uses the count and H-slope (GR:86), not these trajectories. |
| 8 other side | **holds narrowed** | Right for closed slices with vacuum at the horizon. "Finite flat box has no global Killing energy" is right, but an OI law on a box may conserve some *other* energy. That is the joint gap below, not a clash. |
| 9 472 against 478 | **holds as wording** | Heat delivered to the boundary raises its entropy; 478 says reduction. The value and the sign in 478 are right for F. |

A's "not a contradiction" is **right**. GR:58 mixes two families inside one formula, but only from second order on, and GR never says which quantity is fixed.
A's "1 + 2 delta" (PROOFS P3) **holds narrowed**: only if the deep energy is booked apart from the area term and kappa stays at its M = 0 value. With the actual kappa the slope is exact.

## B
| No. | Verdict | Reason |
|---|---|---|
| Answer / C-a | **holds narrowed** | That the count varies with the state is *implied* by GR:58 + GR:98 (dE = C kappa dA, eps fixed). Unnamed is only that the cut stays while the count varies. "Only if" is too strong: (ii) with silent interior also works. |
| 1 dichotomy | **holds** | Lean `fixed_cut` plus the definition. |
| 2 (ii) moving cut | **holds narrowed** | Slope factor recomputed: -38.799 against -38.798 (test size, k = 2). But Main:52 is "the idealized product model", and B itself embeds (ii) in a fixed product, so the product isn't a real obstacle. GR:112 is a consistency check (GR:130). The real price is only: cells that change side must be silent. |
| 2 staircase | **holds**, now proved | A new outermost site has at most 3 neighbours inside, so N never falls and rises by 0, 2, 4 or 6 per site. B had only seen this on a grid. |
| 2 (iii) | **holds** | See joint check. N_ij = N_ji is shown for one step, not for time reversal of the whole law. |
| 3 switching | **holds** | sigma_eff may exceed ln q. This hits GR's bound sigma <= ln q (GR:98, section 4) only in that reading. |
| 4 granularity | **holds**, Lean `below_one_mode` | Not a flaw of GR's formula, which uses a real-valued area. It is a flaw of any literal whole-number count. |
| 5 sign | **body holds; Answer line fails** | "For hidden matter-like modes at the horizon GR's sign fails" contradicts B's own table and P8(b). *Corrected:* "It fails if the count grows with the excitation of modes of negative conserved energy. Such modes also break GR's stated dE = +C kappa dA, so they lie outside GR's conditions." |
| C-b "unnamed" | **fails as worded** | The positive sign is named: GR:58 has "the energy of the horizon first law" with dE = +c^2 kappa dA/(8 pi G). Unnamed is *what in the lattice carries it*. |
| S1, S2 | **hold** | S2 is the one that fits A. S1 needs its local price supplied as well. |
| S3 | **argued**, agrees with A8 | |
| 6 interior | **holds** | Needs s_B'' + s_D'' < 0. F gives s_B'' < 0; GR's E^2 function would not. |
| 7 ring, observers | **holds** | Common hbar needs equal *slopes* sigma, not only equal alphabets. Small boxes only. |

**Process.** B reports it opened the repository copies of GR.md and Main.md before knowing the ban (headings seen). To be judged by the coordinator. I found no use of it. I saw file names in W/CO in a directory listing and opened nothing there.

## Joint question
**Do A's exchanged energy and B's counted energy name the same energy? Not by GR's text. They can.** B's F(n) is a free increasing function. A's E_H is the area term of Schwarzschild-de Sitter. I put A's exact E_H(A) in as B's price list (joint.py, 200000 modes):
- ln P = -beta e - beta e^2/R + ..., coefficient -1.0000: A's F, not GR's +1/2.
- With E = R(n) the same program gives +0.5000.
- Controls: a fixed count gives lnP = 0; reversed sign fails; the moving cut reproduces the formula.
- Both horizons of one system give the same hbar = 1/(4 eta) at different kappa.

So the counting conditions are jointly satisfiable in a finite model. **Attack on this success:** the prices are the first law put in by hand. "Area" is a label of n; no geometry evolves. H-slope isn't tested. The law isn't local.

**Minimal conditions** (at first order):
- **J1** On every accessible exchange, the change of the law's conserved visible energy equals the change of the mass M seen at the horizon, on the clock used for kappa and omega. Only increments matter (Lean `same_iff`).
- **J2** One payer: area pays for M alone. No Lambda-work in the same step (both together give 2 beta), and hidden matter isn't booked a second time.
- **J3** The state with n active modes has area n eps^2. Everything else (deep part, partner, cells changing side) changes ln Omega by much less than sigma per mode.
- **J4** ln Omega_H has a slope below one mode (cost sigma k_B T).

J2 and J3 are contained in H-count if it is read strictly. J4 is implicit in its smooth formula. **J1 is the real gap:** GR:58 *says* the shell energy is the first-law energy; no argument links a lattice law's conserved energy to it. The Killing charge e + H r p isn't defined on a finite flat box, and depends on the observer (E' = E - H a.P). Whether some OI law has J1 is **open**, not excluded.

## Claimed contradictions
None survives. The closest is "fixed links for every state + first law + H-count". It is impossible (B P1), but GR doesn't say "for every state", and the link count is optional ("under H-link").
