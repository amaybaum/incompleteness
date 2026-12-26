# X on B
Replayed: loops.py, stab.py, frame.py, Factor.lean: same numbers. Signs and curvature rechecked: right.

| Report item | Verdict |
|---|---|
| 1 master formula | **holds** (largest term; needs s_B''+s_D''<0) |
| 2 moving horizon, 1 - fR/(2σε) | **holds** in its class |
| 3 loops | **narrower** (3) |
| 4 exact silence | **holds**; sufficient only (4) |
| 5 splitting, preparation | **holds** |
| 6 list for b | **narrower** (1) |
| 7 frame | **holds**; sign "argued" is right |
| 8 other sources | **fails as worded** (2) |
| 9 signs, 10 | **holds** |

**(1) The list isn't the smallest, and the gain is one constant.** Given L1-L2, "b ~ 1/kappa for all horizons" is *equivalent* to dE = C kappa dA with one unknown C (Lean `universal_iff`). L3+L4 is one mechanism for that. Not necessary: a price w0(R) l0(R) constant in R does the same, and so does the droplet (2). L3 also puts a formula for kappa in, which the sealed success rule excludes. The hbar line needs H-slope and tau_K = 2 pi c/kappa; the report omits both.
*Corrected:* "L1, L2 and dE = C kappa dA with an unknown C give b ~ 1/kappa. L3-L4 are one sufficient origin of that line. With H-slope and the H-Hawking period, hbar is then universal, its value set by C. b = beta holds exactly if C = c^2/(8 pi G): the first law."

**(2) "With finite alphabet and energy step g the price can't fall … Closed" is false.** A's droplet has a finite alphabet and a fixed step. E = 4J·side and area = side^2, so the price per added cell is 2J/side ~ 1/R. No clocks, no hbar. B's opening line falls too.
*Corrected:* "A single-cell excitation can't cost less than g. The price per added cell can fall as 1/R if one step adds ~R cells. This is known only for a patch with a rim, not for a closed surface."

**(3)** "Never exactly silent" is too strong. Group-valued flux is exactly silent (A, P5). Whole-number flux is silent if a charge leaves by its own exit link (69 = 69; B's output, L = 2). *Corrected:* "In all free-boundary boxes computed, not silent."

**(4)** "Energy doesn't read the deep part" is sufficient, not necessary. H = h(b xor d) reads d and is exactly silent (Lean `silent`, `ex_silent`). A weaker condition suffices: each deep state leaves equally many boundary states at each E. B's bit example has E = 0, so under the seal only the energy-carrier example counts.

**Finding 2, scope.** It needs "hidden = every cell beyond the horizon" *and* that entropy leaving with a cell is lost to the count. B states this as escape (iii). No objection to GR at a fixed cut.

**GR correction (item 9).** Right if the probe exchanges at fixed Lambda; conditional on that reading.
