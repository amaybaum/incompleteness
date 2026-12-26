# B, REPORT: microscopic counting
**Answer.** GR's count has a consistent reading, but only if *the number of counted (active) boundary modes depends on the state while the cut stays fixed*. GR doesn't say this. Counting every link across a fixed cut gives slope zero. Letting the cut follow the horizon needs entropy-free interior cells, against GR's uniform prior on homogeneous alphabets. The sign fails for light-like hidden modes just beyond the horizon; it holds one layer inside, or for a gravitational boundary term. I found no contradiction in GR's text. Label for the hbar step: *valid under named conditions*, two unnamed by GR (end).

**What GR counts.** GR.md:98: eps^2 = A/N_modes, "the horizon area per boundary mode that couples across the partition". GR.md:104, under H-link: one per crossing link, "the sites inside it on the visible side". Side: GR.md:116 makes the deep part "the remainder of the hidden sector", so the modes are hidden; GR.md:144 says "the boundary modes V x B". Cut: "supplied causal geometry" (GR.md:40); fixed product (Main.md:52). Only GR.md:794 (black holes) moves modes across.

**1. Dichotomy** (proved) [P]. sigma A/eps^2 = sigma N_modes identically. A slope needs N_modes to differ between states of one shell.

**2. Readings** (small models computed; P1-P4).

| | (i) fixed cut, all links | (ii) cut follows horizon | (iii) fixed cut, count depends on state |
|---|---|---|---|
| Omega_H | const x q^N | q^N(R) k^(hidden cells) | const x q^n(E) |
| slope | 0 | spoiled unless k = 1 | sigma dn/dE, as wanted |
| interior cells | stay | ~R/(3 eps_lat) change side per mode | stay |
| visible space | fixed | varies, no product | fixed |
| P(i) | exact, flat | own Omega per cut | exact |
| broken | first law, dE nonzero | Main.md:52; fixed V of GR.md:112; H-count if k > 1 | GR.md:104's link count away from the reference |

- With the exact link count, (ii) is a staircase: site-centred spheres jump by multiples of 24 modes, any region by even numbers (proved).
- (iii) satisfies together: product space, one-to-one law, conserved energy, hidden influence, N_ij = N_ji, H-count, stepwise first law. All links are active at the de Sitter reference, so the 3/2 survives there. Not tested: C2, C4, H-slope, locality.

**3. Switching rule** (Lean) [M]. Links switching independently: one more off link *raises* the weight iff N - k > q(k+1). Near "all active" the sign is wrong. Ways out: an ordered nonlocal rule; or active fraction x < q/(1+q), local, with slope ln[q(1-x)/x] per mode. The second turns 3/2 into 3x/2, and sigma <= ln q no longer bounds the slope.

**4. Granularity** (proved, all readings). One mode costs sigma k_B T. Below that the bare count has no derivative, yet H-slope takes small gaps. Finer silent levels or averaging are needed [X].

**5. Sign** (proved for the modes stated). The charge E = e + H r p (p outward) is conserved as E_vis + E_hid. With locally positive energy in the opposite static wedge, the same law reads E_vis - E_hid.

| mode just beyond, distance l | E |
|---|---|
| at rest on the lattice | +e: sign right, no kappa |
| inward, light speed | -kappa l e: kappa right, sign wrong |
| inward, slower than 1/(Hr) | positive, can be small |

If all counted modes are of the second kind, and states grow with excitation, the weight *grows* with visible energy (Lean). Mixed sets allow the right sign, with negative modes population-inverted. So no blanket proof covers all matter-like modes. Consistent assignments:
- **S1** Cut one layer inside: E = +kappa l e; modes hidden, as GR.md:116. Price: V is one layer short of "causal reach" (GR.md:40).
- **S2** Boundary term: dE_H = c^2 kappa dA/(8 pi G) = -dm c^2 at fixed Lambda (exact). Fits GR.md:46 ("a horizon boundary term can depend on data on both sides") and GR.md:58. Price: energy sits in a constraint; that links carry it is assumed.
- **S3** Matter constrained on both sides: its count grows with e, wrong sign unless silent (argued).

**6. Interior under change (F)** (proved). Fixed cut: independent of energy iff deep energy has no spread. "Choice of energy zero" (GR.md:58) can't remove a spread; this is an assumption. With a spread, deep entropy varies, but the slope survives at the joint maximum. Moving cut: independent only if k = 1.

**7. Robustness** (computed). Interacting ring: one-to-one, energy kept; fixed-cut control flat; reversed sign reverses. For 40 cells, J = 1, nats per active mode run 2.32, 1.45, 0.72, 0.20 across energies: sigma is a local slope, not a constant. Shifted observer: a lattice shift keeps the count exactly, but at R = 14 only 1020 of 3678 links are common. E' = E - H a.P, so one shell serves both only if a.P is fixed [X].

**Unnamed conditions.** C-a: active count varies at a fixed cut, with a rule from 3. C-b: S1 or S2.

**Weakest point.** Model (iii) has first-law prices put in by hand. It shows joint satisfiability, not that OI's lattice behaves so.

**Lean** (Count.lean, done): `switch_sign`: C(N,k) q^(m+1) < C(N,k+1) q^m iff q(k+1) < N-k (Pascal step as hypothesis); `wrong_sign`.

**Process.** Before knowing the ban, I opened repo GR.md/Main.md in the same command as the brief. Only headings were seen; quotes are from PACK.
