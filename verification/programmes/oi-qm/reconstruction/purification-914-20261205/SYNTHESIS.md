# Common physical dependencies of the ten missing reconstruction principles (paper-only synthesis)

Owner `amaybaum`, #914 comment 7432401153: "Prepare a concise synthesis identifying whether the ten missing reconstruction principles share common physical dependencies. Reuse the existing ledger and literature. Distinguish independent physical requirements from multiple mathematical consequences of the same requirement." **Goal link (§A.47):** #914 C-MENU / R-SEL line; decides how many independent premises the D2 "needs an additional premise" rows reduce to, not whether any should be adopted. No premise is proposed as adopted; no computation was run; no source was re-read on the network.

Inputs: `verification/programmes/oi-qm/reconstruction/regime-selection-914-20261205/` at branch head `c9823c62` (`01-R-SEL-RESULT.md`, `results/r-sel-classification.json`); `papers/Main.md` (posit ledger §4.5; §3.2 operational-reconstruction route; §3.4 purification Remark); `R/hobs-operational-purification-914-20261202/1-GEOMETRY.md`; kernel rounds `R/round-trb-1-transitive-body`, `R/round-og-1-orbit-generation`, `R/round-eff-1-effect-space`, `R/round-dim-1-dimension-selector`, `R/round-comp-1-composite-interface`. Evidence tags: **[K]** kernel-checked in the cited round; **[C]** paper argument in the corpus; **[L]** standard literature statement recalled from memory, not re-read; **[S]** this synthesis's own sketch, unreviewed; **[Q]** conjecture.

## 1. The ten rows

The JSON's finite-form D2 entries classed "needs an additional premise" number exactly ten. Two further rows (continuous reversibility; finiteness) need an additional premise only in limiting form and are not among the ten.

| # | Principle | Route(s) | D2 class (finite) | Premise named in the record |
|---|---|---|---|---|
| 1 | Limiting frequencies | Hardy 1 | needs premise | unbounded independent repetition |
| 2 | Simplicity, $K(N)$ minimal | Hardy 2 | needs premise | minimality over theories; bare finite OI selects no theory |
| 3 | Subspaces / equivalence of subsystems | Hardy 3; MM 3 | needs premise | the axiom itself (no distinct corpus hypothesis) |
| 4 | $N=N_AN_B$, $K=K_AK_B$ | Hardy 4 | needs premise | local tomography (K-part); $N$-part untestable, no OI composite |
| 5 | All measurements allowed | MM 5 | needs premise | every effect in the dual of the accessible state cone is a native procedure |
| 6 | Local discriminability / tomographic locality | CDP; MM 2 | needs premise | as row 4; F4 gives no products of wing effects |
| 7 | Perfect distinguishability | CDP | needs premise | open (H-OBS table) |
| 8 | Ideal compression | CDP | needs premise | open; finite predictive description is a baseline only |
| 9 | Pure conditioning | CDP | needs premise | open (H-OBS) |
| 10 | Purification | CDP | needs premise | essential uniqueness; finite-form status unresolved |

## 2. Grouping and internal dependencies

**G-L, unbounded repetition and limits** — row 1; also the limiting forms of continuity and finite rank. Single requirement: an unbounded supply of independent, identically prepared runs and a closure in which limits exist. Row 1 is that requirement stated for probabilities. On a finite representative, realized frequencies are bounded by $H(A^m)\le\log_2|S|$ [C: `R/selection-discriminator-20261113/ASSESSMENT.md`]; the ledger on `main` no longer lists total finiteness (ii), so whether the bound applies is itself open.

**G-A, access closure of effects** — rows 5, 7. Row 7 follows from row 5 for a compact finite-dimensional state space that is not a point [S]: a non-completely-mixed state $\omega$ lies on the boundary, so some affine $f$ attains its minimum on the state space at $\omega$; $e=(f-\min f)/(\max f-\min f)$ is an effect with $e(\omega)=0$ and $e(\omega')=1$ at a maximizer $\omega'$; under no-restriction $\{e,u-e\}$ is a test, which distinguishes $\omega$ from $\omega'$ with certainty. CDP's statement also covers composites; the sketch applies system by system. Row 5 is partly reducible to G-R plus one closure: under boundary transitivity, a sharp seed effect and orbit availability, every sharp effect is available, and with the unit and `MixingClosed` every affine effect is [K: EFF-1 `sharpFamily_subset_avail`, `fullEffects_subset_avail`; without mixing closure the full set fails, `not_fullEffects_of_orbit`]. The hypotheses are unsourced.

**G-F, self-similarity of faces** — rows 3, 8. Ideal compression asserts that each face of a state space is losslessly encoded in, hence affinely isomorphic to, the state space of some system [L: CDP 2011; S for the isomorphism reading]. Hardy 3 / MM 3 add that all faces, and systems, of the same capacity are equivalent [L]. Row 3 is then row 8 plus a system-equivalence clause [Q: not shown that the clauses together are equivalent to row 3]. The gbit square fails row 3: its edge faces have $N=2$ and are segments, the square is not [S].

**G-C, composition** — rows 4, 6. Given product preparations and product effects, $K_{AB}=K_AK_B$ iff local tomography, one direction each [C: R-SEL D2, Hardy-4 row]. So row 4's K-part and row 6 are one requirement. Row 4's $N$-part is separate: $N_{AB}\ge N_AN_B$ follows from product preparations and tests [S]; $\le$ does not follow from local tomography in general [Q]. Local tomography is a premise of COMP-1's composite structure and concluded of no pre-composite [K/C: COMP-1]; it is independent of rows 5 and 10 (real-amplitude quantum theory satisfies no-restriction and purification and violates local tomography [L]).

**G-R, reversible symmetry of pure states** — row 10, with the limiting form of continuous reversibility (Hardy 5, MM 4). Essential uniqueness of purification implies transitivity of reversible transformations on the pure states of every system: pure states of $A$ are purifications of the trivial system's state [L: CDP 2010; S reproduction]. Boundary transitivity of a compact convex body gives the invariant-inner-product ball [K: TRB-1 `TRB-1-BALL-PROVED`]. The ball with local tomography, the full effect set and an entangling native gate selects $d=3$ [K: DIM-1 `three_of_nativeGate`], the Masanes–Müller combination of G-R, G-C and G-A. Transitivity does not give continuity of the group (finite polytopes admit transitive finite groups, e.g. the square) [S]. Finite form: by Lemma A every accessible fragment at fixed carrier is a polytope with a finite reversible group [C: R-SEL Lemma A], and a fixed or countable family of polytopal joint fragments supplies finitely or countably many pure-state marginals, which cannot purify a nontrivial local segment [C: H-OBS 1-GEOMETRY]. Combined, these indicate that row 10 fails in finite form wherever the local fragment contains a segment, as row Hardy 5 / MM 4 does, and fails for every finite classical theory, so non-discriminating [S; candidate reclassification, not reviewed; the R-SEL record states it as unresolved, and either class leaves the outcome unchanged].

**Not grouped.** Row 9, pure conditioning: a property of atomic transformations under conditioning/sequential composition; no derivation from another row is known to this synthesis [Q pending literature]. Row 2, simplicity: a selection rule over candidate theories, not a property of one observer's fragment; in Hardy it bites only after continuity excludes $K=N$ [L].

**Classical cross-check [L, standard statements].** The full finite classical theory satisfies CDP's causality, perfect distinguishability, ideal compression, local discriminability and pure conditioning, and fails purification; it satisfies Hardy 1–4 and MM 1, 2, 3, 5, and fails continuous reversibility. On OI's carrier, the full description ($\Delta(X)$, $\mathrm{Fun}(X)$) is that theory [S]. So eight of the ten rows (all except 1 and 10) hold for an unrestricted classical description; they fail only for restricted fragments, such as the gbit fragment or the C1 fragments, and holding them by full access places the description in R-C. The discriminating content of all three routes lies in G-R (and G-L for its limiting form).

## 3. Minimal independent set, and open questions about forcing

| Req. | Covers | Forcing question (open) |
|---|---|---|
| I-1 Unbounded repetition / limit closure | 1; limiting forms of continuity, finite rank, and of 10 | F1 bounds records per tick, not the number of runs. With (ii) absent from the ledger, is unbounded independent repetition excluded, permitted, or undetermined for an embedded observer? |
| I-2 Effect closure (no-restriction) | 5, 7 | Do F1, F3, F4 or T1 force the native effect set to be a proper subset of the dual of the accessible state cone, or is X1 (chosen) the only source of restriction? Is `MixingClosed` supplied by selection on records (P2) under (iv)? |
| I-3 Face self-similarity | 3, 8 | No link to F1–F4 identified. Is it forced for fragments built from records, or a property of the chosen menu? |
| I-4 Local tomography (+ $N$-multiplicativity) | 4, 6 | F3/F4 separate wings but give no product joint effects (`M` §3.4(ii)). Can cone-separated preparation plus wing-local readout (a T1-kind deadline) supply product effects that separate joint states? |
| I-5 Reversible pure-state symmetry (purification uniqueness; continuity in the limit) | 10; Hardy 5, MM 4 | Excluded at any fixed finite carrier [C/S above]. Only the limiting form can hold; is it forced under I-1, or a further choice? Main supplies the substratum existence half only. |
| I-6 Pure conditioning | 9 | No link identified; independence from I-2–I-5 unverified. |
| (meta) Simplicity | 2 | A theory-selection rule; not a requirement an observer could be forced to have. |

Ten rows reduce to five or six physical requirements (I-1 to I-5, I-6 pending) plus one theory-selection rule, with two derivations inside groups (7 from 5 [S]; 4-K with 6 [C]) and one partial reduction (5 from I-5 plus mixing closure [K, conditional]).

## 4. Bearing on "quantum versus classical measurement"

G-A and G-R bear on the owner's question. G-A: a classical carrier read through a restricted effect set already yields non-simplex-embeddable and R-B fragments (gbit; C1), so restriction of access alone does not distinguish quantum measurement from classical measurement; it can overshoot. G-R: in the reconstructions, what separates quantum from classical measurement is that every interaction with an apparatus has a reversible, purified joint description with essentially unique purifier, which in CDP 2010 yields no-information-without-disturbance [L]; classical copying satisfies the other eight rows. Whether an embedded observer's record-forming interactions carry such structure is not decided here.

## 5. Not established; candidate next steps (each needs separate approval)

Not established: that the groups are exhaustive; any [S] or [Q] link; the independence of I-6; the candidate finite-form reclassification of row 10; that any requirement is forced or excluded for OI. The [L] statements were not re-read.

Proposals, none started: (a) non-author review of the row-7-from-row-5 sketch and the row-10 finite-form argument (paper-only); (b) a literature check of CDP 2010/2011, Hardy 2001, Masanes–Müller 2011 and work on the no-restriction hypothesis and on CDP axiom independence (requires source access); (c) a paper check that $\Delta(X)$, $\mathrm{Fun}(X)$ satisfy rows 3–9, confirming the classical cross-check on OI's carrier; (d) a D1-style derivation attempt on whether F1–F4 force an effect restriction (I-2) or supply product effects (I-4); (e) a statement of I-1's status after retirement of (ii).
