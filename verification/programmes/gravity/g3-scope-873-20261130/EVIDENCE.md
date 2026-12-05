# #873 G3 coupling target: scoping evidence review (rev4)

## 0. Status, pin, scope

- **Unit.** Bounded planning for G3 (#873). Owner `amaybaum`, recorded at #873 comment 7275949448
  (posted 2026-11-30T10:41:43Z), quoted verbatim: "Approved: bounded planning for G3 (#873) and
  δ-condition sourcing (#1216 O5). Execution requires separate approval." and "For G3, keep the E3-VOL
  interpretation open and distinguish a genuinely predictive coupling mechanism from a reformulation
  of existing gravitational assumptions." and "Both plans require independent acceptance before
  execution. Respect the applicable concurrency limits and maintain separate branches and
  artifacts." The record fixes the home `verification/programmes/gravity/g3-scope-873-20261130/` on
  `research/g3-scope-873-20261130`, names Claude as writer for planning, and states: "Whether
  executing it falls under #1169 c.7044998279 is an open owner question."
- **Execution.** Owner `amaybaum`, 2026-11-30T14:00:15Z, recorded at #873 comment 7280724333 and #914
  comment 7280723092, quoted verbatim: "Concurrency cap: Increase to five." and "G3: Approve the
  scoped #1169 lift and execution under its accepted plan." The same instruction, quoted verbatim:
  "Maintain independent reviews, physical justification requirements, preregistration integrity and
  separation between concurrent units. Share established results across investigations rather than
  duplicate work." and "Do not increase administrative or verification complexity merely because more
  investigations are running." The #873 record states that the lift is
  for executing this unit only, under the accepted plan `e4cf094d`, and that the §3 re-pin clause
  applies before any argument.
- **Stage.** Evidence review for a scoping plan. No argument, derivation or computation is made
  here. Nothing is adopted, and no manuscript, Lean, registry or premise change is proposed.
- **Revision.** rev1 applies the independent plan review of rev0 (verdict REVISE; rev0 at
  `4b7851da`): R7 (N7), R11 (§4), R12 (§0, §7) and nits N1, N2, N3 (§5), N4 (§5) and N6 (E13).
  RESPONSE.md maps each item to its change. The pin, hashes and E-items are otherwise unchanged. rev2
  changes only this revision label, to accompany PLAN.md rev2 (re-review of rev1 at `3194788d`,
  ACCEPT-WITH-NITS, nits in PLAN.md only). rev3 applies PLAN.md §3's re-pin clause after the E3-VOL
  corrections landed: the pin and hashes, the execution record, the E3 sites (E17, E18, N7, the new
  E21), the posit-ledger items (xv) and (xvi) (the new E22), the off-`main` rows they need, and F3.
  rev4 answers the re-pin review of rev3 (REVISE; rev3 at `d4b4403d`): E21 and N7 state E3-S from
  `main` text and decision N only, §0 quotes the owner's conditions and corrects the CLPW use, and §4
  adds the OI-AOP-1 acceptance and the review records. RESPONSE.md maps each edit to its cause.
- **Pin.** `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c` (2026-11-30; rev2 pin `73341899`).
  Every repository line number below is at this pin. Between the two pins every changed line of
  `papers/*.md` and `book/*.md` was replaced in place, one line for one line, so no cited line number
  moved; content changed at the cited lines GR:589 and ch18:178 (E17, E21) and Main:722 (the AAIL clause
  only; the CLPW content used in PLAN.md §4 R-C and §5 (CLPW23) is unchanged), and at the newly cited lines of E21 and E22. The
  records of E8–E10, E17 and E18 and the Lean modules of E1–E2 are unchanged. SHA-256 at the pin:
  - `papers/GR.md`: `b7aa7ca6dabb444296eb9e2c3de75e8ab690512c0335550812dce8c5ca742c25`;
  - `papers/Main.md`: `2b6fd8f67a964ee1abd20a5431b3e1eb25eb66d021b6894cbb4bf14ee1cab3ae`;
  - `papers/SM.md`: `7aaf7fc2b14d85ff0bacc910f8e82923b847e0a224e5918a575fee78fa1f3126`;
  - `book/appendix-a-prediction-status.md`: `55a1593ae6f86b1fc4c311b8471dcad0ca78adaebd9831fbdfdf1d9559d1475b`;
  - G3-CF (E8): `c42190ffd2e385f67dad70720ec92fb7405efcfe01c98ebb8f93db1918e8c448`;
  - G3-HOM (E9): `d3b2241c450021c14b23b89b83ed55989a4cb1fbb2e5227c401b6c428c784ba3`;
  - G3-W1 (E10): `222bfcde20d16e0b427ec0bebce9c1d15aae6ba62f93d653447980d8903e2cfc`;
  - H-BD REPORT-r5 (E17): `beea71c12d5ba5d755139a67a67b9b869e7a1dd12a4368a13137b57adbd3b4bf`;
  - H-BD derive REPORT (E18): `e89534819affd01cf157e793f54a3afdf47278f874268bf750ef8ad10ffd85b0`.
- **Method.** Read-only `git show`, `git grep` and `git ls-tree` on the pin; read-only `gh api` GETs;
  arXiv abstract pages fetched to confirm bibliographic records. No computation of any kind.
- **Out of scope.** E3-VOL itself (whether the E3 bound counts states or measures entropy). Its
  Stage 0′ is closed by decision N (#1245 c.7276768866): no reading is selected, E3 remains a named,
  unjustified posit, and Stages 1–5 are unauthorized (E21). This review records how each candidate
  route depends on it and assumes neither reading.

## 1. Sources read

- AGENTS.md at the pin, including §A.19, §A.22, §A.23, §A.24, §A.29, §A.31, §A.34, §A.41,
  §A.42, §A.45–§A.47 and the claim/evidence boundary.
- `papers/GR.md`: abstract (:12) and introduction (:24, :28, :30); §2.3 (:56–:90), including H-count
  (:58), H-balance (:62–:66), H-slope (:74), the nonthermal two-gap witness (:76) and the gap equation
  (:78–:82); §3.1 (:98–:100); §3.2's necessity paragraph (:162); §6 in full (:324–:366); §7 opening
  (:372); §7.1 (:376–:416, read at :378–:384, :404–:416); §7.2 (:418–:440); §7.3 inherited conditions
  (:470); §7.4 (:538–:557); §8.3 (:571–:581); §8.5(c) (:637); §8.7 (:693–:701); §9 (:705–:709); every
  line containing "G3".
- `papers/Main.md`: :14–:18 (abstract, universality of the representation), :232 (phase-locking
  condition (G3)), :562–:566 (equivalence theorem and its remark), :716–:726 (relation to prior work,
  observer-algebra comparisons).
- `papers/SM.md` :158–:162 (lattice corrections to Einstein's equations, conditional).
- `papers/Structure.md` :154 (gauge-axis Level G3), :499 and :510 (G3 as the linearized-graviton
  target).
- `book/appendix-a-prediction-status.md` §A.4.2 (:100–:119); `book/ch07-gravity.md` :167;
  `book/appendix-c-objections.md` :106.
- `verification/programmes/gravity/`: `drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md`
  in full; `drafts/g3-hom-20261119/RESULT.md` :1–:120; `drafts/g3-w1-20261120/RESULT.md` :1–:40;
  `h-bd-1245-20261125/REPORT-r5.md` §3 E3-VOL marker (:194–:235) and §8; `h-bd-derive-1245-20261130/`
  PLAN.md, REPORT.md and PRESERVATION.md at their E3 lines.
- `verification/lean-mathlib/OIBridge/BohrFrequency.lean` :233–:240 (`shift_modsq`) and
  `OIBridge/AntiunitaryInvariance.lean` :285 (`phase_families_shift'`).
- Issue #873: body and all 27 comments to 2026-11-24, and comment 7275949448 (2026-11-30). #1169
  comments 7076731666 and 7078857457; #914 comment 7275947983. #1169 comment 7044998279. The list of open Issues and pull
  requests whose title or body names G3 (#1545, #1429, #1423, #1385, #1309, #1305, #1275, #1255,
  #1052, #1037, #983, #873); bodies read for #1545, #1429, #1275; #1545's comments; the G3-OFFDS record
  at its reviewed head (off `main`, provenance only, §4).
- Literature, bibliographic records confirmed on arXiv abstract pages (§5).
- At the rev3 pin: `git diff 73341899 c5f36e50 -- papers book AGENTS.md verification`; the changed
  E3 sites Substratum:82 and :229, ch02:62, ch07:61, ch18:178, appendix-c:108, GR:589, SM:46,
  Methodology:152, Main:226, :714 and :722, and Structure:451–:504; the unchanged E3 sites
  Substratum:268 and appendix-c:106; Main:42, :44 and the posit ledger at :738; AGENTS.md §A.29 as
  amended. #1245 c.7276768866 and c.7277618675; #873 c.7280724333; #914 c.7276608775, c.7278145390,
  c.7278823197, c.7279706105, c.7280089613 and c.7280723092; the descriptions of pull requests #1667,
  #1669, #1671, #1672, #1674 and #1676.

## 2. The label "G3": four meanings in the corpus

The token is overloaded. The plan uses it in one sense only.

| Use | Where | Meaning |
|---|---|---|
| The coupling obligation | GR:12, :24, :28, :162, :342, :354, :372, :434, :438, :470, :581, :601, :615, :637, :659, :705, :709; ch07:167, :260 ("the open G3 map"); SM:160; #873; frozen ROADMAP L75 ("Covariant matter→boundary coupling (the G3 map)") | Open: covariant field equations, sourcing, Bianchi structure and continuum limit (GR:12); the native stress or flux map (GR:342, :354); the matter-to-boundary coupling (GR:470) |
| Linearized-graviton target | Structure:499, :510 ("the open Level-G3 target of [GR]") | An OI linearized-graviton sector |
| Gauge-axis level | Structure:154, ch03:80, ch07:319, SM:1372 and their mirrors | Fixed-interface substratum representative freedoms |
| Phase-locking condition | Main:232, :238, :242, :264 | V_ik ≠ 0 for all i, k |

Two further uses are unrelated: owner decision "G3" of #1477 (A1 retirement;
`verification/audits/foundations/a1exit-evidence-20261130/g3-assessment-f0fc684e.md`), and the book
appendix A G-row identifiers, which contain no G3 row (G2, G5, G6, G8, G9, G11, G12, G13 at :106–:113).
GR's "Level-G3" (GR:162, :372, :581) is not defined in GR, and GR:30 uses Structure's gauge-axis level
names in the same paper. This is finding F1 (§7).

**In the plan, "G3" means the #873 coupling obligation only**, split as in PLAN.md §1 into
G3-a (dynamical offset decoupling) and G3-b (the value and response of the gravitating constant
sector).

## 3. What `main` establishes for G3

Layers: [K] kernel-checked; [EA] exact algebra; [EC] exact or exhaustive computation; [P-main] paper
derivation in a manuscript; [P-rec] paper derivation in a research record on `main` (model-reviewed
at most, not independently verified mathematics, §A.46 item 8); [stmt] a manuscript statement of
scope or status, with no derivation; [O] external literature.

| # | Item | Source at pin | Layer | Scope and conditions |
|---|---|---|---|---|
| E1 | A common energy shift leaves every fixed-basis transition probability unchanged | `shift_modsq` (BohrFrequency.lean:235); GR:581 | [K] | Operational fact. Not a gravity-source theorem (GR:581; #873 c.6859060590) |
| E2 | Matching spectral phase families up to common scalars differ by one additive energy origin | `phase_families_shift'` (AntiunitaryInvariance.lean:285) | [K] | Reconstruction fact; same limits as E1 |
| E3 | Two gravitational completions, G = 8πG T^cl and G = 8πG(T^cl − ρ_C g), share substratum, partition, reduced transition law, fixed-basis representation and action-scale calibration, and differ in the offset ρ_C | GR:354 | [P-main] | "Invisibility to quantum mechanics is not decoupling from gravity; the latter is a coupling theorem and is what G3 names as open." Descriptive distinction established; dynamical decoupling conditional |
| E4 | S ⇔ D ⇔ Q_fb on every finite horizon; the representation is universal ("representability alone does not distinguish the memory-bearing sector from an ordinary Markov process") | Main:16–:18, :562–:566 (kernel-cited at :564) | Main theorem | Every finite law has the representation, so representability features cannot select a coupling |
| E5 | H-balance and H-slope are selection conditions, not representation theorems: an OI-realizable two-gap family with ω₂ = 2ω₁ and R(ω₁) = R(ω₂) = 1/2 is nonthermal for every inverse temperature | GR:76 | [P-main] | Gives a known non-universal ingredient: thermality is not implied by finite realizability |
| E6 | The ħ calibration ħ = τ_K/β_E uses β_E = ∂s_H/∂E from H-count and the horizon first law dE = c²κ dA/(8πG) | GR:58, :78–:82, :98–:100 | [P-main] | The first law carries Einstein-dynamics content: "The present derivation uses the Einstein equations through Jacobson's relation (§3.1) and does not derive them" (GR:162); also GR:695 |
| E7 | Conditional Jacobson route on the lattice: G_μν + Λg_μν = (8πG/c⁴)T_μν[1 + O(ε²κ²/c⁴)] | SM:160 | [P-main], conditional | Conditional on the geometric construction, the proportional entropy law η = σ/ε², the lattice Bisognano–Wichmann hypothesis, H-Hawking "and on the source coupling of [GR §6.2], open at G3"; input (iii), the energy flux ∫T_μν k^μ dΣ^ν, presupposes T_μν; Λ appears in the conclusion with no fixed value |
| E8 | G3-CF: for complete, conserved T[g,X], T[g,X₀] on one test metric, a common constant density cancels pointwise in ΔT; the test-source weak-field response retains ΔE; first missing input is a native local stress or flux map for a complete pair of localized configurations; reference T^ref and Λ_* are inputs | `drafts/g3-coupling-feasibility-20261118/` | [P-rec] | Supplied covariant matter theory; fixed reference; its conditional field equation uses G_μν as input. Controls: binding, Casimir, common offset. "Passing the algebraic controls with supplied tensors does not identify those tensors with a source generated by the OI evolution" |
| E9 | G3-HOM: on exact de Sitter every candidate attribution rule gives ρ = 3H²/(8πG), w = −1, coefficient 1; off de Sitter R1 (no dynamics), R2 (w = 0 tracker) and R3 (event horizon, w = −1/3 − (2/3)√Ω_de) differ; missing input is the off-de-Sitter horizon energy functional, its temperature and the exchange law; W1-0 narrowed, not closed | `drafts/g3-hom-20261119/RESULT.md` | [P-rec], with [EC] probes | Author record, WIP/UNVERIFIED in its header; model re-review ACCEPT WITH NITS (#1430) |
| E10 | G3-W1: for the published rounded rule, every conserved additive quantity in 47 tested classes is trivial (λN); no rounded class uncertified | `drafts/g3-w1-20261120/RESULT.md` | [EC] over green controls, [P-rec] | Class-specific obstruction to a native local conserved energy; header says no independent review at the record's commit; #873 c.7036602074 reports a later independent reproduction on PR #1452 |
| E11 | ρ_s = E_s/V_H = 3c²H²/(8πG) = ρ_crit; ε² and σ cancel; uses the first-law normalization and the supplied Friedmann scale | GR:422–:432 | [EA] | A normalization identity at every H; it fixes no w(z) (#873 c.7022640763 §3); its use as a source needs G3 (GR:434–:438) |
| E12 | ρ_QFT/ρ_cl ∼ S_dS is a dimensional identity for any Planck-cutoff theory, up to a convention-dependent factor | GR:364 | [EA] | The reading "the entropy of the observer's blind spot — a category error" is conditional on the coupling step (§6.2) |
| E13 | ρ_vac is supplied: ρ_vac = Ω_Λ ρ_crit; its value and dynamics are open | GR:336, :358, :364 | [stmt] | The magnitude is an explicit empirical input: class E under AGENTS.md's S/C/L/R/P/M/E definition ("Some specific input enters the chain from experiment"), applied to GR's "supplied". Appendix A has no row for it; the G3-SCOPE planning table (#873 c.7022640763, provenance) lists it as E |
| E14 | The Type II coefficient depends on the physical attribution of the boundary budget; the counterfamily ρ₀ + A(H² − H₀²) + B(H² − H₀²)² admits the same bookkeeping for arbitrary B | GR:378–:384 | [EA] for the counterfamily | Concrete easy-to-vary witness (§A.29) |
| E15 | Weak-field gravity at the framework's own G: Newtonian limit and Poisson equation; consistency only; N_dof = A/l_p² adopted; nonlinear G_μν = 8πG T_μν not established | GR:699–:701 | [P-main] | "they reproduce Newtonian gravity at the framework's own G, not a new prediction" |
| E16 | Laboratory superposed sources: completions (a) substratum configuration, (b) hidden-sector average, (c) emergent near field; selection and coherence consequences open | GR:352 | [stmt] | Would fix the prediction for gravitationally mediated entanglement and gravitational decoherence tests |
| E17 | E3-VOL marker: E3 read as a cardinality cutoff on C_V × C_B (Sub:268(i), GR:589, ch18:178) is contradicted under ledger (viii) by log\|C_V\| ≈ 1e183 against A/4 ≈ 2e122; the corpus also carries the entropy reading ("an entropy-based bound … not a count of microscopic configurations", appendix-c:106) | `h-bd-1245-20261125/REPORT-r5.md` §3 :203–:207 | Arithmetic, corpus trace | ELABORATING; an existing cross-corpus inconsistency, recorded as unresolved by decision N (E21). The site list is the record's: at this pin GR:589 no longer states the cardinality reading, ch18:178 states the bound conditional on the dimension-cutoff reading, and Main:226 gives ln\|C_V\| ∼ 10^183; decision N's record places the conflict under ledger items (viii) and (xiii) (E21) |
| E18 | Every non-E3 consumer of H-BD is eliminated by the collar form; the residual is consumed only by E3-cardinality uses | `h-bd-derive-1245-20261130/REPORT.md` :21–:40; PRESERVATION.md :42 | [P-rec] | E3-VOL "Open; deferred by the owner"; its Stage 0′ has since closed by decision N with no reading selected (E21) |
| E19 | Observer algebra: finite regions carry full matrix algebras; the infinite-region completion is a quasilocal C*-algebra with no state or representation selected; no von Neumann closure, no type II algebra, no relation to CLPW's algebra or entropy is derived | Main:724; GR:366 | [stmt] | Open |
| E20 | Necessity routes (gravitational closure, Lovelock, spin-2) would give Einstein–Hilbert with undetermined G and Λ from hypotheses not established (single cone, massless spin-2 bound state, no extra light modes) | GR:162 | [stmt] with [O] | G and Λ undetermined by these routes |
| E21 | E3 at the pin: the entropy of a bounded region is bounded above by a quantity of order its boundary area, a theoretical input not itself observed (Sub:82; ch02:62); the holographic-bound programmes motivate E3 and do not establish it, E3 enters as a posit, and whether the visible sector is compatible with the bound is unresolved (appendix-c:108); the dimension-cutoff reading is stated as a condition (Sub:268(i); ch18:178); appendix-c:106, framing the bound "read as a dimension cutoff" on the visible sector and the boundary layer, states: "This is an entropy-based bound that holds under the physical assumptions of E3, not a count of microscopic configurations"; C_B's finiteness and the boundary count come from the counting hypothesis H-count, motivated by the bounds (GR:589; SM:46), which "motivate the counting but never serve as a premise of it", whether the emergent theory satisfies them being unresolved (ch07:61); holographic bounds are not premises of finite representatives (Main:714); ln\|C_V\| ∼ 10^183 (Main:226). Owner decision N (`amaybaum`, #1245 c.7276768866, 2026-11-30T11:15:23Z): "E3 remains a named, unjustified posit, not an established consequence of OI"; the conflict "remains explicitly unresolved"; "No count, entropy or admissibility reading is privileged"; "An independently justified admissibility criterion or probability law remains an open scientific problem, not a newly adopted premise"; "Any existing result dependent on E3 remains conditional on it" | Sub:82, :268; ch02:62; ch07:61; ch18:178; appendix-c:106, :108; GR:589; SM:46; Main:226, :714; #1245 c.7276768866 | [stmt]; owner status record | No reading of E3 is established. The plan's E3 readings rest on the manuscript text listed here and on decision N's quoted words; the E3-VOL memo (off `main`, §4) is provenance only |
| E22 | Posit-ledger items (xv) the finite-capacity clause (the observer has finitely many distinguishable internal states; stipulated, not derived from Axioms 1–2; the input from which Lemma 1 gives a finite visible configuration space, consumed through Lemma 1 throughout §2–§3) and (xvi) composition (the update over t ticks followed by s ticks is the update over t+s, so the evolution is φ^t; not implied by Axiom 2; motivated by time-translation invariance of the law; excludes no finite-horizon law on a finite visible alphabet; consumed by the recurrence theorems, Lemma 3's invariant measure, the channel family and its CP-indivisibility, the causal cone, class (D) of §3.4 and §4.6). The ledger counts fifteen items | Main:738; Main:42, :44 | [stmt] (posit ledger) | Posits, each with its stated motivation and dependents. Their bearing on routes R-A to R-F is noted in PLAN.md §4 and not decided |

**Appendix A.** No G-row tracks G3. §A.4.2 lists the vacuum-energy level distinction, its compression
ratio and ρ_s = ρ_crit as consistency or descriptive relations, outside the counts (:115–:117).

**Planning record.** #873 body: Tier High (provisional), Readiness ready, Authorization not
authorized. The G3-SCOPE proposal (#873 c.7022640763) maps current standing and names the
homogeneous source as the bottleneck; its proposed block was a proposal. #873 c.7123396974
(2026-11-24) records that planning authorization "does not lift the prohibition on new
gravitational-mechanism units (#1169 c.7044998279) for any execution". #1169 c.7044998279
(`amaybaum`, 2026-11-20T16:37:21Z): "No new gravitational-mechanism unit is authorized."

## 4. Off-`main` references, traced (§A.42 item 8)

| Reference | Content used | Classification (§A.42 item 8) |
|---|---|---|
| G3 unit 1, unit 2(a), B_G records on PR #1275 (heads `e81e4fb2`, `1ad01923`, `8d661a64`) | None. G3 "remains (C)" is quoted from #873 comments as planning status | Provenance |
| QB5(a) preregistration frozen at `8dd0de90` (#873 c.6872998421), execution not authorized | None. The plan must not classify its inventory rows (PLAN.md §8) | Provenance; overlap guard only |
| G3-OFFDS (PR #1545, reviewed head `9b84dbe9`): under the Kodama–Hayward completion (imported, not adopted) R1 in its Misner–Sharp reading is selected and fixes no w(z) or Λ_eff; without it none is selected | Route choice only (route D obstacles) | Provenance; no plan statement rests on it |
| G3-TEMP, G3-HCOUNT reviews on #873 | None | Provenance |
| BTFR-z (PR #1429) | None; the a₀(z) test is a separate unit | Provenance |
| #1430 review comments on G3-HOM (E9) | Review status only. E9's content is read from the record on `main` | Provenance (model review) |
| #873 c.7036602074 and the PR #1452 reproduction (E10) | Review status only. E10's verdict is read from `RESULT.md` and its checks on `main`; no plan statement rests on the reproduction | Provenance |
| #873 c.6859060590 (E1, "not gravity-source theorems") | None beyond what GR:581 states on `main` | Support on `main` (GR:581); the comment is provenance |
| #873 c.7022640763 (G3-SCOPE planning map; E13) | Planning context and E13's class label, which is supported independently by GR:336 and AGENTS.md's class definition | Provenance |
| #873 c.7275949448 (2026-11-30 authorization) | Authority for planning, home and branch, writer, open #1169 question | Provenance of authority, quoted with author and time (§A.42 item 7) |
| #1169 c.7044998279, c.7076731666, c.7078857457; #873 c.7123396974 | The gravitational-mechanism prohibition, its explicit lift for G3-OFFDS, and the concurrency limits | Provenance of authority and restriction |
| #914 c.7275947983 (E3-VOL correction planning record) | That a separate E3-VOL plan exists; used only for PLAN.md §3's re-pin clause | Provenance |
| #873 c.7280724333; #914 c.7280723092 (2026-11-30 execution records) | The scoped lift, execution approval, the cap of five lanes and the lane list | Provenance of authority, quoted with author and time (§A.42 item 7) |
| #914 c.7276608775, c.7278145390, c.7278823197, c.7279706105, c.7280089613 | Earlier cap statements, read for PLAN.md §7's concurrency check, superseded by c.7280723092 where they conflict; c.7278823197 item 6, the acceptance of OI-AOP-1's result at `354be70e` | Provenance of restriction |
| The plan review of rev0, the re-review of rev1 and the re-pin review of rev3, with their verdicts | The verdicts cited in PLAN.md's revision line and RESPONSE.md | Provenance; not in the repository or on PR #1663; held in the coordinating session's records |
| #1245 c.7276768866 (decision N), c.7277618675 (motivation policy) | The status of E3 quoted in E21 | Provenance of owner status decisions, quoted with author and time; the manuscript statements E21 uses are on `main` |
| E3-VOL Stage 0′ memo (PR #1661; `572f5f79`, delta-checked at `39a392df`, as cited by decision N) | None. Cited by decision N as the record of Stage 0′ | Provenance; no plan statement rests on it (E21) |
| Descriptions of pull requests #1667, #1669, #1671, #1672, #1674, #1676 | Which sites changed between the pins, and why | Provenance; the changed text is on `main` |

## 5. Literature (bibliographic records confirmed; content at abstract level unless stated)

Records below were confirmed on arXiv abstract pages or Crossref. "Abstract" means the content used is
in the abstract; "background" means it is standard but was not read in the source here, and execution
must confirm it from the source text before any classification rests on it.

| Key | Record | Content used, and its level |
|---|---|---|
| J95 | T. Jacobson, "Thermodynamics of Spacetime: The Einstein Equation of State", Phys. Rev. Lett. 75, 1260 (1995), doi:10.1103/PhysRevLett.75.1260, arXiv:gr-qc/9504004 | Abstract: Einstein's equation from δQ = T dS on all local Rindler horizons, with δQ and T the energy flux and Unruh temperature. Background, not retrieved in full: δQ fixes only T_ab k^a k^b for null k, so the cosmological constant enters as an undetermined integration constant |
| J16 | T. Jacobson, "Entanglement Equilibrium and the Einstein Equation", Phys. Rev. Lett. 116, 201101 (2016), doi:10.1103/PhysRevLett.116.201101, arXiv:1505.04753 | Abstract: for first-order variations of conformal fields, vacuum entanglement in small balls at fixed volume is stationary iff the Einstein equation holds; for nonconformal fields "modulo a conjecture about the variation of entanglement entropy" |
| CGM16 | H. Casini, D. A. Galante, R. C. Myers, "Comments on Jacobson's 'Entanglement equilibrium and the Einstein equation'", JHEP 03 (2016) 194, doi:10.1007/JHEP03(2016)194, arXiv:1601.00528 | Abstract: holographic results for relevant operators with low conformal dimension "seem to conflict with Jacobson's assumption"; ways to circumvent are discussed |
| CKN99 | A. G. Cohen, D. B. Kaplan, A. E. Nelson, "Effective Field Theory, Black Holes, and the Cosmological Constant", Phys. Rev. Lett. 82, 4971 (1999), doi:10.1103/PhysRevLett.82.4971, arXiv:hep-th/9803132 | Background: an infrared–ultraviolet bound on effective field theory that ties the zero-point cutoff to the horizon scale; cited in REPORT-r5 for E3-VOL |
| Li04 | M. Li, "A Model of Holographic Dark Energy", Phys. Lett. B 603, 1 (2004), doi:10.1016/j.physletb.2004.10.014, arXiv:hep-th/0403127 | The c = 1 event-horizon form w = −1/3 − (2/3)√Ω_de as quoted in G3-HOM (E9). The general-c form is background and must be confirmed from the source text before use (PLAN.md C-PRED) |
| CLPW23 | V. Chandrasekaran, R. Longo, G. Penington, E. Witten, "An Algebra of Observables for de Sitter Space", JHEP 02 (2023) 082, doi:10.1007/JHEP02(2023)082, arXiv:2206.10780 | As cited at Main:722: adding an observer to QFT in the static patch gives a type II₁ algebra with a renormalized entropy |
| W89 | S. Weinberg, "The cosmological constant problem", Rev. Mod. Phys. 61, 1–23 (1989), doi:10.1103/RevModPhys.61.1 | Background: a no-go for adjustment mechanisms, under its hypotheses (a local field theory with finitely many fields whose vacuum is translation invariant, with the adjustment reaching a flat-space solution without fine-tuning). Hypotheses to be confirmed from the source text |
| KP14 | N. Kaloper, A. Padilla, "Sequestering the Standard Model Vacuum Energy", Phys. Rev. Lett. 112, 091304 (2014), doi:10.1103/PhysRevLett.112.091304, arXiv:1309.6562 | Abstract: matter-sector dimensional parameters made functionals of the spacetime 4-volume sequester all matter vacuum energy from curvature; the universe must be finite in spacetime |
| ADGS04 | M. Ahmed, S. Dodelson, P. B. Greene, R. Sorkin, "Everpresent Lambda", Phys. Rev. D 69, 103523 (2004), doi:10.1103/PhysRevD.69.103523, arXiv:astro-ph/0209274 | Abstract: unimodular gravity and causal-set discreteness give a fluctuating Λ of the order of the ambient density. Background: Λ ∼ N^{-1/2} in Planck units, N the number of spacetime elements |
| PP14 | T. Padmanabhan, H. Padmanabhan, "Cosmological Constant from the Emergent Gravity Perspective", Int. J. Mod. Phys. D 23, 1430011 (2014), doi:10.1142/S0218271814300110, arXiv:1404.2284 | Abstract: conditions for solving the cosmological constant problem in the emergent-gravity paradigm. Background: the value fixed through a cosmic-information postulate (CosMIn) |
| F07 | S. A. Fulling, K. A. Milton, P. Parashar, A. Romeo, K. V. Shajesh, J. Wagner, "How does Casimir energy fall?", Phys. Rev. D 76, 025004 (2007), doi:10.1103/PhysRevD.76.025004 | Cited in G3-CF. Background: in their idealized setting the finite Casimir interaction energy gravitates as its inertial mass |
| R05 | S. Rainville et al., "A direct test of E=mc2", Nature 438, 1096–1097 (2005), doi:10.1038/4381096a | Cited in G3-CF. Inertial mass–energy benchmark for binding energy (not a gravitational measurement) |
| EvEMU11 | G. F. R. Ellis, H. van Elst, J. Murugan, J.-P. Uzan, "On the Trace-Free Einstein Equations as a Viable Alternative to General Relativity", Class. Quantum Grav. 28, 225007 (2011), doi:10.1088/0264-9381/28/22/225007, arXiv:1008.1196 | Background: in the trace-free equations vacuum energy does not source curvature and Λ reappears as an integration constant |

## 6. What the evidence implies for scoping (inputs to PLAN.md, not conclusions)

- **N1. Offset blindness has two sources on `main`.** E1–E3 show that transition data cannot see ρ_C.
  In any Clausius-on-null-horizons route (E7, J95), a term ρ_C g_μν drops out of T_μν k^μ k^ν because
  g_μν k^μ k^ν = 0 for null k [EA]. Such a route therefore gives G3-a at the cost of a free Λ: it
  cannot deliver G3-b. The trace-free equations (EvEMU11) are the known continuum analogue.
- **N2. Circularity risk for the horizon route.** E6 shows that OI's β_E, T_cl and ħ use the horizon
  first law, which GR:98 and :162 attribute to Einstein dynamics through Jacobson's relation. A
  Jacobson-type derivation of Einstein's equation from OI's η and T would then re-import its own
  conclusion unless η and T are fixed without the first law. Whether they can be is a decidable
  paper question for the scoping unit (PLAN.md R-A, node A1).
- **N3. The native source is the shared bottleneck.** E7's input (iii) presupposes T_μν; E8 names the
  native local stress or flux map as the first missing input; E9 and E10 narrow and obstruct the
  native conserved energy (W1-0) for the published rule in the tested classes. Every route needs
  the source in some form.
- **N4. Normalization identities masquerade as predictions.** E11 (ρ_s = ρ_crit at every H) and E9
  (coefficient 1 on exact de Sitter for every rule) reproduce inputs. E12's ratio is a dimensional
  identity. E14 is adjustable. These are the plan's reformulation controls.
- **N5. Decoupling alone fixes no value.** G3-a alone leaves Λ free, as in unimodular gravity
  (EvEMU11), and the 10^122 problem is the problem it was built to fix. Under §A.29 the target needs at
  least one further output:
  ρ_vac (or Ω_Λ at given H₀ at the measured level, §A.24), w(z), ν, the gravitational response to a
  change of vacuum state (GR §8.3, Higgs-scale example at :575), relative-energy sourcing beyond the
  GR test-source result (E8), or the laboratory completion (E16).
- **N6. Universality.** E4 rules out mechanisms whose every load-bearing ingredient is common to all
  finite laws. E5 supplies a known non-universal ingredient (thermality) for the control.
- **N7. E3-VOL dependence (hypothesis for execution to decide).** Both readings make a bound
  available: E3-C bounds the count of configurations, and E3-S bounds the number of effectively
  distinguishable states by e^{S_dS}. At the rev4 pin E3-S is an upper bound on entropy of order the
  boundary area (Sub:82); whether it restricts any configuration of (S, φ) needs an admissibility
  criterion or probability law, which decision N records as open (E21). CKN99 is an energy bound tied to black-hole formation, not a
  count of configurations, so a horizon-scale cutoff on the zero-point sum is not tied to E3-C alone.
  What may differ between the readings is whether the lattice's configurations and mode count are
  themselves bounded; E17 records that E3-C conflicts with the lattice visible count under ledger
  (viii) and (xiii), and decision N records the conflict as unresolved (E21). Which route conclusions
  depend on the reading is decided in execution, not here, and is carried as a named open input (PLAN.md §3).

## 7. Findings for a separate owner decision (not edited; §A.25, §A.27)

- **F1. The G3 label.** GR uses "G3" and "Level-G3" for at least three objects (field equations, the
  native stress or flux map, the matter-to-boundary coupling) without a definition, Structure:499 and
  :510 use it for a linearized-graviton sector, and Structure:154 and GR:30's level vocabulary use
  "Level G3" for a gauge-axis level. A reader can conflate them. A definition or rename would be a
  manuscript correction, or an identifier migration under §A.48 item 3.
- **F2. Authorization record.** Closed: the authorization is recorded at #873 c.7275949448 (§0).
- **F3. Standing restriction.** The unit states and classifies coupling mechanisms, which is close to
  the subject of #1169 c.7044998279. The owner lifted that prohibition explicitly for G3-OFFDS ("The
  earlier prohibition on new gravitational-mechanism units (c.7044998279) is lifted explicitly for this
  one bounded, paper-only investigation", #1169 c.7076731666, 2026-11-22T08:46:51Z). Execution of this
  unit therefore needs an explicit lift of its own (PLAN.md OQ-1). Closed: the scoped lift is recorded
  at #873 c.7280724333 (§0).
