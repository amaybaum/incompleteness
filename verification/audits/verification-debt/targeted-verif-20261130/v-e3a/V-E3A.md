# V-E3A: input trace and arithmetic for log|C_V| >= #sites * ln q against A/4

**Standing.** Execution of item V-E3A (PLAN.md §2, rank 1; §6 item 3) of the accepted plan VERIF-R2
rev2 at `bbe63ed4f6d4d74884582f07c2758a3b69e1f48e` (branch `research/targeted-verif-20261130`),
under the owner's execution authorization of 2026-11-30 (`amaybaum`; recorded at #1216 comment
7276209144 and #1245 comment 7276206430). Pinned source: `main` = `73341899b6b1d65c7ca9b60b763b18e5c9c93102`.
Read-only source reading and hand arithmetic with exact rational bounds. No other computation was
run. No manuscript, record, registry or Issue was changed.

**Evidence level (PLAN §1 table).** Independent model review, at most. This record is model work. It
is not independent human verification, not a kernel proof and not a statement-faithfulness review.
The arithmetic below is a further layer (exact rational bounds, by hand), recorded as such and not
as a substitute for any of the four levels.

**Goal link (§A.47).** #1245 (E3-VOL correction). V-E3A decides whether the load-bearing premise of
that correction, "E3 read as a cardinality cutoff is contradicted by C_V alone", rests on inputs
whose sources and status are as r5 states, and how far its conclusion depends on each input. It does
not anticipate how E3-VOL is resolved.

**Checking the arithmetic does not validate the inputs.** Sections 2 and 3 check that the stated
inputs give the stated numbers. Whether the inputs hold is a separate question, addressed input by
input in sections 1 and 4. Inputs that are posits stay posits.

***

## 0. Target

As restated in PLAN §2, V-E3A row:

> log|C_V| >= #sites * ln q for the visible sector, with #sites ~ (L_H/eps)^3 ~ 10^183 (Main:224 at
> r5's pin `e2e2a623`, Main:226 at `73341899`), q >= 2 values per site variable, two values per
> site under ledger (xiii), and C_V a full product under ledger (viii); against A/4 ~ 2.3e122 (r5 §3).

The r5 figures checked are in `verification/programmes/gravity/h-bd-1245-20261125/REPORT-r5.md`
§3, "Assumption-watch marker E3-VOL" (blob `419c2522338a62dba2bfcc1bb140a7a103f76c71` at
`73341899`). Its quoted arithmetic: about 2.6e183 sites at eps = l_p (about 1.7e182 at
eps = sqrt 6 l_p), R_H = c/H0 ~ 1.37e26 m, log|C_V| about 1e183 (about 3.6e183 at q = 2,
eps = l_p), A/4 ~ 2.3e122, ratio about 1.6e61.

## 1. Inputs

Line numbers are at `73341899` (`papers/Main.md` blob `662bf5cfb877d2a03d76e72aaafe32cdb1f3787b`)
unless stated. The quoted Main:226 sentence is identical at Main:224 at `e2e2a623`; the ledger
(viii) and (xiii) clauses and the Main:300 setup are present at both commits.

| # | Input | Source | Status | Does "log\|C_V\| > A/4" survive a change of this input? |
| --- | --- | --- | --- | --- |
| I0 | The visible sector is the set of lattice sites in the horizon-bounded region, and C_V is the configuration space of those sites | Main:226: "for a visible sector bounded by the cosmological horizon, of radius L_H [...] \|C_V\| ~ (L_H/eps)^3". Main:296–300 (selected model): "the visible sector being the sites of a region R", with state (u, v) in F_2^Λ x F_2^Λ and s = dim V = 2\|R\| | Modelling identification of the selected lattice model (posit). Main's Definition and Lemma 1 (Main:42, :48) define C_V as the observer's finitely many distinguishable visible states; identifying it with all sites of a region is Main:226's and Main:300's choice, not a consequence of Lemma 1 | Yes for any lattice region of radius above about 2e6 m against the horizon's A/4, and above about 17 l_p against its own boundary area (§4). Not determined by these inputs if C_V is read as an observer capacity not tied to a lattice region: the trace then gives no conclusion either way |
| I1 | L_H, the horizon radius | Main:226 ("the cosmological horizon, of radius L_H"); r5 uses R_H = c/H0 ~ 1.37e26 m | Empirical (calibrated from the measured H0). Main does not fix which horizon (Hubble radius or event horizon) | Yes. The ratio log\|C_V\|/(A/4) is linear in L_H (§2), so any horizon choice within a factor of 1e59 keeps it above 1 |
| I2 | eps, the discreteness scale (lattice spacing) | Main:226: "an assumed discreteness scale eps of the order of the Planck length". Book ch07:76–78 (FULL:1943–1945 mirror): eps = 2 sqrt(sigma) l_p, lattice spacing sqrt(3/2) eps = sqrt(6 sigma) l_p on the single-link reading; sqrt 6 l_p at sigma = 1. Main §4.3 (Main:712–714) treats finiteness of C_V as stipulated and the cell volume as a separate hypothesis (Main:48) | Posit in Main ("assumed"); in the book a calibrated value, fixed for given sigma by the gap equation with measured hbar as input. sigma is assumed | Yes for every lattice spacing a <= 1.16e20 l_p (about 1.9e-15 m), in every variant of §3, including the variants eps = l_p, 2 l_p, sqrt(6 ln 2) l_p and sqrt 6 l_p |
| I3 | q, the number of values of a site variable | Ledger (xiii) (Main:738): "a previous and a current value in a finite abelian group", the §3.2 update "being its instance with q = 2"; Main:296 (q = 2, F_2) | Posit of the selected lattice model (ledger (xiii): "not derived and not an axiom of OI"). q >= 2 holds for any site carrying a distinction; q = 1 would give a site with no configurations to count, and the characterization theorem assumes \|C_V\| >= 2 (Main:115) | Yes. log\|C_V\| is increasing in q; q = 2 is the least case, used in every bound below |
| I4 | Two values per site (previous and current) | Ledger (xiii) (Main:738); Main:300: s = dim V = 2\|R\|, so C_V = F_2^{2\|R\|} in the selected model, counting both values | Posit (xiii). The question in PLAN §2, whether C_V counts both values or the current value only, is answered by Main:300 for the selected model: both | Yes. Not load-bearing: the target bound uses #sites * ln q, one value per site. Counting both doubles log\|C_V\| (k = 2 below); counting the current value only (k = 1) keeps every conclusion |
| I5 | C_V is a full product of local configuration spaces | Ledger (viii) (Main:738): "the configuration space is identified with a product of local configuration spaces over a set of sites"; Main:300: C_V = F_2^{2\|R\|} | Posit (viii); ledger (viii) states that "the dynamics alone has not been shown to select the identification" | Yes for any non-product C_V whose log-cardinality keeps an average above about 1.5e-60 nats per site (§4). Not for a C_V whose log-cardinality grows no faster than the boundary area: that structure is the alternative the cardinality reading would need, and (viii) excludes it |
| I6 | A/4, the comparison bound | r5 §3: S_boundary = A/4 ~ 2.3e122, with A the area of the horizon of radius R_H, in Planck units (A/(4 l_p^2), nats) | Standard (Bekenstein–Hawking form; external) | Not an input of log\|C_V\|. Its value is checked in §2 |
| I7 | \|C_V x C_B\| >= \|C_V\| | r5 §3 ("contradicted by C_V alone") | Elementary (C_B non-empty) | Holds for any non-empty C_B |

## 2. Arithmetic at r5's point values

Write x = R/l_p, the horizon radius in Planck lengths, a for the lattice spacing, and k for the
number of values counted per site (k = 1 current only; k = 2 both). For a ball of radius R:

- #sites N = (4 pi/3) (R/a)^3 = (4 pi/3) x^3 (l_p/a)^3;
- log|C_V| = k N ln q (full product, I5);
- A/4 = 4 pi R^2 / (4 l_p^2) = pi x^2;
- ratio rho := log|C_V| / (A/4) = (4/3) k ln q x (l_p/a)^3.

The ratio is linear in x and cubic in l_p/a, and pi cancels. With Main:226's cube count
N = (R/a)^3 instead of a ball, rho = k ln q x (l_p/a)^3 / pi.

Point values, r5's inputs (R = 1.37e26 m; l_p = 1.616255e-35 m):

| Quantity | Hand value | r5 figure | Agreement |
| --- | --- | --- | --- |
| x = R/l_p | 8.476e60 | — | — |
| x^3 (Main:226's (L_H/eps)^3, eps = l_p) | 6.089e182 | "~ 10^183" (Main:226) | Yes, to order of magnitude |
| N, ball, a = l_p | 4.18879 x 6.089e182 = 2.551e183 | 2.6e183 | Yes, within rounding |
| N, ball, a = sqrt 6 l_p | 2.551e183 / 14.697 = 1.736e182 | 1.7e182 | Yes |
| log\|C_V\|, q = 2, k = 2, a = l_p | 2.551e183 x 1.386294 = 3.536e183 | 3.6e183 | Yes, within rounding |
| A/4 = pi x^2 | pi x 7.185e121 = 2.257e122 | 2.3e122 | Yes |
| rho, q = 2, k = 2, a = l_p | (8/3)(0.693147)(8.476e60) = 1.567e61 | 1.6e61 | Yes |

The r5 ratio of about 1.6e61 is the value at q = 2, k = 2, a = l_p. Across the variants r5 names,
log|C_V| at q = 2 runs from about 1.2e182 (k = 1, a = sqrt 6 l_p) to about 3.5e183 (k = 2,
a = l_p), and rho from about 5e59 to about 1.6e61; r5's "about 1e183" is an order-of-magnitude
summary of that range. This is noted, not an error.

## 3. Exact rational lower bounds

Bounds used, each checkable by hand:

- ln 2 > 2/3, since e^2 < 8: e < 2.72 gives e^2 < 7.3984 < 8.
- pi > 3, so 4 pi/3 > 4; pi < 22/7.
- 6^{3/2} < 14.7, since 14.7^2 = 216.09 > 216.
- x > 7.4e60 for any R >= 1.2e26 m and l_p <= 1.6163e-35 m: 1.2/1.6163 = 0.74244 > 0.74. The
  bracket R >= 1.2e26 m is chosen here to cover the usual range of measured H0 (c/H0 for
  H0 <= 77 km/s/Mpc); it is not a corpus value.

Lower bounds on rho, every case at q = 2 and k = 1 (current value only), the least case of I3 and I4:

| Case | Bound | Value |
| --- | --- | --- |
| Ball, a = l_p | rho > (4/3)(2/3)(7.4e60) = (8/9)(7.4e60) | > 6.5e60 |
| Ball, a = sqrt 6 l_p | rho > 6.57e60 / 14.7 | > 4.4e59 |
| Cube count (Main:226 form), a = sqrt 6 l_p | rho > (2/3)(7.4e60) / ((22/7)(14.7)) = 4.933e60 / 46.2 | > 1.0e59 |

So log|C_V| > A/4 with a margin above 1e59 in every case, and log|C_V| >= #sites * ln q holds by
I5 (product) and I4 (at least one value of q >= 2 per site). With k = 2 every bound doubles.

## 4. Sensitivity (how far each input can move)

- **Lattice spacing (I2).** rho >= 1 in the weakest form (cube count, k = 1, q = 2) iff
  (a/l_p)^3 <= ln 2 * x / pi. With ln 2 > 2/3, x > 7.4e60 and pi < 22/7:
  the right side exceeds (2/3)(7.4e60)(7/22) = 1.5697e60, so the conclusion holds whenever
  (a/l_p)^3 <= 1.5697e60, in particular for every a <= 1.16e20 l_p (1.16^3 = 1.5609), about
  1.9e-15 m. This is a sufficient range, not the exact threshold. eps = l_p,
  2 l_p (sigma = 1), sqrt(6 ln 2) l_p (sigma = ln 2, the per-mode maximum at q = 2) and sqrt 6 l_p
  (sigma = 1, single-link reading) all lie far inside this range.
- **Horizon radius (I1).** rho is linear in x. A horizon radius smaller by any factor up to about
  1e59 keeps rho > 1 at a = sqrt 6 l_p.
- **Region size (I0).** Against the fixed horizon bound pi x^2 with x < 9.3e60 (R <= 1.5e26 m), a ball
  of radius r at a = sqrt 6 l_p, k = 1, q = 2 has log|C_V| > A/4 once
  (r/l_p)^3 >= (9/8)(14.7)(9.3e60)^2 = 1.430e123, that is r >= 1.13e41 l_p, about 1.8e6 m. Against
  its own boundary area, rho > 1 once r/l_p >= (9/8)(14.7) = 16.5, about 17 l_p: the ordinary
  volume-versus-area excess of a site-factorized lattice.
- **Product structure (I5).** log|C_V| >= A/4 iff the mean entropy per site s-bar = log|C_V| / N
  satisfies s-bar >= (A/4)/N = (3/4)(a/l_p)^3 / x. At a = sqrt 6 l_p and x > 7.4e60 this is below
  (3/4)(14.7)/7.4e60 = 1.49e-60 nats per site. A non-product C_V reverses the conclusion only if it
  removes all but about that fraction of the log-cardinality, that is, if its log-cardinality scales
  at most like the boundary area. A C_V whose log-cardinality is extensive with a positive density
  independent of the region keeps the conclusion. Whether a particular constrained C_V (for example
  one with gauge constraints) is of that kind is not checked here.
- **q and k (I3, I4).** Increasing in both; q = 2, k = 1 is the least case used above.

## 5. Outcome (PLAN §7 vocabulary)

**INCONCLUSIVE at the verification standard; no error found at model-review level.**

- No step of the arithmetic failed. Every r5 E3-VOL figure is reproduced within rounding (§2), and
  the conclusion "log|C_V| exceeds A/4" holds with a margin above 1e59 in every case of §3.
- Each input traces to the source r5 names, with the status in §1. The PLAN §2 question on I4 is
  answered by Main:300 for the selected model: C_V counts both values. That factor is not
  load-bearing.
- The outcome is not VERIFIED. The work is independent model review, the level below any level the
  plan accepts for VERIFIED (PLAN §1, §7); no independent human check was made.
- The step not confirmed at the verification standard is the whole of this record, for that level
  reason. Separately, I0, I2, I3, I4 and I5 are posits or modelling identifications of the selected
  lattice model. A verification can confirm that they are the inputs and that the conclusion
  follows from them; it cannot confirm the inputs. The statement therefore remains conditional on
  ledger (viii) and (xiii), on Main:226's identification of the visible sector with the
  horizon-bounded lattice region, and on a lattice spacing below about 1e20 l_p.
- Consumers (the E3-VOL unit, #1245) carry it as a named condition with those hypotheses.

## 6. Does not establish

- That the inputs are true. Ledger (viii) and (xiii), q, the lattice spacing and the identification
  of the visible sector with the horizon-bounded lattice region are posits or modelling choices of
  the selected lattice model; this record checks their sources and the conclusion's dependence on
  them, not their truth.
- That E3 is false, that a holographic bound fails physically, or which reading of E3 (cardinality
  or entropy) the corpus should adopt. It bears on the cardinality reading only within the selected
  lattice model.
- Anything for a C_V read as an observer capacity not tied to a lattice region (I0), or for a
  non-product C_V whose log-cardinality is not extensive (I5).
- That r5's other results (R1, R2, Q1–Q4), or the site list of the E3-VOL correction, are correct.
  The site list is settled by the E3-VOL unit's own §A.25 grep at current `main` (PLAN §6 item 3).
- Independent human verification, a kernel proof or a statement-faithfulness review of anything.
- Any change of status, of any manuscript, record, registry or Issue.

## 7. References to content not on `main` (§A.42 item 8)

| Reference | Claim it accompanies | Classification |
| --- | --- | --- |
| Plan VERIF-R2 rev2 at `bbe63ed4`, branch `research/targeted-verif-20261130` | The target statement, the route, the evidence levels and the outcome vocabulary | Support off `main`: a gap until the plan lands. It defines the method only; no result here uses its content as a premise |
| Owner execution authorization, #1216 comment 7276209144 and #1245 comment 7276206430 | Authority to execute | Provenance of authority |
| CODATA l_p = 1.616255e-35 m; c; the H0 bracket of §3 | Point values and the bound x > 7.4e60 | External values, stated where used; the conclusions hold over the stated brackets |

Every repository commit cited as support (`73341899`, `e2e2a623`) is reachable from `main`.
