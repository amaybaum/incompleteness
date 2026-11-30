# CAP-PHYS under #914: evidence review for the plan (rev 1)

## Status

- **Revision.** rev 1 answers the independent review of rev 0 (commit `348bb846`, verdict REVISE). It adds Main:226 and Main:770 to §2, the versus conflict to §3.3, and cites decision N's existing entry in §7; nothing else changes.
- **What this is.** The evidence behind PLAN.md (same directory, rev 1): the authorization, what Main states about observer capacity, the companion and kernel statements, the whole-corpus search (§A.19), the E3 boundary, the literature to be read, and the trace of off-`main` references (§A.42 item 8).
- **What it is not.** It contains no argument and no result. The readings in §2.2 are starting points for Stage 1 and are not classifications.
- **Evidence level.** Model-written. Read-only reading of the repository at the pin and of GitHub records; no computation, Lean build or test was run. Literature in §5 is listed from memory and has not been read first-hand for this unit.
- **Pin.** `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`. Line numbers are at this commit.

## Goal link (§A.47)

As PLAN.md: #914 (labelled `tier: high`), at Main ledger item (xv). Not revised once results are in.

***

## 1. Authorization

Owner `amaybaum`, 2026-11-30T14:04:20Z, recorded at #914 comment 7280802292 (posted 2026-11-30T14:04:49Z), item 3, verbatim:

> E3-VOL: Is the number of underlying configurations bounded? CAP-PHYS: Is the information capacity of a physical observer bounded?
> A finite observer capacity does not necessarily imply a finite underlying state space.
> Authorize CAP-PHYS planning to investigate whether finite observational capacity follows from independently justified physical constraints, such as energy, geometry, interaction or finite measurement duration.
> In particular, distinguish the finiteness of individual observers from the uniform finite-capacity bound required by Main.
> The previous E3 closure remains in force. If CAP-PHYS discovers a genuine connection to E3, record it as a candidate research direction requiring separate approval.

The same record, item 4: "Maintain the five-lane execution cap. Planning remains outside the cap, and both new plans require independent acceptance and separate execution approval." Its closing lines: "Accountable Issues: A5-PHYS, #1049 (it builds on LINAFF-SEL-1); CAP-PHYS, #914. Writer: Claude. Execution of either is not authorized."

## 2. What Main states

### 2.1 Quotations

- **Definition (Main:42).** "An *observation* is a triple $(S, \varphi, V)$: a total system $S$, a dynamics $\varphi: S \to S$, and an observer $V \subsetneq S$ — a proper subsystem with finitely many distinguishable internal states, coupled to the complement $H = S \setminus V$ through $\varphi$."
- **Lemma 1 (Main:48).** "*The finite-capacity clause of the observer definition makes the visible configuration space $\mathcal{C}_V$ finite.* A physical cell volume or finite boundary-mode count requires a separate physical cutoff or counting hypothesis (§4.3). Holographic entropy bounds motivate such hypotheses [2]."
- **Configuration space (Main:46).** "No restriction is imposed on its cardinality; $S$ may be finite or infinite."
- **§1.2 Remark (Main:62).** "Of the two finiteness statements, the following results use only that of Lemma 1: the stochastic-inverse lemma and the readback lemma (accessible conditional memory) of §2.3, and the equivalence of §3.4 with its process and intervention dilations, in which a finite hidden space is constructed, not assumed." The same Remark lists the results that use a finite representative instead.
- **§4.3 (Main:714).** "Even granted that each tokened differentiation registers finitely many distinctions, that bounds each actual occurrence, not the set of possible states distinguishable at the locus, whose finiteness requires a uniform capacity bound; invoking holographic bounds at the foundational layer to supply that bound would be circular, those being downstream physical results." And: "Holographic entropy bounds [2] are not premises of finite representatives."
- **Ledger item (xv) (Main:738).** "(xv) the finite-capacity clause of the Definition (§1.2), the observer having finitely many distinguishable internal states — stipulated, not derived from Axioms 1–2 (§4.3); its physical motivation is the finite resolution of physical observers, which bounds each occurrence but does not by itself give the uniform bound used; it is the input from which Lemma 1 gives a finite visible configuration space, and through Lemma 1 it is consumed throughout §2–§3". Added by #1676 (commits `4226db30`, `8b85e509`; merge `c5f36e50`).
- **Characterization theorem (Main:548).** "*Let $\mathcal{S}$ be a time-homogeneous stochastic process on a finite configuration space $\mathcal{C}_V$ with $|\mathcal{C}_V| \geq 2$.*" Its condition (iii) (Main:554): "For some accessible order $k$ and every finite accessible horizon $K \geq k+1$, $\mathcal{S}$ arises from marginalizing a deterministic bijection on $\mathcal{C}_V \times \mathcal{C}_H$ — the hidden space may grow with the horizon".
- **Finite-horizon equivalence (Main:558).** "*Fix a finite visible alphabet and a finite accessible horizon $K$.*"
- **Abstract (Main:20).** "for fixed finite dimension, instrument menu, horizon, and accuracy $\varepsilon$, one finite OI construction reproduces the whole corresponding quantum experimental envelope to that accuracy."
- **Horizon-scale application (Main:226).** "for a visible sector bounded by the cosmological horizon, of radius $L_H$, and an assumed discreteness scale $\epsilon$ of the order of the Planck length $l_p$, the number of distinguishable positions is $(L_H/\epsilon)^3 \sim 10^{183}$, so that $\ln|\mathcal{C}_V| \sim 10^{183}$". The same paragraph: "Lemma 1 fixes the visible configuration space as finite, and the Barandes correspondence as applied here produces an emergent Hilbert space of finite dimension."
- **Laboratory scale (Main:770).** "The de Sitter thermal scale ... motivates a Hubble-order estimate. Its relation to a laboratory partition's effective mixing time and readback remains open."
- **Distinct quantities, out of scope.** (C3) and the per-process capacity bound concern $|\mathcal C_H|$ (Main:524–532). The classical-dimension obstruction concerns an ontic carrier of $N$ configurations (Main:570).

### 2.2 Starting reading for Stage 1 (not a classification)

| Consumer | Location | Quantifier feature in the text | Form to be checked first | Scale or class of $V$ in the text |
|---|---|---|---|---|
| Definition, Lemma 1 | Main:42, :48 | One observer; "finitely many distinguishable internal states" | K-IND | any observer |
| §4.3 "uniform capacity bound" | Main:714 | Contrasts each occurrence with the set of possible states at the locus | K-IND against K-OCC | any locus |
| Stochastic-inverse lemma, readback lemma | Main:135, :175; Main:62 | Use only Lemma 1's finiteness | K-IND; Stage 1 checks quantifiers over time | any |
| Finite-horizon equivalence | Main:558 | One alphabet for one finite horizon | K-IND for that horizon | any |
| Characterization theorem | Main:548, :554 | One finite $\mathcal C_V$ for a process over all times, and every finite horizon $K \ge k+1$ | U-T | any |
| Experimental envelope | Main:20 and its §3.4 source | Per fixed dimension, instrument menu, horizon and accuracy | K-IND per protocol; whether U-P is used | quantum experiments of fixed dimension and instrument menu |
| Horizon-scale count | Main:226 | Lemma 1 applied to a visible sector bounded by the cosmological horizon, with $\epsilon \sim l_p$; also the finite-dimensional emergent Hilbert space | K-IND at horizon scale; the criterion (distinguishable positions) | cosmological horizon; the range of $V$ in Main runs from laboratory partitions (Main:770) to this scale |
| Ledger consumer statement | Main:738 | "consumed throughout §2–§3" | Stage 1 enumerates | — |
| Any statement quantifying over observers | none located in the reading for this plan | — | U-O: Stage 1 searches | — |

## 3. Companion, book and kernel statements

### 3.1 Companion papers

- **Methodology §4.5 (Methodology:150–156).** Rung 7: "A bound on each actual occurrence is not a uniform bound on the possible ones: a locus that at each moment registers one codeword of a prefix-free binary code registers finitely many distinctions in every occurrence ... while the codewords it could register are infinitely many. Finiteness of $\mathcal{C}_V$ requires a uniform capacity bound, and rung 1 does not supply one." The clause's scope has "two axes": on time, $\mathcal C_V$ is "a per-moment object; the framework does not require or claim finiteness of the entire history"; on space, the clause "concerns only the *visible* factor". This is the source of control C-2 and of the time-axis question that Stage 1 checks against Main:548.
- **Introduction (Introduction:12, :137).** OI "investigates this possibility for embedded observers with finite resolution"; "Section 2's distinction between the observer's finite resolution and the size of the whole world leaves that broader construction open."
- **Computation §4.5–§4.6 (Computation:120, :124, :144).** The patch-budget hypothesis extends "the holographic bound on the observed patch to all computationally relevant resources"; the budget uses "bits(T) = π(cT)²/l_p²"; :144 names "proposed rate and memory derivations related to the Margolus–Levitin and Bekenstein bounds" as one axis of a programme. These concern computational resources of the substratum and use holographic input; they are E3-adjacent (§4) and are not derivations of (xv).
- **Substratum:46.** "S is the set of all distinguishable states: *finite capacity* when $S$ is finite." This is the substratum's capacity, the E3 side of the owner's distinction, not the observer's.

### 3.2 Book mirror

`book/ch01-observation.md:32` states Lemma 1 as "*The observer's finite capacity for distinguishable states makes $\mathcal{C}_V$ finite.*" CAP-PHYS proposes no text, so no mirror check is triggered.

### 3.3 E3-adjacent statements (recorded, not assessed)

- `book/ch18-beyond.md:168`: the Bekenstein–Hawking entropy "bounds the *accessible* information at any given partition (the capacity of the visible sector and the boundary layer)".
- `book/appendix-c-objections.md:106`: the Bekenstein entropy bound, "read as a dimension cutoff (input E3 of Chapter 2 §2.4), limits the visible sector and the boundary layer at the cosmological horizon to at most $e^{S_{\text{dS}}}$ effectively distinguishable states"; :108 on what the bound constrains.
- `book/ch14-quantum-computing.md:144`: the Bekenstein–Hawking bound "limits the information content of any region".

- The versus conflict: decision N (#1245 comment 7276768866) records as unresolved "the conflict between the visible-configuration count, `ln|C_V| ~ 10^183` under Main ledger items (viii) and (xiii), and the E3 bound `A/4 ~ 10^122`". The visible side is Main:226 (§2.1); Computation:124 states the same order, "$\sim 2 \times 10^{183}$ at the absolute horizon scale", for its operation budget.

These relate visible capacity to a horizon or area bound and so fall under PLAN §10.

### 3.4 Kernel (on `main`)

`verification/lean-mathlib/OIBridge/Finiteness.lean`: `finite_of_boundary_modes` (:66), `card_le_prod_boundary` (:74), `card_le_pow` (:83), `modes_must_be_finite` (:104), `card_cells_le` (:121), `cells_need_positive_floor` (:134), `finiteness` (:153). They prove the implication from finitely many boundary modes, each with finitely many settings and an injective read, to a finite $\mathcal C_V$ with an explicit bound; and two countercontrols: finitely many settings per mode without finitely many modes, and a region without a positive cell floor, give no finite bound. Their statements, not the module's header comment, are used in PLAN controls C-5 and C-6. The census lists the module among supporting results of the Main §3.4 family (`verification/lean-manuscript-census.json:150`).

## 4. Prior record and novelty check (§A.19)

**Search.** `git grep -i -c -E` at the pin over `papers/*.md`, `book/*.md` (the consolidated `FULL.md` included) and `verification/`. Counts are hits / files.

| Pattern | Hits | Bearing |
|---|---|---|
| `Bekenstein` | 761 / 85 | Almost all in the gravitational sector and the E3 records; the hits relating it to visible capacity are §3.3 and Computation:144 |
| `Margolus` | 17 / 15 | Computation:144 (above); the rest cite Margolus's reversible cellular automata |
| `Mandelstam`, `Bremermann` | 0 | — |
| `Landauer` | 20 / 12 | Record-formation and reset costs in `verification/programmes/oi-qm/reconstruction/` records; none bears on observer capacity |
| `finite resolution` | 16 / 13 | Main:738, Introduction:12, :137; audit rows below |
| `finite access` | 86 / 39 | Mostly "finite accessible horizon"; no capacity statement |
| `observer capacity` | 9 / 6 | "finite observer capacity does not imply a finite world" (`verification/programmes/oi-qm/reconstruction/mechanism-2-20261108/DESIGN.md:911`); `verification/programmes/oi-qm/reconstruction/selection-discriminator-20261113/ASSESSMENT.md:155`; `verification/audits/foundations/a1-main-roots-20261118/AUDIT.md:124` |
| `uniform capacity` | 4 / 4 | Main:714, Methodology:154, `verification/audits/foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md:21`, a regression snapshot |
| `Lloyd` | 7 / 7 | Computation:317 (reference [10]) |
| `Holevo` | 2 / 2 | Structure:1002, as a refinement candidate |
| `Lieb.Robinson` | 13 / 7 | The causal cone (H-BD records); not capacity |

**Prior records on `main`.**
- `verification/audits/foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md:21`: "Finitely many distinctions at one instant do not prove a uniform capacity bound"; "Finite access is stipulated; physical capacity/epsilon source not delivered".
- `verification/audits/foundations/a1-main-roots-20261118/AUDIT.md:18`: "The definition stipulates uniformly finitely many distinguishable states at the locus. Finitely many distinctions in any one occurrence alone does not give this uniform bound."
- `verification/audits/foundations/a1-remainder-20261119/REMAINDER.md:183`: H-F3, "Uniform finite visible capacity of the observer", status "Stipulated", observable "Operationally, as finite resolution".
- `verification/audits/manuscript/observer-relative-finiteness-20261030/DEPENDENCY-AUDIT.md`: dependency audit of the observer-relative finiteness statements.

**Novelty.** Within the search above, no record derives K-IND or a uniform form from energy, speed-limit, bandwidth, locality, noise or thermodynamic premises, and no record separates the quantifier forms of PLAN §1 beyond the K-OCC/K-IND contrast and Methodology's two axes. This is a negative finding about the searched corpus only.

## 5. Literature for Stage 3 (from memory; to be read first-hand)

- J. D. Bekenstein, Phys. Rev. D 23, 287 (1981); H. Casini, Class. Quantum Grav. 25, 205021 (2008); R. Bousso, Rev. Mod. Phys. 74, 825 (2002), §II, for the bound's hypotheses only (its area bounds are E3-ROUTE).
- L. Mandelstam and I. Tamm, J. Phys. USSR 9, 249 (1945); N. Margolus and L. B. Levitin, Physica D 120, 188 (1998); S. Deffner and S. Campbell, J. Phys. A 50, 453001 (2017).
- H. J. Bremermann, Proc. Fifth Berkeley Symp. Math. Stat. Prob. 4, 15 (1967); S. Lloyd, Nature 406, 1047 (2000).
- C. E. Shannon, Proc. IRE 37, 10 (1949); A. S. Holevo, Probl. Inf. Transm. 9, 177 (1973); V. Giovannetti et al., Phys. Rev. Lett. 92, 027902 (2004).
- E. H. Lieb and D. W. Robinson, Commun. Math. Phys. 28, 251 (1972).
- R. Landauer, IBM J. Res. Dev. 5, 183 (1961); C. H. Bennett, Int. J. Theor. Phys. 21, 905 (1982).
- Comparator, not a candidate: F. Del Santo and N. Gisin, Phys. Rev. A 100, 062107 (2019), which posits finite information quantities in classical physics.

Each is recorded in the report with the level at which it was read (abstract, section, theorem statement) and the theorem's hypotheses.

## 6. Off-`main` references (§A.42 item 8)

| Reference | Kind | Claim it is attached to | Classification |
|---|---|---|---|
| #914 comment 7280802292 | Issue comment | The authorization (EVIDENCE §1) | Provenance; quoted with author and time (§A.42 item 7) |
| #1245 comment 7276768866 | Issue comment | Decision N and its definition of the versus conflict, which fix the E3 boundary (PLAN §10) | Provenance for scope: the plan quotes it to name what is excluded, and no CAP-PHYS claim rests on it; the visible side of the conflict is quoted from Main:226 on `main` |
| E3-VOL plan and Stage 0′ memo, commit `572f5f79b9054d95bccd9b75c9eff9b0ef5fd2da` on `research/e3-vol-1245-20261130`, `verification/programmes/gravity/e3-vol-1245-20261130/` | Commit off `main` | Scoping of E3 away from CAP-PHYS | Provenance; no CAP-PHYS claim uses its content |
| #914 comment 7279708462 (retrospective posit review) | Issue comment | Context for the load of (xv) | Provenance; the load is stated from Main:738 itself |
| RECFORM-2 plan, commit `6796a9c360996a577eae4396797f90a84dc192f2` on `research/recform2-914-20261130` | Commit off `main` | The format of the support-level scoring | Provenance; the scales of PLAN §5 are stated in full in the plan |
| Plan rev 0, commit `348bb84600974f58f594fa4f182c7b844892c19a` on `research/cap-phys-914-20261130` | Commit off `main` | The revision history of this plan | Provenance |
| #1676 (merge `c5f36e50`), #1669 (merge `1e9d28dc`) | Merged pull requests | Ledger (xv) text; the E3-VOL closeout corrections | Support on `main` (the pin contains both) |

No claim of the plan rests on content off `main`. The execution's report repeats this trace for its own references.

## 7. Observations recorded, not assessed

These were met while reading. They are outside the plan's scope and are not assessed.

- Already recorded by decision N (#1245 comment 7276768866: "Finiteness.lean docstring: recorded in the Stage 2 inventory; no modification authorized"): the header comment of `verification/lean-mathlib/OIBridge/Finiteness.lean` (lines 1–30) describes `[Finite Mode]` as "exactly where the finite-area boundary and the holographic entropy bound enter" and quotes a Lemma 1 text with "independent support comes from holographic entropy bounds". Main:48 calls holographic bounds a motivation for a separate hypothesis, and Main:714 states that they are not premises of finite representatives.
- `book/ch18-beyond.md:168` states that the Bekenstein–Hawking entropy bounds "the capacity of the visible sector". Its relation to decision N and to Main:714 is not assessed here (PLAN §10).
