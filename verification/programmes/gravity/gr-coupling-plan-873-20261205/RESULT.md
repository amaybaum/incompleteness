# GR-PLAN (#873): result of the paper-only pass N1–N6

**Standing.** Author record of a single depth-first paper-only pass through `PLAN.md` (commit
`dbebc402`), which is unchanged. WIP / UNVERIFIED. Every argument marked [EA-here] is the author's,
derived on paper here, not independently reviewed and not kernel-checked. No computation or data
analysis was run; arithmetic on recorded numbers was checked by hand. No premise is adopted, no reading
is selected, and no manuscript, Lean module, registry, Issue or BTFR-z label is changed.

- **Authority.** Owner decision #914 c.7435271057, owner `amaybaum`, given in session on 2026-12-05 at
  about 08:55Z. Quoted:

  > I adopt the proposed owner authorization in full.
  >
  > Approve paper-only execution of all four independently reviewed investigations in parallel:
  >
  > - H-ARCH at 45277fb3.
  > - PUR at 27657ed6.
  > - C-MENU at f833a84d.
  > - GR at dbebc402.
  >
  > Retain all stated scientific qualifications and dependencies.
  >
  > Confirm the 2σ threshold for GR as a prospective observational-test criterion, not an empirical exclusion.
  >
  > Accept the BORN-SEL blocker at e16b7398. Retain the C1/C2 deferrals unchanged.
  >
  > Prepare the proposed book corrections for separate approval. Do not modify the manuscripts yet.
  >
  > Obtain one independent result review per investigation.
  >
  > Continue the existing merge queue independently.
  >
  > Introduce no new foundational premises. Maintain all existing scientific gates, holds and deferrals.
  >
  > Physical measurement sourcing remains NOT PASSED.
  >
  > Minimize unnecessary verification and procedural complexity.

  The adopted authorization's GR clause, as presented to the owner in the same session: "For GR:
  conduct the bounded literature step first; pursue lattice–expansion reasoning only to the first
  unsupported physical link; proceed with work independent of #1760 and #1761 while awaiting their
  preservation; distinguish predicted observational differences from established empirical
  exclusions." and "No additional computation or foundational premise adoption is authorized."
  Qualifications applied here: (1) bounded literature step first,
  from the corpus's own citations, no web access; (2) the lattice–expansion reasoning only as far as the
  first unsupported physical link, with no expansion or coupling assumption introduced to complete a
  derivation; (3) conclusions that depend on content of #1760 (`prep/sci-preservation-20261205`) or
  #1761 (`prep/gravity-preservation-20261205`) are reserved until it lands; (4) the 2σ threshold is a
  prospective test criterion, not an empirical exclusion; (5) on the BTFR-z tension, name the physical
  premise it challenges and do not adjust the prediction.
- **Snapshot.** D as in `PLAN.md`: `main` at `35580d262a98be35df0b6903ae444d07a1688c40`. `GR:n` is line
  `n` of `papers/GR.md` at D (identical at `dbebc402`).
- **Goal link (§A.47).** As in `PLAN.md`: #873, items (i)–(iii). Not revised.
- **Basis tags.** Each verdict carries **[main]** when it rests only on content reachable from `main`, or
  **[reserved: #1760]** / **[reserved: #1761]** when it uses content held only on that branch. A reserved
  part is stated for the owner and is not a conclusion until the branch lands. G3-SCOPE (`31c181ff`,
  off `main`, owner-accepted) supplies the 𝓘 labels; no verdict here depends on them.
- **Layers.** [EA-here] paper derivation here; [P-rec] reading of a record; [O] literature cited in the
  corpus; [E] a published measurement as the corpus records it, marked raw/direct or inferred (§A.24).

***

## 0. Bounded literature step (qualification 1)

Search of `papers/`, `book/` and `verification/` for sources bearing on the §7 rows (wide binaries,
galaxy–galaxy lensing, high-z RAR, variation of G, resolved high-z curves):

| Row | Sources cited in the corpus | What the corpus records of them |
|---|---|---|
| High-z BTFR | Übler et al. 2017; Lelli et al. 2016a, 2019; McGaugh et al. 2024; Nestor Shachar et al. 2023 | Fit values and per-galaxy tables in the BTFR-z record [reserved: #1760]; McGaugh 2024 qualitatively at GR:516 |
| Resolved high-z curves | Genzel et al. [23, 24] | "declining at > 3σ significance relative to local spirals" (GR:514); no slope values or errors |
| Local RAR | McGaugh, Lelli & Schombert [22] | g† = (1.20 ± 0.02 ± 0.24) × 10⁻¹⁰ m/s², scatter 0.13 dex (GR:482, :524) |
| Milky Way outer curve | Jiao et al. [25] | Keplerian decline 19–26.5 kpc; flat curve rejected at 3σ (GR:514); no circular velocities with errors |
| High-z RAR | none | — |
| Galaxy–galaxy lensing | none | — |
| Wide binaries | none | — |
| Variation of Gm²/(ħc) | Uzan11 (Living Rev. Relativ. 14, 2); HM18 (lunar laser ranging) | LAT-EXP CHECKPOINT-S2:57–58, :75: HM18's Ġ/G estimate, and S2-R2: any Ġ/G test compares a gravitational with a non-gravitational timescale and so uses a gravitational response law |

No source was fetched. Rows with no corpus source stay NOT-SCORABLE-IN-CORPUS (N4).

***

## N1. A0-STATUS: is a₀(z) = cH(z)/6 necessary given `main`?

Link table (GR:470–512) [P-rec, main]:

| # | Link | Source | Support |
|---|---|---|---|
| L1 | T_dS = ħH/(2πk_B) on the boundary | GR:470, :472; §3.2, §8.5 | Named hypotheses H-count, H-slope, H-frame, H-Hawking, local boost structure, symmetric rates (GR:470, :88). G3-SCOPE: T_cl and β_E contain 𝓘2 (off `main`) |
| L2 | Scope of L1: calibration stated on exact de Sitter | GR:56, :470 | Stated restriction; L1 is used at today's H₀ and at H(z) (GR:472, :512), both off exact de Sitter |
| L3 | Q = M_Bc² delivered as heat | GR:470 | Local assumption; "the same coupling map G3 names as open" |
| L4 | Clausius ΔS = Q/T, quasi-static | GR:474–476 | Exact algebra given L1, L3; quasi-static premise (see N3) |
| L5 | Factor (d − 3)/[(d − 2)(d − 1)] = 1/6 | GR:478–482 | Import (Verlinde [20]); 𝓘4 in G3-SCOPE |
| L6 | The acceleration scale is cH | GR:478 | Part of the Verlinde import ("natural Hubble acceleration scale") |
| L7 | Deep-MOND law g = √(g_B a₀); radial ν | GR:486, :492–508 | "the assumed displacement law"; Tier 2 conditional; ν solution-specific |
| L8 | H(z) = H₀E(z), flat, supplied | GR:512 | Supplied background (𝓘3 in G3-SCOPE); H₀ measured (class E) |
| L9 | Extension of L5–L7 to each epoch | GR:512 | "On extending the conditional radial law to the supplied flat cosmological background" |

GR:470 and GR:510 state that the values of a₀ and v⁴ "do not contain Step 1's ΔS". The number a₀(z)
therefore depends on L5, L6, L8, L9 (and L7 for v⁴); L1, L3 and L4 condition the motivating chain and
do not enter the value.

**Verdict N1: CONDITIONAL{L1 named hypotheses; L3 open coupling map; L5–L6 import; L7 assumed law;
L8 supplied background; L9 extension} + SCOPE-CONFLICT{GR:472 with GR:480 and GR:512 ; GR:56}.** [P-rec; main.]
The scope conflict: GR:472 sets the reservoir at T_dS = ħH/(2πk_B), and GR:480 evaluates the chain at
today's H₀ and GR:512 at H(z), both off exact de Sitter, while GR:56 restricts that calibration to exact de Sitter and gives
T_A ≈ 0.775 ħH/(2πk_B) for flat FLRW today, adding "the two must not be conflated". The conflict reaches
the number a₀(z) only through the identification of N3 item 2. Classification: CONFIRMING (it restates
`PLAN.md` §3 with the scope pair added). Not NECESSARY, so N2 proceeds.

***

## N2. BTFR-z attribution

**Object.** A zero-point difference at fixed velocity V between two epochs, for a fixed-slope relation:
P = log M(epoch 2) − log M(epoch 1). Asymptotic form from GR:488; forward form with the peak circular
velocity within r ≤ k·R of an exponential disk of scale R under g = g_N ν(g_N/a₀) (GR:506). The
definition of T2, its bins and recorded numbers come from the BTFR-z record [reserved: #1760]; the
algebra below uses only GR §7.3 and is stated for the generic object [main].

**N2.1 Asymptotic form [EA-here, main].** From v⁴ = GM_B a₀, at fixed V,
P_asym = −log[a₀(z₂)/a₀(z₁)]. Write a₀ = λ·X(z), with λ any epoch-independent factor (the 1/6, H₀, an
epoch-independent heat fraction if one multiplied a₀) and X the epoch scaling. Then
P_asym = −log[X(z₂)/X(z₁)]: λ cancels exactly. Control: X constant gives P_asym = 0.

**N2.2 Forward form: dependence on the absolute scale [EA-here, main].** By dimensional analysis the
model has the scales G, M, R, a₀ and r_obs = kR only, so at fixed V and shape
M = (V²R/G)·h(x), x = a₀R/V², for one function h per (geometry, ν).

*Lemma.* If ν is nonincreasing and F(y) = √y·ν(y) is nondecreasing, then
−1 ≤ d log h/d log x ≤ 0.
*Proof.* (a) At fixed M and R, raising a₀ lowers y = g_N/a₀ and so raises g = g_N ν(y) at every radius;
v_peak rises, and restoring V lowers M: d log h/d log x ≤ 0. (b) Under (a₀, M) → (λa₀, M/λ), λ > 1,
the product g_N a₀ is unchanged and y → y/λ², so g = √(g_N a₀)·F(y) → √(g_N a₀)·F(y/λ²) ≤ g at every
radius. v_peak does not rise, and since g increases with g_N at fixed a₀, restoring V needs
M ≥ M_old/λ: x·h(x) is nondecreasing, d log h/d log x ≥ −1. ∎
Both forms in the forward model satisfy the hypotheses: simple ν, F = (√y + √(y + 4))/2; RAR form,
F = u/(1 − e^{−u}) with u = √y, whose derivative has numerator 1 − (1 + u)e^{−u} > 0. The proof is
pointwise in g_N ∝ M, so it holds for the spherical and the thin-disk geometry.

*Consequence.* With A_i = a₀(z_i) and R_i the bin scale lengths,
P_vmax = log(R₂/R₁) + log h(x₂) − log h(x₁), and log(x₂/x₁) = log(A₂/A₁) + log(R₂/R₁). By the Lemma,

  **P_vmax lies between log(R₂/R₁) and −log(A₂/A₁) = P_asym, for every value of λ.**

So P_vmax depends on the absolute scale (it is not CANCELS), but only within that interval; the limits
are approached for λ → 0 (Newtonian, the pure size term) and λ → ∞ (deep-MOND, P_asym).

*Controls (§9 of the plan).* Deep-MOND limit: the interval's end P_asym is the λ → ∞ limit. Constant-a₀
null: A₂ = A₁ and R₂ = R₁ give the degenerate interval {0}. Against the record's numbers
[reserved: #1760], used as a check of the Lemma and not re-scored, with the Übler bin sizes R₁ = 4.8 and
R₂ = 4.0 kpc, log(R₂/R₁) = −0.079 dex. PREREG §2.2 values, frozen at nominal z = 0.9 and 2.3: OI forward
−0.208 ∈ [−0.313, −0.079]; constant-a₀ forward −0.058 ∈ [−0.079, 0]. Amendment 1 §2 values, at the bins'
median redshifts 0.900 and 2.228: Hayward–Kodama P_vmax −0.096 ∈ [−0.136, −0.079]; event horizon
−0.092 ∈ [−0.116, −0.079]. All green.

*Corollary [EA-here].* In general P_vmax ≤ max{log(R₂/R₁), P_asym} [main]. For any a₀ nondecreasing
in z between the two epochs, P_asym ≤ 0, and if in addition R₂ ≤ R₁, P_vmax ≤ 0. The condition R₂ ≤ R₁
holds for the T2 bins only through the Übler sizes, 4.0 against 4.8 kpc [reserved: #1760]. For each of
the three horizon readings in the records (Hubble, Hayward–Kodama T_A, event horizon), a₀ increases
between z ≈ 0.9 and 2.3 (amendment 1 §2), so for those bins P_vmax ≤ log(R₂/R₁) = −0.079 dex whatever
the 1/6, H₀ or any other epoch-independent factor [reserved: #1760]. With R₂ ≤ R₁, a forward prediction
at or above a value O > 0 requires P_asym ≥ O, that is a₀(z₂)/a₀(z₁) ≤ 10^{−O} [reserved: #1760].

**N2.3 Link labels.** One link varied at a time within the alternatives on `main` or in the preserved
records:

| Link | P_asym | P_vmax | Basis |
|---|---|---|---|
| Factor 1/6; H₀ (67.4–73, GR:482) | CANCELS | BEARS, confined to the N2.2 interval | main |
| Heat fraction Q/(M_Bc²) | CANCELS (absent from a₀ and v⁴, GR:470, :510) | CANCELS (absent) | main |
| Ω_m of the supplied background | BEARS (small; ±0.003 dex in the record) | BEARS (within band) | main; size reserved: #1760 |
| Horizon reading of X(z) (Hubble, T_A, R_E) | BEARS | BEARS | main (GR:56; G3-HOM §3.4) |
| Instantaneous against lagged tracking | BEARS | BEARS | main (GR:512, :530, :536) |
| ν form; geometry | CANCELS | BEARS, within the interval | main |
| Bin scale lengths R_i (light-weighted R_e; R_d = R_e/1.678 for all baryons) | CANCELS | DATA-CHAIN; sets the interval's upper end | reserved: #1760 |
| Gas scaling relation; SED masses and IMF; pressure-support correction; selection | DATA-CHAIN (observed side) | DATA-CHAIN | reserved: #1760 |
| High-z D_L background; velocity definition | DATA-CHAIN, cancels in a same-sample difference (σ_H0 = σ_vdef = 0 for T2 in the record) | as P_asym | reserved: #1760 |

The radial-law form (L7: deep-MOND limit v⁴ = GM_B a₀ and the ν family of the Lemma) is held fixed
throughout the attribution; only the alternatives listed are varied.

**Verdict N2.** BEARS set: the epoch scaling of a₀ (horizon reading, tracking, Ω_m) for both forms; for
P_vmax also the absolute scale, ν and geometry, each confined to the N2.2 interval. CANCELS set (P_asym):
the 1/6, H₀, the heat fraction, ν, geometry, sizes. DATA-CHAIN: the mass, velocity and size inputs.
[EA-here; the generic algebra main, its application to T2 reserved: #1760.] No data re-scored; no
BTFR-z label changed; the attribution does not soften the preregistered label "excluded" that T2
gives GR §7.3 as written.

The plan's remainder items: (i) decided, NEW: the absolute a₀ moves P_vmax only within
[P_asym, log(R₂/R₁)]; (ii) decided, CONFIRMING: Q/(M_Bc²) is absent from both predictions as GR
writes them, so its epoch-independence does not reach T2; (iii) decided, ELABORATING: the most
favourable forward value under any absolute scale is the pure size term, a DATA-CHAIN quantity.

**Qualification 5: the premise the BTFR-z tension challenges [reserved: #1760 for the numbers].** With
the record's O = +0.185 dex, the observed sign is opposite to the predicted sign of every reading with
a₀ nondecreasing in z, in both forms; this includes constant a₀ in the forward form. What separates the
Hubble reading from constant a₀ is the magnitude of the increase. The premises the outcome bears on are
therefore jointly: (P-EXT) GR:512's extension premise, that the critical acceleration of a galaxy at
redshift z is set by the horizon scale of that epoch, so that a₀ increases with z; and (P-DATA) that the
inferred baryonic masses, peak velocities and sizes are unbiased between the two epochs. One sample
cannot apportion the outcome between them. It does not bear on the 1/6, on H₀ or on the normalisation of
Q in P_asym. In P_vmax the 1/6 and H₀ cannot reverse the sign of O − P. Over the range on `main`
(H₀ from 67.4 to 73, GR:482) they move P_vmax within the record's ±0.011 dex model band, which shifts
the forward z by at most about 0.1, and the forward label is unchanged. Over an unrestricted absolute
scale the forward label would depend on them: in the Newtonian limit P_vmax → log(R₂/R₁) = −0.079 dex,
giving z ≈ (0.185 + 0.079)/0.117 ≈ 2.26, "in tension" rather than "excluded" under the record's rule
(stated to show the dependence; no label is changed). The radial-law form L7 is held fixed. Selecting a slower reading is barred
(amendment 1 §2; §A.29), and all three readings in the records give P ≤ 0 regardless. The prediction is
not adjusted.

***

## N3. Hidden assumptions in the epoch extension

| Item | Where stated or used | Label | Basis |
|---|---|---|---|
| 1. Instantaneous tracking of H(z) | Used in the formula of GR:512 and tests GR:520, :522; the word "instantaneous" appears only off `main` (BTFR-z PREREG:78; amendment 1 §1) | HIDDEN (the physical condition) | main; off-`main` wording reserved: #1760 |
| 2. Temperature on a non-Killing horizon, and what a₀ is proportional to off de Sitter | GR:472 uses T_dS at real H; GR:56 restricts it; GR:510 states a₀ is the imported factor times measured H; G3-HOM §3.4 reads a₀ ∝ temperature | HIDDEN | main |
| 3. Epoch-independence of Q = M_Bc² | GR:470 states it without epoch restriction; not used by a₀ or v⁴ (GR:510) | STATED | main |
| 4. Epoch-independence of the 1/6 | GR:478: depends on d only | STATED; its derivation's de Sitter context reduces to item 2 | main |

**Item 1 [EA-here, main].** Step 1 is quasi-static (GR:472: "a quasi-static process"). If T_dS is a
property of the hidden reservoir's state through H-slope's detailed-balance reading, and the C2 mixing
time τ_B of GR:48 is read as the time the reservoir takes to re-equilibrate, then using T_dS at the
instantaneous H(z) needs the reservoir to equilibrate faster than its temperature changes:
τ_B·|d ln H/dt| ≪ 1. In flat matter-plus-Λ backgrounds d ln H/dt = −εH with ε = (3/2)Ω_m(z). The slow-bath
input of GR:48 takes τ_B ~ H⁻¹ (and GR:460, :484 attach the memory effect to it), so τ_B|d ln H/dt| ~ ε:
0.47 today, 1.14 at z = 0.9 and 1.41 at z = 2.23 (Ω_m = 0.3153). The chain needs
τ_S ≪ τ_B ≪ (εH)⁻¹; under GR:48's order-of-magnitude input the second inequality fails at O(1) at the
epochs a₀(z) is applied to. Label HIDDEN, not CONFLICTS: GR:48 states an order of magnitude for an
example, not a value the chain asserts. *Kinematic alternative.* GR:144 states that "the KMS
temperature parameter is fixed kinematically by κ; whether the emergent state belongs to that KMS class
is state-dependent, and which class it occupies is H-spectrum". On that reading the temperature
parameter tracks H with no lag, and the open question becomes whether the state belongs to the KMS class
at each epoch, not a relaxation time. Either way the condition is used and not stated, so the label is
HIDDEN. **NEW.** Assumption-watch marker AW-GR-1: if τ_B is the reservoir's re-equilibration time, any
use of a quasi-static boundary relation at a changing H needs τ_B|Ḣ/H| ≪ 1, which τ_B ~ H⁻¹ does not
supply; on the kinematic reading, it needs KMS-class membership at each epoch (H-spectrum).

*Skeptical pass on the reading favourable to OI (that lag relieves T2) [EA-here].* Scope: linear
first-order relaxation of a₀ toward cH(z)/6, a modelling choice (GR:536 relaxes δ_E, not a₀). For
relaxation toward a decreasing target, ȧ₀ = (cH/6 − a₀)/τ, a state at or above the target stays above it, so a₀ is
nonincreasing in time and increases with z; by the N2.2 Corollary the predicted sign stays ≤ 0. Only an
initial state below the target reverses this, and that initial condition is free (GR:536's C; GR:484
leaves the kernel uncomputed).

**Item 2 [EA-here, main].** In flat FLRW the apparent-horizon radius is exactly R_A = c/H (GR:56), so the
Hubble reading cH = c²/R_A is a length reading of the apparent horizon, with no temperature in it. It
coincides with 2πck_B T/ħ under the de Sitter form of T and differs from the Hayward–Kodama reading by
the factor |1 − ε/2|. GR as written makes a₀ proportional to H (GR:510, :512). The temperature reading
bears on a₀(z) only under the unstated identification a₀ ∝ 2πck_B T/ħ that G3-HOM §3.4 ("the record's
own temperature link") and BTFR-z amendment 1 (a₀ ∝ surface gravity) use. **ELABORATING.** Consequence for
`PLAN.md` §4 item 1, under maximum skepticism: T2 tests the off-de-Sitter temperature law (G3-OFFDS's
minimal discriminating input) only conditional on that identification; under GR's stated a₀ ∝ H it
tests a₀ ∝ H(z) and not a temperature law.

**Admissibility of the alternative completions (rule of `PLAN.md` N3).**

| Completion | (i) fixed by a criterion on `main` without BTFR-z data | (ii) prediction beyond T2 | (iii) no free parameter | Label |
|---|---|---|---|---|
| Hubble / de Sitter form | Yes: GR:512 states it | a₀(0) = cH₀/6; r_M(z); test (i) slopes (GR:512, :520) | Yes | ADMISSIBLE-FOR-TEST (the KMOS³D sample is spent) |
| Hayward–Kodama T_A | No: GR:56 fixes the formula for T_A and names a Kodama–Hayward treatment as what an FLRW extension would require, but no statement on `main` makes a₀ ∝ T_A | a₀(0) lower by 0.115 dex (G3-HOM §3.4) | Yes, given the supplied background | REJECTED-ADJUSTABLE (fails (i) only); admissible only conditional on a₀ ∝ T, which is not on `main` |
| Event horizon, T = ħc/(2πk_B R_E) | No: GR:40, :56 fix the surface, but no statement on `main` gives a temperature on R_E | a₀(0) lower by 0.059 dex; R3's w(z) (G3-HOM) | Yes, given the full supplied history | REJECTED-ADJUSTABLE (fails (i) only) |
| Lagged response | No: kernel uncomputed (GR:484); GR:536 illustrative | — | No: τ and initial condition free | REJECTED-ADJUSTABLE |

An admissible label adopts nothing (§A.50 item 6). G3-OFFDS 2.1 shows the de Sitter form and T_A as the
temperatures of the Cai–Kim and Kodama–Hayward first laws respectively [reserved: #1761]; the table does
not use it.

**Verdict N3.** Items 1 and 2 HIDDEN, items 3 and 4 STATED; no CONFLICTS. Only the Hubble reading is
ADMISSIBLE-FOR-TEST. [EA-here + P-rec; main.]

***

## N4. Raw discriminator for a₀(z)

Clauses as in `PLAN.md` N4. σ_O is the published total precision; 2σ_O is a prospective design
criterion (qualification 4), and a row meeting it would be a predicted observational difference, not an
exclusion.

| Candidate | (i) raw/direct, or chain free of ΛCDM pipeline and gas scaling relation | (ii) ≥ 2σ_O from each competitor | (iii) from GR §7.3 without new premise | Label |
|---|---|---|---|---|
| High-z BTFR (KMOS³D) | Fails: gas from a depletion-time scaling relation; D_L from a ΛCDM background (BTFR-z PREREG §3) | Fails against the naive ΛCDM halo scaling: identical prediction, separation 0. Against constant a₀: asymptotic 0.311 > 0.233 dex; forward 0.142 < 0.233 dex (RESULT values at the bins' median redshifts, sensitivity section) | Yes | NON-DECIDING [reserved: #1760]; sample spent |
| Resolved high-z curve shape (Genzel et al.) | Line-of-sight velocities raw; the comparison needs baryon profiles and pressure support (GR:514) | Not checkable: the corpus records no slope values or errors (§0) | Yes, given each galaxy's baryon profile (data, not a premise) | NOT-SCORABLE-IN-CORPUS{per-galaxy baryon profiles, corrected circular velocities and errors for [23, 24]} [main] |
| High-z RAR | Inferred | No corpus source | Yes | NOT-SCORABLE-IN-CORPUS{any high-z RAR measurement} [main] |
| Local RAR, g† at z = 0 | Met: mass-to-light and measured HI, no ΛCDM pipeline or gas scaling relation | Fails: σ_O = 0.087 dex from (1.20 ± 0.02 ± 0.24), 2σ_O = 0.17 dex; Hubble against T_A differs by 0.115 dex, against the event horizon by 0.059 (ΛCDM) or 0.081 dex (G3-HOM §3.4). G3-HOM §3.4's criterion is the 1σ systematic band (+0.08/−0.10 dex), which the T_A shift lies outside; this clause's criterion is 2σ_O, which it lies within. The two statements are compatible | Yes: a₀(0) = cH₀/6 | NON-DECIDING [main] |
| Milky Way outer curve (Jiao et al.) | Jeans modelling and a baryon model; no ΛCDM pipeline | Not checkable: ratio ≥ 0.95 (OI, GR:514) against 0.86 (Keplerian), but no published errors on the ratio in the corpus | Yes, given the baryon model | NOT-SCORABLE-IN-CORPUS{Jiao et al. circular velocities with errors; Milky Way baryon model} [main] |
| Galaxy–galaxy lensing by lens redshift | Deflection raw/direct | No corpus source | Fails: no lensing map for the displacement (GR:530) | CONDITIONAL{lensing map}; also NOT-SCORABLE-IN-CORPUS [main] |
| Wide binaries | Raw velocities; acceleration comparison inferred, no ΛCDM pipeline | No corpus source | Fails: GR:492 states the restrictions for a static radial law, and GR §7.3 does not say whether g_B is the total or the internal field. With the Galactic field included in g_B the boost is small; without it, deep-MOND | CONDITIONAL{external-field rule for g_B}; also NOT-SCORABLE-IN-CORPUS [main] |

**Verdict N4.** No candidate is DECIDING within the corpus. [P-rec + O + EA-here arithmetic.] What the
negative branch adds beyond GR §7.3–7.4: at its published precision the local RAR cannot separate the
horizon readings, though they differ at z = 0; and the wide-binary prediction is undefined until the law
names its external-field rule: GR:492 limits restrictions (i)–(v) to a static radial law, a binary in
the Galactic field lies outside that scope, and GR does not say whether g_B is the total or the internal
field. ELABORATING (both points; the RAR numbers are from G3-HOM §3.4).

***

## N5. Shared inputs with the coupling gap

| Open coupling input | In the a₀(z) chain? | Label | T2 relation (N2) | Basis |
|---|---|---|---|---|
| Native stress/flux map (G3-CF) | Q = M_Bc² is "the same coupling map G3 names as open" (GR:470) | SHARED | CANCELS | main |
| W1-0 under AW-EI-1 | Not named. Step 1's heat Q presupposes a real conserved energy, so AW-EI-1 applies to Step 1, which does not enter a₀ | NOT-SHARED (marker) | — | main |
| λ, T^ref, Λ_* | Not used | NOT-SHARED | — | main |
| B_G | Not used | NOT-SHARED | — | content reserved: #1761 |
| Response law 𝓘1 | Newtonian g_B is its weak-field limit, used in Steps 3–4 | SHARED (weak-field limit) | CANCELS in P_asym; within the interval in P_vmax | main; 𝓘 label off `main` |
| Supplied background (𝓘3) | GR:512 | SHARED | BEARS (Ω_m, small) | main |
| Off-de-Sitter temperature law | G3-HOM Result names it; used in a₀(z) only via N3 item 2 | SHARED, conditional on a₀ ∝ T (not on `main`) | BEARS only under a₀ ∝ T | main; G3-OFFDS §6 reserved: #1761 |
| Off-de-Sitter energy functional | Not used | NOT-SHARED | — | main |
| Exchange law | Not named; Step 1's matter-to-boundary heat is not the attributed-component exchange of G3-HOM | NOT-SHARED | — | main |

**Verdict N5.** SHARED: the coupling map, the weak-field response, the supplied background, and the
off-de-Sitter temperature law (the last conditional on a₀ ∝ T). Marker AW-GR-2: an observational verdict
on a₀(z) constrains the temperature law only jointly with instantaneous tracking (N3 item 1), the
identification a₀ ∝ T (N3 item 2) and the DATA-CHAIN links (N2); it constrains the coupling map not at
all through T2, which cancels it. No standalone G3 verdict. [P-rec; main except where tagged.]

***

## N6. LE-C gravitational leg

Scope: the LE-C branch with per-epoch calibration. That branch rests on C-DRIFT and Q-L3, both
UNDECIDED (LAT-EXP VERDICT §2, §5); the first unsupported physical link is C-DRIFT. Neither is adopted,
and the algebra is conditional on both (qualification 2).

**Derivation [EA-here, main].** Gm²/(ħc) = (l_p/ƛ_C)², with ƛ_C = ħ/(mc) and l_p² = ħG/c³: a pure
length ratio. The calibration ħ = c³ε²/(4Gσ) is l_p = ε/(2√σ), and with ε_lat² = 6σl_p² (SM:222; LAT-EXP
EVIDENCE L6), (l_p/ε_lat)² = 1/(6σ), with no c in it. Under LE-C, ε_lat/ƛ_C ∝ a (LAT-EXP §1; a length
ratio, which LAT-EXP §9 C1 records as independent of the c condition). Hence

  Gm²/(ħc) = (ε_lat/ƛ_C)²/(6σ) ∝ a²/σ,  d ln(Gm²/ħc)/dt = 2H − d ln σ/dt.

- *The split s.* It enters only through c in sites per update, and the ratio contains no c, so s drops
  out. Examined; not a parameter of the rate.
- *σ(a).* GR:98: "The count does not fix σ", with σ ≤ ln q its only stated bound. The per-epoch
  calibration gives one relation per epoch between ε/l_p and σ, so it fixes ε/l_p only given σ. σ(a)
  is therefore free. The bound does not restrict compensation over the observed past: σ = σ₀a² with
  σ₀ ≤ ln q satisfies σ ≤ ln q for all a ≤ 1 and fails only for a > (ln q/σ₀)^{1/2} ≥ 1. This places
  the restriction of CHECKPOINT-S4:121 ("a bounded range of a only") entirely in the future.

*Controls.* LE-F (ε_lat/ƛ_C constant) at fixed σ: rate 0. Calibration not applied per epoch: no relation
between l_p and ε_lat at other epochs, so no rate is implied. Unit rescaling (C-UNIT): both factors are
dimensionless length ratios. All green.

**Verdict N6: PARAMETER-DEPENDENT{σ}.** The split s was examined and drops out. [EA-here; main.] The
comparison rule is not reached and no bound is compared; HM18 is the corpus-cited lunar-laser-ranging
input a DEFINITE label would use, and that use needs the gravitational response of OQ-2 (LAT-EXP S2-R2).
*Skeptical pass.* The freedom does not protect LE-C. A σ(a) chosen to cancel 2H is an adjustable variant
under §A.29, and at fixed σ the rate is definite (2H). Which σ(a) the substratum gives is the open
input. Classes: the rate 2H − σ̇/σ is CONFIRMING (CHECKPOINT-S4:120–121 give ∝ a² and the
compensation σ ∝ a²); that s drops out is ELABORATING (LAT-EXP §9 C1); that σ ≤ ln q does not constrain
past epochs is ELABORATING, bordering on CONFIRMING. No lower bound on σ was found in the corpus beyond
σ > 0.

***

## Productivity test and findings (§A.31)

The test of `PLAN.md` §5 is **met**, through (a) N2, (b) N3 item 1, (c) N4's negative branch, and (d) N6's
decided label.

| # | Finding | Class | Basis |
|---|---|---|---|
| F1 | The forward BTFR prediction lies between the size term log(R₂/R₁) and P_asym for every epoch-independent factor on a₀ (Lemma, N2.2) | NEW | main (algebra); application reserved: #1760 |
| F2 | P_vmax ≤ max{log(R₂/R₁), P_asym}; with a₀ nondecreasing in z and R₂ ≤ R₁, the predicted zero-point difference is ≤ 0 in both forms, and the three horizon readings give P_vmax ≤ log(R₂/R₁) | NEW | general bound main; sign part and R₂ ≤ R₁ reserved: #1760 |
| F3 | With L7 fixed, the BTFR-z outcome bears jointly on P-EXT and P-DATA; the 1/6, H₀ and the normalisation of Q cannot reverse its sign, and over H₀ = 67.4–73 leave the forward label unchanged | NEW | reserved: #1760 |
| F4 | If τ_B is the reservoir's re-equilibration time, quasi-static use of T(H(z)) needs τ_B|Ḣ/H| ≪ 1, while GR:48's τ_B ~ H⁻¹ gives τ_B|Ḣ/H| ~ ε(z) = 0.47–1.41; on GR:144's kinematic reading the open input is KMS-class membership (AW-GR-1) | NEW | main |
| F5 | For linear first-order relaxation of a₀ toward cH(z)/6, lag with an initial state at or above the target cannot reverse the predicted sign; the reversing branch needs a free initial condition | ELABORATING | main |
| F6 | The Hubble reading is c²/R_A exactly; the temperature reading reaches a₀ only through an unstated a₀ ∝ T, so T2 tests a temperature law only conditionally | ELABORATING | main |
| F7 | A binary in the Galactic field lies outside the static radial scope of GR:492, and GR does not say whether g_B is total or internal; wide-binary predictions are undefined | ELABORATING | main |
| F8 | Local RAR precision does not separate the horizon readings under 2σ_O = 0.17 dex (shifts 0.06–0.115 dex); compatible with G3-HOM §3.4's finding that the T_A shift lies outside the 1σ systematic | ELABORATING | main |
| F9 | N6, conditional on C-DRIFT and Q-L3: rate 2H − σ̇/σ (CONFIRMING); s drops out (ELABORATING); σ ≤ ln q does not constrain past compensation, and no lower bound on σ beyond σ > 0 was found (ELABORATING, bordering on CONFIRMING) | as stated per part | main |
| F10 | N1 link table and the scope pair GR:472/GR:56 | CONFIRMING | main |
| F11 | Q/(M_Bc²) absent from both T2 predictions | CONFIRMING | main |

**Axes (§A.23).** N1–N3 and N5 are consistency-axis. N4 produced no test, and N6 no label that reaches
data, so no correctness-axis movement. N2 moves no axis.

***

## Manuscript and record statements that may overstate (flagged, not edited)

1. `book/ch07-gravity.md`:274, mirrored at `book/The-Incompleteness-of-Observation-FULL.md`:2141: "The MOND
   scale depends on the Hubble parameter, so a₀(z) = cH(z)/6 increases with redshift." GR:512 states this
   only "on extending the conditional radial law to the supplied flat cosmological background". The book
   sentence drops that condition: conditional → unconditional for the extension step (the chapter's
   preamble keeps the chain itself conditional).
2. `papers/GR.md`:472 with GR:480 and GR:512: the reservoir is set at T_dS = ħH/(2πk_B), and the chain
   is evaluated at today's H₀ (GR:480) and at H(z) (GR:512), outside the exact-de-Sitter scope GR:56 gives
   that temperature (N1 SCOPE-CONFLICT). GR:470 lists the exact-de-Sitter calibration among the inherited
   conditions but does not state that the chain uses the de Sitter value off de Sitter. The book's Step 1
   (`book/ch07-gravity.md`:262) states "in a de Sitter background" and is not affected.
3. `papers/GR.md`:512, :520, :522: instantaneous tracking carries the unstated condition of F4. A hidden
   assumption, not an overstated claim.
4. `papers/GR.md`:494 ("No free parameters") holds within GR:492's static radial law; a subsystem in an
   external field (F7) is outside that stated scope. A scope limit, not an overstatement.
5. Already routed, not new: GR:516 "not yet statistically quantified" (`PLAN.md` §11).
6. Research records, not manuscript: G3-HOM §3.4 reads a₀ ∝ temperature as "the record's own temperature
   link", while GR:510 states a₀ is the imported factor times measured H (F6). LAT-EXP CHECKPOINT-S4:121's
   "bounded range of a" bites only on future epochs (F9). The LAT-EXP checkpoints are frozen; any
   correction is the owner's.

Any correction is the owner's decision (§A.25, §A.27); none is made here.

***

## Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| BTFR-z record, `prep/sci-preservation-20261205` at `c81224353450e9af6db9636a54712723e0ecddeb` (#1760) | T2 definition and numbers in N2, N4, F2–F3; N3 item 1 wording; N2 controls | Support off `main`: every use is tagged [reserved: #1760] |
| G3-OFFDS NOTE and G3 unit 2(b), `prep/gravity-preservation-20261205` at `54a5add3e134cf70d087b7783132a5494816a408` (#1761) | N3 aside (Cai–Kim and Kodama–Hayward temperatures); N5 rows B_G and temperature law | Support off `main` where tagged [reserved: #1761]; no verdict depends on it |
| G3-SCOPE PLAN at `31c181ff` | 𝓘 labels in N1 and N5 | Provenance for labels; no verdict depends on them |
| Owner decisions #914 c.7435271057, c.7434606745; #873 c.7282169876 | Authority | Provenance |

## Stop

The first stop condition was reached: every node closed. One depth-first pass, one writer. No node
needed a computation or new data analysis, so no SCOPE-STOP was issued; N6 stopped at the label without
reading a bound, as its rule requires. A fixed point is not claimed. An independent non-author result
review is next (`PLAN.md` §10).
