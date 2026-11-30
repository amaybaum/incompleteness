# #1245 E3-VOL correction: evidence review for the bounded plan (rev2)

## Status

- **Revision.** rev2 answers the targeted re-review of rev1 (commit `f6f02018`); in this file it changes only this revision note. rev1 answered the independent plan review of rev0 (commit `20857efd`, verdict REVISE: 13 required changes, 10 nits). The review confirmed the rev0 evidence base (the REPORT-r5 quotation and arithmetic, the line drift, every count of the pattern sweep, the spot-checked consumers, and the R-E figure under the product-carrier condition). rev1 changes only what the review's items require; the item-by-item maps supplied to the reviewers are provenance held off the repository.
- **Authorization.** Planning only. Owner `amaybaum`, 2026-11-30, in the coordinating conversation, verbatim: "Prepare bounded plans for the E3-VOL correction, nonequilibrium record formation and targeted mathematical verification. Coordinate A3-law with record formation. This authorizes planning only, not scientific execution or manuscript changes." No GitHub record of it exists yet; the GitHub record of this decision is cited, with author and time, when the plan lands (§7).
- **What this file is.** The evidence the plan (PLAN.md) rests on: the defect, the consumer sites, the deferred status, the reading choices and the prior record. It classifies no consumer, carries out no argument and proposes no manuscript text. The site codes in section 3 and the appendix are sorting categories for the plan's later classification step, not verdicts.
- **Pin.** `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. All line numbers are at the pin unless a different pin is named.
- **Method.** Read-only reading of git objects at the pin and of GitHub Issue comments through the REST API. The one numerical step is a recomputation of figures already quoted in REPORT-r5 (section 1), to check the quotation; it introduces no new quantity.
- **Register.** No physical postulate is introduced and no premise is adopted.

## Goal link (§A.47)

- **Item served.** #1245 (tier High, owner 2026-11-25, #1245 comment 7163939634).
- **What the planned work would decide for it.** Which reading of E3 the corpus may use, given the reading's physical meaning and justification; and, under that reading, the status of each statement that consumes E3, including whether the ħ and S_BH calibration depends on it. A correction of an inconsistent claim is not subject to ranking (§A.47 item 2).

***

## 1. The defect

**Source.** `verification/programmes/gravity/h-bd-1245-20261125/REPORT-r5.md`, §3, "Assumption-watch marker E3-VOL (existing cross-corpus inconsistency)", on `main` (the round landed through #1564). Its first two bullets, verbatim:

> *Arithmetic.* In the selected lattice model, the visible sector of the Hubble interior (R_H = c/H0 ~ 1.37e26 m) has about 2.6e183 sites at eps = l_p (about 1.7e182 at eps = sqrt 6 l_p; Main:224's (L_H/eps)^3), with q >= 2 and two values per site under (xiii). So log\|C_V\| is about 1e183 (about 3.6e183 at q = 2, eps = l_p), against S_boundary = A/4 ~ 2.3e122, a ratio of about 1.6e61.

> *The cardinality reading.* E3 is read as a dimension or cardinality cutoff on C_V x C_B at Sub:92 (dim H <= e^{A/4} bounds C_V x C_B), Sub:268(i) (\|C_V x C_B\| <= e^{S_partial}), ch18:178 / FULL:4909 (<= e^{10^122}, with the recurrence illustration \|S\| ~ e^{10^122}) and, implicitly, GR:589 ("finite by holographic entropy bounds"). Under ledger (viii), that reading is contradicted by the model's own visible configuration space, independently of B's thickness.

**Recheck of the quoted figures.** With c = 2.998e8 m/s, H0 = 2.186e-18 s^-1 (67.4 km/s/Mpc) and l_p = 1.616e-35 m: R_H = 1.371e26 m; sites in the Hubble ball (4/3)pi(R_H/l_p)^3 = 2.56e183 (1.74e182 at sqrt 6 l_p); ln\|C_V\| = 2 x 2.56e183 x ln 2 = 3.55e183 at q = 2; A/(4 l_p^2) = 2.26e122; ratio 1.57e61. The quotation is reproduced. The figures depend on posit-ledger items (viii) (site-factorized lattice) and (xiii) (two values per site) as REPORT-r5 cites them, and on a discreteness scale of order l_p; they are a property of the selected model, not of E3.

**The two texts in conflict, at the pin.**

- E3 as stated, `papers/Substratum.md:82`: "(E3) **Finite boundary entropy.** The entropy of any bounded region is finite and scales as the area of its boundary. This is a theoretical input — the holographic bounds [1, 2], which are not themselves observed — applied to the cosmological horizon, whose finite area makes the bound apply." References [1] Bousso, "The holographic principle" (2002); [2] Bao, Carroll and Singh, "The Hilbert space of quantum gravity is locally finite-dimensional" (2017) (`papers/Substratum.md:567`, `:569`).
- The cardinality consumer, `papers/Substratum.md:268`: "*(i) The bound.* E3, read as a Hilbert-space dimension cutoff, bounds the observationally relevant space by $|\mathcal C_V\times\mathcal C_B|\le e^{S_\partial}$, with $S_\partial=A/4$ in Planck units."
- The entropy reading, `book/appendix-c-objections.md:106` (mirror FULL:6265): "the Bekenstein entropy bound, read as a dimension cutoff (input E3 of Chapter 2 §2.4), limits the visible sector and the boundary layer at the cosmological horizon to at most $e^{S_{\text{dS}}}$ effectively distinguishable states, with $S_{\text{dS}} \sim 10^{122}$. This is an entropy-based bound that holds under the physical assumptions of E3, not a count of microscopic configurations." The passage carries both the phrase "read as a dimension cutoff" and the statement that the bound is "not a count of microscopic configurations"; the term "effectively distinguishable" is not defined there.
- The visible count, `papers/Main.md:226`: "the number of distinguishable positions is $|\mathcal{C}_V| \sim (L_H/\epsilon)^3 \sim 10^{183}$". REPORT-r5 (citing it as Main:224 at its pin) records that this equates a count of positions with the cardinality of the configuration space, whose logarithm is of that order.

**Classification as recorded.** REPORT-r5: "E3-VOL is therefore an existing cross-corpus inconsistency, partly resolved by appendix-c:106, not a novel discovery" (output class ELABORATING). CHANGES-r2 (row "E3", line 14) records the owner-directed reclassification from NEW to that class, with the background reference to the Cohen-Kaplan-Nelson infrared-ultraviolet bound (cited, not retrieved).

## 2. Line drift since the records

| Site named in the records | At the pin |
|---|---|
| E3 itself, Sub:80 (r5 pin `e2e2a623`) | Sub:82. |
| Sub:92 (r5 pin `e2e2a623`): "(A1) Finiteness ... E3, read as a Hilbert-space dimension cutoff $\dim\mathcal H\le e^{A/4}$, bounds ... $\mathcal C_V\times\mathcal C_B$ under ... H-BD" | Removed by the A1 retirement (commit `5968531f1`, 2026-11-30, "Execute the A1 retirement (plan f0fc684e)"). Line 92 is now the "Structural assumptions" header; no `e^{A/4}` remains in Substratum. |
| Sub:268(i), with "This reading is the interpretive premise of A1." (a1exit-ledger X-74, queued deletion) | The (i) bound is present; the "interpretive premise" sentence is absent from `papers/` and `book/`. |
| GR:589 "finite by holographic entropy bounds" | Present, unchanged in substance after the collar restatement (commit `a063286fd`, "H-BD (#1245): restate the non-E3 H-BD clauses in the exact collar form"). Its citation [26] is Bao, Carroll and Singh. |
| ch18:178 / FULL:4909 | ch18:178 / FULL:4913 (and the recurrence display ch18:179 / FULL:4914). |
| appendix-c:106 / FULL:6261 | appendix-c:106 / FULL:6265. |
| Main:224 | Main:226. |

The A1-retirement review classified the E3 bound as independent of A1 and left Sub:268(i) unedited (`verification/audits/foundations/a1exit-evidence-20261130/scientific-delta-final-d2c8d803.md`:66: "E3 bound | A1-independent | Sub:268 '(i) The bound. E3, read as a Hilbert-space dimension cutoff, ...' (unedited); ..."). This bears on the owner's question of 2026-11-25 whether retiring A1 affects the distinction (section 4).

## 3. Consumer sites

### 3.1 Pattern set (fixed before the search)

Searched with `git grep -n -P -i` at the pin over `papers/*.md` and `book/*.md` (which includes `book/The-Incompleteness-of-Observation-FULL.md`):

| ID | Pattern | Hits |
|---|---|---|
| P01 | `\bE3\b` | 19 |
| P02 | `holograph` | 62 |
| P03 | `e\^\{S` | 10 |
| P04 | `Bekenstein` | 157 |
| P05 | `entropy bound` | 17 |
| P06 | `A/4` | 14 |
| P07 | `10\^\{?122` | 68 |
| P08 | `boundary entropy` | 23 |
| P09 | `cardinality` | 76 |
| P10 | `finite by` | 4 |
| P11 | `e\^\{10\^` | 4 |
| P12 | `S_\partial`, `S_{\partial`, `S_\text{dS`, `S_{dS`, `S_{\rm dS`, `S_{\text{dS` | 45 |
| P13 | `dimension cutoff`, `Hilbert-space dimension`, `dim *\mathcal{?H` | 9 |
| P14 | `area law`, `scales as the area`, `area scaling`, `area-scaling` | 29 |
| P15 | `distinguishable states` | 25 |
| P16 | `10\^\{?18[0-9]` (visible-count figures) | 2 |
| P17 | `e\^\{A` | 0 |

The union is 428 distinct lines: 303 in chapters and papers and 125 in FULL. The active material outside `papers/` and `book/` (§A.48: the READMEs, AGENTS.md, code comments, and the Lean modules' names and docstrings under `verification/lean/` and `verification/lean-mathlib/`) was searched with P01, P02, P04, P05 and P17; it contains no E3 consumer (the only hit in a README is `book/README.md:64`, already in the list). Every FULL hit is byte-identical to a chapter line, and every chapter hit except `book/README.md:64` (not mirrored by design) is present in FULL, so chapter and FULL are in step at every hit.

### 3.2 Site codes (provisional sorting, not classification)

| Code | Meaning | Count (excluding FULL) |
|---|---|---|
| A1 | States the E3 bound as a cardinality or dimension cutoff on C_V x C_B (the sites REPORT-r5 names) | 4 |
| A2 | States the entropy reading of E3 (the anchor REPORT-r5 names) | 1 |
| D | States E3 itself, lists it as an input, or states its scope | 8 |
| T | Lists E3 as an input of a derivation whose use of it is not traced | 1 |
| B | Information-capacity, storage, holographic-bound or "information content of a region" statement whose truth depends on how E3 or the holographic bound is read | 28 |
| V | Visible-sector count statement | 1 |
| M | Boundary- or hidden-mode count of order 10^122, or a lower bound on hidden capacity (C3); names no cap on C_V | 10 |
| C | The calibration chain and its boundary count S = sigma A/eps^2, S_dS as a value, boundary-entropy bookkeeping (checked under PLAN Stage 3) | 40 |
| S | The model's own area-law lemma (mutual information across a boundary) and statements of it | 6 |
| L | Literature on the Hilbert-space dimension of closed universes or de Sitter (evidence for the reading question; no claim edit expected) | 5 |
| F | Bekenstein-Hawking formula, coefficient, area theorem, titles | 65 |
| K | Cosmological-constant ratio 10^122 as a vacuum-energy comparison | 19 |
| G | "Cardinality" in the deep-sector-gauge, any-cardinality or finite-representative sense | 52 |
| H | "Holographic" in a comparison, literature or analogy sense | 24 |
| R | Reference-list entries | 18 |
| X | Unrelated match (U_e3, E3 ligase, Page-entropy e^{S}, operational "distinguishable states") | 21 |

Codes F, K, G, H, R and X are provisionally outside the E3-VOL question; PLAN Stage 2 re-checks every F and K site that also carries P05, P06 or P12 before setting it aside.

### 3.3 Sites coded A1, A2, D, T, B, V, M, S and L

| Site | FULL | Code | Text, abridged | Note |
|---|---|---|---|---|
| `papers/Substratum.md:268` (i) | — | A1 | "E3, read as a Hilbert-space dimension cutoff, bounds the observationally relevant space by $\|\mathcal C_V\times\mathcal C_B\|\le e^{S_\partial}$" | Named in the brief and in REPORT-r5. The derive record (U10a) traces Sub:268(ii)'s H-BD clause into (i). |
| `papers/GR.md:589` | — | A1 | "only $\mathcal{C}_V$ and $\mathcal{C}_B$ enter, these two finite by holographic entropy bounds [26] independently of the de Sitter finite-dimensionality conjecture" | Named. Derive record U5b: EXCLUDED (E3-VOL); U5a NEEDS-N3 with E3 need recorded. The same sentence attributes finiteness of C_{B_n} to the cone (a finite set of sites). |
| `book/ch18-beyond.md:178` | 4913 | A1 | "[Substratum §4] bounds only the visible-plus-boundary sector, $\|\mathcal{C}_V \times \mathcal{C}_B\| \le e^{10^{122}}$ at the de Sitter horizon"; the same line continues "For illustration only, if $\|S\|$ were of order $e^{10^{122}}$, the first bound would give" | Named. Derive record U12g. The bound is stated with no reading qualifier. |
| `book/ch18-beyond.md:179` | 4914 | A1 | Recurrence display $N \le \mathrm{lcm}(1,\ldots,\|S\|) = e^{\psi(\|S\|)} \sim e^{e^{10^{122}}}$ | The display of :178's illustration, which is conditional on a stated magnitude. |
| `book/appendix-c-objections.md:106` | 6265 | A2 | Entropy reading, quoted in section 1 | Carries both "read as a dimension cutoff" and "not a count of microscopic configurations". |
| `papers/Substratum.md:82` | — | D | E3 as stated (section 1) | The statement the owner question concerns. |
| `papers/Substratum.md:123` | — | D | Inputs of Theorem 23: "E3 (finite boundary entropy), finiteness of $S$ ..." | E3 listed separately from finiteness of S. |
| `papers/Substratum.md:216` | — | D | "E3 does not establish finiteness of $S$." Same paragraph: "Stage 3's count under H-count, which [GR §2.3] states for a total system that is finite." | Scope statement; links Theorem 23 Stage 3 to H-count (PLAN Stage 3). |
| `papers/Substratum.md:229` | — | D | Structural facts list: "the holographic entropy bound" | Input list. |
| `book/ch02-substratum.md:56`, `:62`, `:90`, `:120` | 688, 694, 722, 752 | D | Book statement of E3 ("finite and scales as the boundary area rather than the volume") and input lists | Mirror of Substratum's E3. |
| `papers/Substratum.md:129` | — | T | "C1 and C4 for the memory-bearing temporal sector are derived from E1–E3 and A2 together with **M1-T**" | Which step of Theorem 23 uses E3, and in which reading, is not stated at the site. New relative to REPORT-r5. |
| `book/ch18-beyond.md:168` | 4903 | B | "$S_{\text{BH}} = A/(4 l_p^2)$, which bounds the *accessible* information at any given partition (the capacity of the visible sector and the boundary layer)" | Capacity of V plus B bounded by an area entropy; same content as A1 in capacity language. |
| `book/appendix-c-objections.md:108` | 6267 | B | "the bound constrains the observationally accessible sector" | |
| `book/ch02-substratum.md:34` | 666 | B | "The holographic bound instead concerns the observed sector under its stated interpretation" | Reading left to "its stated interpretation". |
| `book/ch01-observation.md:34` | 367 | B | "Holographic entropy bounds motivate a finite effective state count (Bao, Carroll, and Singh 2017)" | Motivation only. |
| `papers/Main.md:48` | — | B | "Holographic entropy bounds motivate such hypotheses [2]" (a physical cutoff or boundary-mode count) | Motivation only; Main is upstream. |
| `papers/Main.md:714` | — | B | "invoking holographic bounds at the foundational layer ... would be circular"; "Holographic entropy bounds [2] are compatible with finite representatives and are not premises of them" | States non-use. |
| `papers/Methodology.md:152` | — | B | "The framework's Lemma 1 motivates finiteness from holographic entropy bounds — but those are downstream physical results" | Compare Main:48, which grounds Lemma 1 in the finite-capacity clause. |
| `papers/SM.md:46` | — | B | "The gap equation [GR, §3] requires a finite number of degrees of freedom across the partition boundary: S = A/ε². This follows from the holographic entropy bound [1] applied to any finite-area surface, not from lattice structure." | Attributes the boundary count to the holographic bound; GR §3.1 defines eps by eps^2 = A/N_modes and ch07:61 states that the bounds cannot motivate the count. New relative to REPORT-r5. |
| `book/ch07-gravity.md:61` | 1928 | B | "the emergent theory, once $\hbar$ ... is fixed, satisfies both bounds" (Bekenstein, Bousso) | Claim that the bounds are satisfied. |
| `book/ch14-quantum-computing.md:144` | 3748 | B | "The Bekenstein-Hawking entropy bound ... limits the information content of any region; ... the entropy bound follows from the framework's commitments at the substratum level, under the conditions of the horizon calibration" | "Information content of any region"; derivation claim. |
| `book/ch14-quantum-computing.md:272` | 3876 | B | "The holographic bound constrains the observed causal patch; if it also limits all of the substratum's computationally relevant resources ..." | Book form of the patch-budget hypothesis. |
| `papers/Computation.md:120`, `:124`, `:134` | — | B | Patch-budget hypothesis: "the substratum budget ... is bounded by the holographic patch: $\mathrm{bits}(T) = \pi (cT)^2/l_p^2$ degrees of freedom"; "$\sim 2 \times 10^{183}$ at the absolute horizon scale" | A count (bits, degrees of freedom) bounded by area, stated as a named hypothesis. New relative to REPORT-r5. |
| `papers/Structure.md:451`, `:453`, `:463`, `:497`, `:504`, `:506`, `:508`, `:881`, `:1030` | — | B | "any horizon entropy in OI's framework is bounded by $A/4$ ... and the holographic principle (information content of a region bounded by area, not volume) holds" (:453); "OI naturally produces horizon holography (... and the holographic bound)" (:463); table rows | Claims that the framework produces the holographic bound. New relative to REPORT-r5. |
| `papers/Structure.md:534` | — | B | "the cosmological horizon's information capacity (set by the holographic bound at $\sim 10^{122}$ ...) must be sufficient" | C3 in capacity language. |
| `book/appendix-a-prediction-status.md:106` | 5557 | B | "\| G2 \| Bekenstein bound \| $S_{\text{dS}} \sim 10^{122}$ \| C \| 0 \| Order-of-magnitude estimate \| Ch 7 §7.5 \|" | Status-table row named "Bekenstein bound". |
| `papers/Substratum.md:48` | — | B | "the $10^{122}$ CC discrepancy is the compression ratio between total storage and readable storage"; "the Bekenstein-Hawking entropy is the storage capacity of the partition boundary" | Storage (count) language for the 10^122 ratio. |
| `book/ch02-substratum.md:24` | 656 | B | "a contrast between full storage in $S$ and readable storage in $V$" | |
| `book/ch03-structural-realism.md:212` | 1075 | B | "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is, under H-count and conditional on the coupling step of Chapter 7, the cosmological constant discrepancy" | A ratio of capacities; the E3-VOL figure for the visible capacity is about 1e183 (section 1). New relative to REPORT-r5. |
| `papers/Main.md:226` | — | V | "the number of distinguishable positions is $\|\mathcal{C}_V\| \sim (L_H/\epsilon)^3 \sim 10^{183}$" | REPORT-r5's conflation finding (positions versus configurations). |
| `papers/GR.md:50` (C3), `papers/GR.md:665` (S1: "information capacity $S_{\rm dS} \sim 10^{122}$"), `papers/Main.md:78`, `papers/Medicine.md:31`, `book/ch01-observation.md:59`, `:67`, `:131`, `book/ch07-gravity.md:28`, `book/glossary.md:27`, `book/appendix-c-objections.md:110` | 392, 400, 464, 1895, 6522, 6269 | M | Boundary-mode count A/eps^2 ~ 1e122 at one nat per mode; C3 as $\log_2\|\mathcal C_H\| \ge I^*$ | A count of boundary modes, or a lower bound on hidden capacity; no cap on C_V is stated. |
| `papers/SM.md:90`, `:92`, `:122`, `:150`, `papers/Substratum.md:133`, `book/ch05-gauge-structure.md:41` | 1358 | S | SM Lemma (Area law): for the mod-q wave equation in the uniform state class, under H-$\mu(\varphi,\Theta)$, "$I(V;\,V^c) \le \|\partial V\| \log_2 q$"; proof by the range-1 Markov property | The model's own boundary-scaling statement is a bound on mutual information across the boundary, not on $H(V)$ or $\log\|\mathcal C_V\|$. |
| `papers/GR.md:366`, `papers/Main.md:722`, `:883`, `papers/SM.md:1472`, `book/ch07-gravity.md:197` | 2064 | L | Harlow-Usatyuk-Zhao; Akers et al., "Closed universes and the entropy bound" | Literature on what fixes Hilbert-space dimension; relevant to the reading question. |

### 3.4 Calibration chain (code C), sites read for PLAN Stage 3

- `papers/GR.md:58` (H-count): "that the total system is finite and that the energy-dependent entropy of the whole hidden sector at the shell scale is the boundary count, $s_H=\sigma A/\epsilon^2$ up to an energy-independent constant, ... the deep hidden sector contributing no energy-dependent multiplicity ...; S1–S4 do not supply it, their hidden capacity $\sim S_{\rm dS}$ fixing no entropy–energy slope". The same paragraph: "uniform counting gives $P(i)=\Omega_H(E-e_i)/\sum_j\Omega_H(E-e_j)$, so with $s_H=\ln\Omega_H$ and $\beta=s_H'(E)$".
- `papers/GR.md:70`: $N_i=\Omega_H(E-e_i)$, counts of shell microstates, enter the rate ratio; "$\beta_E=s_H'(E)$ taking the boundary-count value above under H-count".
- `papers/GR.md:74`, `:78`, `:80`: H-slope and $a_*=\tau_K/\beta_E=c^3\epsilon^2/(4G\sigma)=\hbar$.
- `papers/GR.md:86`: "the calibration needs only the scalar $\beta_E=\partial s_H/\partial E$".
- `papers/GR.md:88`: "The exact de Sitter calibration requires H-count, including finiteness of the total system and the conserved energy shell (§2.3)".
- `papers/GR.md:98`: "$\epsilon^2 = A/N_{\rm modes}$" defines the discreteness scale of the boundary count.
- `papers/GR.md:316`–`:318` (§5): $N_{\rm modes}=A/\epsilon^2=S_{\rm dS}/\sigma$; the 1/4 "conditional on H-slope (§3.2), H-count (§2.3), H-frame (§2.3), the H-Hawking conditions of §8.5, local boost structure ... and the symmetric detailed-balance rate ratio".
- `papers/GR.md:621`–`:633`, `:657`, `:663`–`:673`: U1–U3, C1′–C3′, S1–S4; S1 (GR:665) names "information capacity $S_{\rm dS} \sim 10^{122}$".
- `papers/GR.md:12`, `:24`, `:28` (abstract, introduction, Tier 1): the headline relations carry H-count as a named condition.
- `papers/Substratum.md:216`: Theorem 23 Stage 3 uses "the count under H-count".
- `papers/GR.md:827`–`:861` (Appendix A, Theorems A.8 and A.9 and the evaporation trajectory): $d_B = q^{n_B(t)}$, with $n_B(0) = S_{\text{BH}}(0)/\sigma$ (GR:861), a dimension of the boundary factor tied to the black-hole entropy through the boundary-mode count; GR:865 (code F) identifies the remaining Bekenstein-Hawking entropy with the island saddle's leading term.

What the text shows, without classification: the chain is stated with a counting measure ($\Omega_H$, uniform counting on a conserved shell of a finite total system). For $\hbar$ the quantity consumed is the energy derivative of $\ln\Omega_H$ for the hidden sector (GR:86: "the calibration needs only the scalar $\beta_E=\partial s_H/\partial E$"). For $S_{\rm BH}$ and its 1/4, §5 also consumes the value of the boundary count, $\sigma N_{\rm modes} = \sigma A/\epsilon^2 = A/(4l_p^2)$ (GR:316–:318), and Appendix A uses the dimension $d_B = q^{n_B}$ of the boundary factor. H-count also carries the finiteness of the total system (GR:58, :88), and C3 is a lower bound on hidden capacity. No site in the chain states the E3 bound $\|\mathcal C_V\times\mathcal C_B\|\le e^{A/4}$. Whether any step uses that bound implicitly is the question of PLAN Stage 3.

### 3.5 Complete hit list

Every hit, by file, with its provisional code. A FULL entry `n=chNN:m(code)` names its byte-identical chapter line.

| File | Hits | Lines (code) |
|---|---|---|
| `book/README.md` | 1 | 64(K) |
| `book/acknowledgments.md` | 1 | 9(F) |
| `book/appendix-a-prediction-status.md` | 3 | 106(B), 115(C), 117(C) |
| `book/appendix-b-derivations.md` | 2 | 194(G), 196(C) |
| `book/appendix-c-objections.md` | 6 | 32(G), 34(G), 106(A2), 108(B), 110(M), 257(F) |
| `book/bibliography.md` | 4 | 93(R), 119(R), 121(R), 151(R) |
| `book/ch00-introduction.md` | 4 | 9(K), 21(K), 89(K), 97(F) |
| `book/ch01-observation.md` | 9 | 16(G), 30(G), 32(X), 34(B), 59(M), 67(M), 131(M), 165(X), 294(X) |
| `book/ch02-substratum.md` | 15 | 18(G), 24(B), 34(B), 46(G), 56(D), 62(D), 90(D), 112(F), 120(D), 144(G), 190(K), 192(C), 200(F), 216(F), 226(F) |
| `book/ch03-structural-realism.md` | 8 | 20(X), 42(F), 120(C), 162(G), 180(G), 194(K), 212(B), 240(F) |
| `book/ch04-methodology.md` | 5 | 28(F), 44(F), 142(F), 148(C), 204(F) |
| `book/ch05-gauge-structure.md` | 1 | 41(S) |
| `book/ch06-matter-content.md` | 2 | 14(F), 349(F) |
| `book/ch07-gravity.md` | 25 | 10(F), 12(K), 28(M), 59(F), 61(B), 63(C), 80(F), 88(F), 90(C), 94(F), 96(F), 106(F), 110(F), 126(X), 141(F), 147(F), 153(F), 165(K), 191(C), 193(C), 195(K), 197(L), 251(C), 254(F), 294(F) |
| `book/ch08-juno.md` | 2 | 84(X), 101(X) |
| `book/ch09-universality.md` | 14 | 8(F), 14(F), 48(F), 61(F), 88(F), 106(G), 120(F), 129(F), 194(G), 226(F), 256(K), 306(H), 316(H), 330(F) |
| `book/ch14-quantum-computing.md` | 2 | 144(B), 272(B) |
| `book/ch18-beyond.md` | 7 | 126(K), 134(C), 168(B), 170(G), 172(G), 178(A1), 179(A1) |
| `book/ch19-open-problems.md` | 6 | 36(K), 72(X), 118(C), 126(X), 200(G), 216(G) |
| `book/glossary.md` | 6 | 15(F), 27(M), 49(K), 69(X), 81(F), 137(G) |
| `book/preface.md` | 1 | 7(K) |
| `book/readers-guide.md` | 2 | 15(F), 27(F) |
| `papers/Bioinformatics.md` | 1 | 399(X) |
| `papers/Computation.md` | 4 | 120(B), 124(B), 134(B), 144(H) |
| `papers/GR.md` | 53 | 1(F), 18(K), 32(F), 50(M), 58(C), 98(F), 104(F), 132(G), 138(G), 140(C), 156(F), 158(C), 247(X), 255(X), 257(X), 263(X), 308(F), 312(F), 316(C), 318(C), 338(K), 362(K), 364(C), 366(L), 387(C), 426(C), 434(C), 440(C), 452(C), 460(C), 472(C), 551(F), 585(C), 589(A1), 607(C), 623(C), 633(F), 657(C), 665(M), 673(C), 689(H), 699(H), 775(C), 777(F), 785(F), 831(X), 859(F), 865(F), 871(G), 873(G), 875(G), 895(G), 936(R) |
| `papers/Introduction.md` | 1 | 204(R) |
| `papers/Main.md` | 15 | 20(G), 46(G), 48(B), 62(G), 78(M), 226(V), 370(G), 422(G), 600(X), 664(G), 714(B), 722(L), 732(G), 784(G), 883(L) |
| `papers/Medicine.md` | 1 | 31(M) |
| `papers/Methodology.md` | 8 | 21(F), 152(B), 158(G), 381(G), 385(G), 389(G), 391(G), 594(R) |
| `papers/SM.md` | 17 | 46(B), 90(S), 92(S), 122(S), 150(S), 166(F), 182(C), 643(G), 1046(X), 1366(C), 1394(F), 1472(L), 1550(K), 1586(C), 1675(R), 1681(R), 1685(R) |
| `papers/Structure.md` | 50 | 13(H), 53(G), 56(F), 142(C), 154(G), 180(F), 184(C), 224(G), 226(G), 272(G), 304(G), 306(G), 341(C), 439(F), 449(H), 451(B), 453(B), 455(H), 459(H), 463(B), 497(B), 498(H), 504(B), 506(B), 508(B), 510(H), 534(B), 585(X), 669(X), 881(B), 882(F), 884(H), 996(F), 1026(H), 1030(B), 1038(H), 1110(H), 1118(H), 1122(H), 1124(H), 1149(H), 1150(H), 1165(H), 1281(H), 1322(R), 1358(R), 1362(R), 1370(R), 1438(R), 1460(R) |
| `papers/Substratum.md` | 27 | 22(F), 44(G), 46(X), 48(B), 56(G), 62(G), 82(D), 94(G), 123(D), 129(T), 133(S), 201(G), 216(D), 229(D), 239(H), 243(H), 257(G), 262(G), 268(A1), 375(K), 405(C), 419(F), 467(G), 529(F), 534(C), 567(R), 603(R) |
| `book/The-Incompleteness-of-Observation-FULL.md` | 125 | 66=preface:7(K), 103=readers:15(F), 115=readers:27(F), 205=acknowledgments:9(F), 234=ch00:9(K), 246=ch00:21(K), 314=ch00:89(K), 322=ch00:97(F), 349=ch01:16(G), 363=ch01:30(G), 365=ch01:32(X), 367=ch01:34(B), 392=ch01:59(M), 400=ch01:67(M), 464=ch01:131(M), 498=ch01:165(X), 627=ch01:294(X), 650=ch02:18(G), 656=ch02:24(B), 666=ch02:34(B), 678=ch02:46(G), 688=ch02:56(D), 694=ch02:62(D), 722=ch02:90(D), 744=ch02:112(F), 752=ch02:120(D), 776=ch02:144(G), 822=ch02:190(K), 824=ch02:192(C), 832=ch02:200(F), 848=ch02:216(F), 858=ch02:226(F), 883=ch03:20(X), 905=ch03:42(F), 983=ch03:120(C), 1025=ch03:162(G), 1043=ch03:180(G), 1057=ch03:194(K), 1075=ch03:212(B), 1103=ch03:240(F), 1134=ch04:28(F), 1150=ch04:44(F), 1248=ch04:142(F), 1254=ch04:148(C), 1310=ch04:204(F), 1358=ch05:41(S), 1527=ch06:14(F), 1862=ch06:349(F), 1877=ch07:10(F), 1879=ch07:12(K), 1895=ch07:28(M), 1926=ch07:59(F), 1928=ch07:61(B), 1930=ch07:63(C), 1947=ch07:80(F), 1955=ch07:88(F), 1957=ch07:90(C), 1961=ch07:94(F), 1963=ch07:96(F), 1973=ch07:106(F), 1977=ch07:110(F), 1993=ch07:126(X), 2008=ch07:141(F), 2014=ch07:147(F), 2020=ch07:153(F), 2032=ch07:165(K), 2058=ch07:191(C), 2060=ch07:193(C), 2062=ch07:195(K), 2064=ch07:197(L), 2118=ch07:251(C), 2121=ch07:254(F), 2161=ch07:294(F), 2275=ch08:84(X), 2292=ch08:101(X), 2425=ch09:8(F), 2431=ch09:14(F), 2465=ch09:48(F), 2478=ch09:61(F), 2505=ch09:88(F), 2523=ch09:106(G), 2537=ch09:120(F), 2546=ch09:129(F), 2611=ch09:194(G), 2643=ch09:226(F), 2673=ch09:256(K), 2723=ch09:306(H), 2733=ch09:316(H), 2747=ch09:330(F), 3748=ch14:144(B), 3876=ch14:272(B), 4861=ch18:126(K), 4869=ch18:134(C), 4903=ch18:168(B), 4905=ch18:170(G), 4907=ch18:172(G), 4913=ch18:178(A1), 4914=ch18:179(A1), 5110=ch19:36(K), 5146=ch19:72(X), 5192=ch19:118(C), 5200=ch19:126(X), 5274=ch19:200(G), 5290=ch19:216(G), 5557=appendix:106(B), 5566=appendix:115(C), 5568=appendix:117(C), 5875=appendix:194(G), 5877=appendix:196(C), 6191=appendix:32(G), 6193=appendix:34(G), 6265=appendix:106(A2), 6267=appendix:108(B), 6269=appendix:110(M), 6416=appendix:257(F), 6510=glossary:15(F), 6522=glossary:27(M), 6544=glossary:49(K), 6564=glossary:69(X), 6576=glossary:81(F), 6632=glossary:137(G), 6750=bibliography:93(R), 6776=bibliography:119(R), 6778=bibliography:121(R), 6808=bibliography:151(R) |

## 4. Owner-deferred status

- **2026-11-25, deferral and scope of the proposal.** #1245 comment 7166798992 (owner `amaybaum`, record time 2026-11-25T15:24:39Z), quoting the owner: "Prepare this as a research proposal under #1245 after the corrected report is accepted, without activating the investigation yet." The record states the proposal's content "in the owner's words": "which interpretation (cardinality bound or entropy bound) OI's foundational results actually require; which is compatible with the lattice model; whether the entropy interpretation can replace the cardinality interpretation without weakening existing theorems; and whether retiring A1 affects the distinction. 'Do not simply standardize the terminology across the manuscripts. First establish which mathematical statements require which interpretation.'"
- **2026-11-30, kept deferred during the derive unit.** #1245 comment 7272956920 (record time 2026-11-30T08:28:44Z), quoting the owner: "#1245: investigate whether H-BD can be derived or eliminated. Keep E3-VOL deferred."
- **The derive unit's outcome bearing on E3-VOL** (`verification/programmes/gravity/h-bd-derive-1245-20261130/REPORT.md`): "The committed rule gives GAP for counting-measure H-BD, conditional on the E3 cardinality reading, which stays deferred; every non-E3 consumer meets the ELIMINATED condition." Its residual set U* = {U1, U3a, U5a, U10a, U12g} needs a one-layer sector only through the E3 cardinality reading; GR:589's clause U5b is EXCLUDED with need "E3-VOL"; its open-items table lists "E3-VOL and the E3-coupled uses (U1, U3a, U5a, U10a, U12g) | Open; deferred by the owner."
- **Owner reassessment, §7.1 M1** (accepted by the owner; not in the repository; content as given to this unit): "M1. The E3-VOL contradiction. The cardinality reading of E3 is contradicted by the model's own visible configuration count: log\|C_V\| ≈ 10^183 against A/4 ≈ 2×10^122. It is used at GR:589, Sub:92, Sub:268(i) and ch18:178. Bounded route: an owner decision on whether E3 bounds a state count or an entropy (measure); then a paper classification of each E3 consumer under the entropy reading (measure-form H-BD, L10), followed by a minimum-necessary correction with propagation. If the GR normalization requires a cardinality count, the ħ/S_BH calibration is narrowed and stated as such."
- **Owner safeguard** (owner `amaybaum`, 2026-11-30, coordinating conversation), verbatim: "E3-VOL: Do not choose between state count and entropy merely because one interpretation preserves more existing conclusions. Determine what each interpretation physically means, which is justified, and what consequences follow. Allow the possibility that neither interpretation is currently sufficient."
- **Status now.** E3-VOL is an open, owner-deferred cross-corpus inconsistency. This planning authorization activates no investigation of it.

## 5. Reading choices the evidence shows

Each reading is listed with where the corpus states it. Nothing here selects one.

| Reading | What it bounds | Where the corpus states it | Bearing of evidence already on `main` |
|---|---|---|---|
| R-C, count or dimension | The cardinality $\|\mathcal C_V\times\mathcal C_B\|$ of substratum configurations (R-Cs), or the dimension of an emergent Hilbert space (R-Cd), by $e^{A/4}$ | Sub:268(i), which equates the two ("read as a Hilbert-space dimension cutoff, bounds ... $\|\mathcal C_V\times\mathcal C_B\|$"); ch18:178; ch18:168 (capacity); GR:589 (implicitly); appendix-c:106 ("read as a dimension cutoff"); the cited Bao-Carroll-Singh title | Section 1's arithmetic contradicts R-Cs for the selected model, independently of B's thickness (REPORT-r5); this is a finding of mathematical possibility about the conjunction of R-Cs with posits (viii), (xiii) and a scale of order $l_p$, not a judgement of R-Cs's justification. The link on `main` between the two is Main:270, which embeds $\mathcal C_V$ and $\mathcal C_H$ into $\mathcal H_V = \mathbb C^n$ and $\mathcal H_H = \mathbb C^m$ by $\|i\rangle \leftrightarrow x_i$; for that fixed-basis Hilbert space R-Cd has R-Cs's figure. A dimension cap on a Hilbert space fixed otherwise (for example by the observer's degrees of freedom, as in the cited Harlow-Usatyuk-Zhao work) is not addressed by the arithmetic. |
| R-E, entropy of a law (measure) | The entropy of a probability law on the region's configurations | Sub:82 ("The entropy of any bounded region is finite and scales as the area"); appendix-c:106 ("not a count of microscopic configurations") | Main:60: Lemma 3's canonical measure on a finite representative is "the uniform probability" on $\mathcal C_V\times\mathcal C_H$, "with the uniform conditional law on $\mathcal C_H$ in each visible fibre". On that product bijective carrier, under (viii), the marginal on $\mathcal C_V\times\mathcal C_B$ is uniform, and the Shannon entropy of a uniform law equals the logarithm of its support's size; so the canonical law's R-E figure equals R-C's figure (an equality of figures, not of readings). A smaller figure needs a non-uniform law on $\mathcal C_V\times\mathcal C_B$ itself. |
| R-E′, effective distinguishability | A number $e^{S}$ of "effectively distinguishable" states | appendix-c:106 | The term is not defined at the site; whether the corpus defines it elsewhere is open (PLAN Stage 0). |
| R-I, correlation across the boundary | Mutual information $I(V;V^c)$ (or an entanglement entropy) by the boundary size | SM §3.1 Lemma (Area law), SM:122, :150; ch07:61 (Bekenstein and Bousso bounds as "area-law mode counting") | Proved in the model for the mod-q wave equation in the uniform state class under the hypothesis H-$\mu(\varphi,\Theta)$ (assumed, not adopted). It bounds a correlation, not $H(V)$ or $\log\|\mathcal C_V\|$. |
| R-A, admissible states | A count or entropy over the gravitationally or energetically admissible states of the region | Not stated in the corpus; the cited Bousso bound carries light-sheet and energy conditions, and the Cohen-Kaplan-Nelson bound (cited in REPORT-r5, not retrieved) excludes states that would form black holes | Bears also on H-count's energy shell (GR:58). Whether any admissibility criterion is stated in the corpus is open. |
| R-B, boundary layer only | The cardinality $\ln\|\mathcal C_B\| \sim A/4$ of the boundary layer | GR:316–:318 ($\sigma N_{\rm modes} = A/(4l_p^2)$); appendix-c:110; ch01:131 | Compatible with a thin B; changes E3's object from the region to its boundary layer. |
| R-M, boundary mode count and its energy slope | The number $A/\epsilon^2$ of boundary modes, and the energy-dependent part of $\ln\Omega_H$ | GR:58 (H-count), GR:98, GR §5, U2 | A named hypothesis (H-count), stated separately from E3 (GR:58: "S1–S4 do not supply it"). |
| N, none currently sufficient | — | — | A reading may be physically meaningful yet unjustified for this use, or justified yet unable to carry a given consumer. The owner safeguard requires this outcome to be reachable. |

The list is not exhaustive: PLAN Stage 0 admits any other named object, judged on the same two counts.

**What L10 bears on.** L10 is "Measure-theoretic H-BD with a normalized deep law" (`verification/audits/foundations/a1-remainder-20261119/REMAINDER.md`:89, :165; open). Its object is the law on the deep sector $\mathcal C_D$; REPORT-r5's paper step (:252) poses it as coexisting with a maximal-entropy B. A non-uniform deep law leaves the law on $\mathcal C_V\times\mathcal C_B$ unchanged, so L10 does not lower $H(V,B)$ below $\ln\|\mathcal C_V\times\mathcal C_B\|$ and does not supply a smaller R-E figure. A smaller R-E figure would need a non-uniform law on $\mathcal C_V\times\mathcal C_B$ itself. L10 bears on the E3-coupled H-BD clauses (U*), whose GAP verdict is stated for counting-measure H-BD; it does not bear on R-C, R-I, R-B or R-M. The owner reassessment's phrase "under the entropy reading (measure-form H-BD, L10)" therefore does not match L10's content; PLAN Stage 0 puts this to the owner. L10 is not adopted, and no result of it exists on `main`.

## 6. Prior record and novelty check (§A.19)

Searched at the pin: `git grep -l E3-VOL -- verification` (11 files, all in the two H-BD rounds); `git grep -l -i -E 'cardinality reading|entropy reading|dimension cutoff' -- verification` (21 files); #1245's comments mentioning E3 (four, from 2026-11-13 to 2026-11-30).

| Record | What it already holds |
|---|---|
| REPORT-r5 §3, E3-VOL marker; §4 row "E3-VOL"; §8 item 2 | The arithmetic, the cardinality and entropy sites, Main:224's conflation, the Cohen-Kaplan-Nelson background, the classification ELABORATING (existing inconsistency). §8 item 2: a correction of GR:589 "would be reconciled with appendix-c:106 / FULL:6261". |
| CHANGES-r2 row "E3" (line 14) | Reclassification from NEW; sources list extended. |
| h-bd-derive REPORT, Q4 table, U* and open items | The E3-coupled H-BD uses and the GAP verdict conditional on the cardinality reading; E3-VOL deferred. |
| a1exit-ledger X-74 | Queued deletion of Sub:268(i)'s "interpretive premise" sentence; executed (section 2). |
| a1exit-evidence scientific-delta-final-d2c8d803:66 | E3 bound classified A1-independent; Sub:268(i) unedited by the A1 retirement. |
| `verification/audits/manuscript/round-cc-1-corpus-correction/preregistration.md`:642, :648 | Historical A1 text "supported by E3 (the holographic bound read as a dimension cutoff)"; superseded by the A1 retirement. |
| a1-remainder REMAINDER C4, L10 | L10 open. |

**New in this evidence relative to those records** (to be confirmed, not yet classified): the Sub:129 use of E3 in deriving C1 and C4 (code T); SM:46's derivation of the boundary count from the holographic bound; the Structure §7.7.1 claims that the framework produces the holographic bound (Structure:451–:508, :881, :1030); Computation's patch-budget hypothesis and its book form (ch14:272) as a count bounded by area; ch14:144 and ch07:61 (information content of any region; bounds satisfied); ch18:168 (capacity of V and B); the storage-ratio statements Sub:48, ch02:24 and ch03:212; appendix-a G2 named "Bekenstein bound"; Methodology:152 against Main:48; the SM area-law lemma as a third reading (R-I); Main:60's uniform canonical law as the link between R-E and R-C; and the counting form of H-count as the object of the calibration check. The line drift of section 2 is also new.

## 7. Off-`main` references (§A.42 item 8)

| Reference | Classification |
|---|---|
| #1245 comments 7163939634, 7166798992, 7272956920; #1169 comment 7184626125 | Provenance: owner decisions on tier, deferral and scope. No scientific claim here uses their content. |
| The plan's authorization (owner `amaybaum`, 2026-11-30, coordinating conversation; quoted verbatim in Status) | Provenance: authorization. No GitHub record exists yet; the GitHub record is cited with author and time when the plan lands (§A.42 item 7). |
| The owner safeguard (owner `amaybaum`, 2026-11-30, coordinating conversation), verbatim: "E3-VOL: Do not choose between state count and entropy merely because one interpretation preserves more existing conclusions. Determine what each interpretation physically means, which is justified, and what consequences follow. Allow the possibility that neither interpretation is currently sufficient." | Provenance: it governs PLAN Stage 0 and supports no scientific claim. No GitHub record exists yet; the GitHub record is cited with author and time when the plan lands. |
| The owner reassessment §7.1 M1 (owner-accepted; not in the repository) | Provenance for the plan's scope. The defect itself is supported on `main` by REPORT-r5. If the plan lands, the owner record is quoted with author and time (§A.42 item 7). |
| PR #1564 (merged; merge commit `6c970356`, reachable from the pin) | Support on `main`: the H-BD round it landed, including REPORT-r5 and CHANGES-r2, is on `main` and is cited from there; the PR itself, its review comments and its CI are provenance only. |
| Bousso (2002), Bao-Carroll-Singh (2017), Cohen-Kaplan-Nelson, Harlow-Usatyuk-Zhao, Akers et al. | External literature cited by the corpus or REPORT-r5; not retrieved for this evidence. |
