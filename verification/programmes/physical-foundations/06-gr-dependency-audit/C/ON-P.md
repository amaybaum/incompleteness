# Critic's note on reading P

Numbers are manuscript lines. My frozen return shares B2, B3, B8-B10 and D1 with P, so I am not neutral there. s'(A) is hidden entropy change per area.

## 1. Findings

**B2: in part.** Decisive: 94. The exponent beta_E a_* is a separate premise. "Unnamed" is too strong: 102 names it (the "modular form" of H-energy), then calls it redundant. Defining a_* as tau_K/beta_E only moves the premise into "a_* is the physical scale". 100 excludes only the configuration-diagonal embedding.
*Exact:* "The state route needs H-energy in modular form; H-spectrum alone doesn't supply the classical inverse temperature."

**B3: holds.** Decisive: 120 (same links in every state). 172 covers the density, not its response.
*Exact:* "The definition fixes the mean A/N. That s'(A) = sigma/eps^2 is part of H-count."

**B8: holds for part (a) only.** Decisive: 684-692 against 640. S1-S4 lack the first law and sigma. Part (b) is safe: H-count includes the first-law energy (58).
*Exact:* "(U1) needs S1-S4 plus the first law and sigma."

**B9: holds.** Decisive: 52 with 662. Switching to S1-S4 doesn't fully repair it: S2 still asks for C1, which 46 says the constraint correlations don't establish.
*Exact:* "Membership of OI's horizon in either class isn't shown here."

**B10: in part.** Decisive: 90. H-Hawking and boost add nothing to C3 once H-slope is granted. H-frame can't be judged; it is undefined here and might fix the common clock. The text doesn't show that the supports *yield* H-slope (662: "support").

**B11: fails as "genuine circle".** See 2.

**B12: holds as unresolved.** See 3.

**D1: in part.** Decisive: 72. A whole-number count has no such derivative. But differences over many modes give the same beta_E, since the curvature is tiny (69).
*Exact:* "The slope form needs a smooth entropy; a literal count needs finite differences, and H-balance at those frequencies."

**D2: in part.** Decisive: 120, 176. The factor sqrt3 is right. "Patch-dependent hbar" also assumes that response equals link density patch by patch, at fixed G; 176 varies G_eff instead. This concerns the lattice reading only. 648 omits the limit, but 678 states it.

## 2. B11: the path

1. C4 with sigma = 1 and measured hbar gives eps = 2 l_p. *Derivation* (324-326).
2. So eps H/c ~ 10^-61. *Derivation* (176).
3. So (v) is "discharged by" scale separation. *Presented as done* (674), but no number is cited. The link to step 2 is P's inference.
4. (v) is one of five H-Hawking conditions. *List*; (i), (ii) stay open.
5. H-Hawking stands beside H-slope for C3. *Condition or support* (104, 662).
6. H-slope and H-count give C3, then C4. *Derivation.*

Steps 4 and 5 aren't derivations, so this isn't a closed chain of proofs. It is a **self-consistency check**: assume eps small, calibrate, find it small. It is harmless for "C3 under (v)". Only the word "discharged" suffers, if it rests on step 2.

**Replacement:** an upper bound on eps not taken from C4. For the cosmological horizon, eps below a metre already gives eps H/c below about 10^-26. Otherwise list (v) as an assumption.

## 3. B12

**The formulas can't decide.** 88 concerns the choice of state. 90 *puts in* tau_K as the linear coefficient, so it can't test it. 670 gives a deviation in a^2k^2, then a bound with kappa in place of k. If k is the probe's wave number, the shift vanishes at zero frequency; if kappa sets k, it stays. The text doesn't say which.

**Too strong:** 90, that lattice corrections alter "not the linear IR action scale"; and 674, "vanish as k -> 0, so hbar ... survive".

**Safe:** "If H-slope holds exactly, the linear coefficient is exact. If it is only supported through H-Hawking, it is tau_K up to a relative error of about (eps_lat kappa/c^2)^2/9 at most; whether this vanishes at zero frequency and fixed kappa is open here."

**C6.** Exact if H-slope is exact at each horizon and s'(A), c, G agree. Otherwise it holds only up to that bound. For a Schwarzschild hole the bound is about (sigma/24)(M_Planck/M)^2: below 10^-77 for a solar mass, about 0.04 at the Planck mass with sigma = 1, where (v) fails too. Safe: "one hbar for horizons with kappa far below c^2/eps_lat".

## 4. The table

- **hbar to allHorizons: wrong.** It needs equal s'(A), c, G across horizons (42, 156). Add `sameEtaAcross`.
- **etaConst to betaE: too strong.** One horizon needs only s'(A) there. Constancy belongs to `quarter`, with a zero additive constant (58).
- **HSpectrum to slope: too generous.** Right if H-spectrum means KMS-class membership (160) on exact de Sitter (104). Wrong if it means UV regularity (76). For the lattice theory 160 also requires H-Hawking, and 670 then gives the value only up to a bound. Use `KMS + HHawking -> slope up to bound`, apart from exact `slopeValue`. The state route needs the same.
- **otherWeight without reversal: too generous** beyond two levels. With two levels and a weight kept by the dynamics it works, but then shellWeight needs no reversal either. Check that "right odds" doesn't already contain the ratio.
- **hbar:** both routes give the probe's scale. Add `universalScale` (94).
- **Not visible:** silent deep sector (58), smoothness (72), common clock (66).
- `energyWeaker`: not checkable here.
- C7 and C8 are absent. "Acyclic" describes the encoding, which has no support edges, so it can't decide B11.
