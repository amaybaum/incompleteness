# #1245 H-BD derive-or-eliminate unit: evidence review

## 0. Status, pin, scope

- **Unit.** Bounded, paper-only unit under #1245, authorized by the owner on 2026-11-30 (amaybaum; record #1245 comment 7272956920, record time 2026-11-30T08:28:44Z, not edited since), quoted: "#1245: investigate whether H-BD can be derived or eliminated. Keep E3-VOL deferred." and "Both are authorized as bounded, paper-only investigations, with Claude as writer and independent plan and result reviews." and "No new physical postulates, computational experiments, manuscript changes or automatic merges are authorized."
- **Stage.** Evidence review and plan only. No argument is made here. Nothing is adopted, and no manuscript, Lean or premise change is proposed.
- **Branch and home.** `research/hbd-derive-1245-20261130`; `verification/programmes/gravity/h-bd-derive-1245-20261130/`.
- **Pin.** `main` at `bfb66ac35435cb89bcb898167a103d3132d641a9` (2026-11-30). Every repository line number below is at this pin. `papers/GR.md` at the pin has SHA-256 `dd2c905af94b967f22b59c2e00be966a4d66a9cc9c9c922181b8cdb502610f71`. The landed round's `REPORT-r5.md` has SHA-256 `beea71c12d5ba5d755139a67a67b9b869e7a1dd12a4368a13137b57adbd3b4bf` and was last written by `588caa7f`.
- **Method.** Read-only `git show`, `git grep`, `git ls-tree` and `git log` on the pin, and read-only `gh api` GETs. No computation of any kind was run.
- **Out of scope.** E3-VOL, which asks whether the volume bound concerns the number of states or their entropy. The owner deferred it (c.7166798992; c.7272956920).

## 1. Sources read

- AGENTS.md at the pin, including §A.19, §A.22, §A.25, §A.29, §A.31, §A.34, §A.42, §A.45–§A.47 and the claim/evidence boundary.
- #1245: the body (planning-status block, question, five candidate routes, success criteria, controls) and all 15 comments, 6818702013 through 7272956920.
- #1244 comment 6817631738 (item 3 audit) and comment 6818164393 (posit record).
- PR #1564: all six comments. These comprise the review order note 7164518106, the review of r1 (7166704115), and the delta reviews of r2 (7167216051), r3 (7169924204), r4 (7169927556) and r5 (7170024101).
- The landed round, `verification/programmes/gravity/h-bd-1245-20261125/`: REPORT-r5.md in full, plus the file list and the head of P3-EVIDENCE.md.
- `papers/GR.md`:
  - :110–144, all of §3.2 Steps 2–4;
  - :589 and :679;
  - Appendix B, :871–905.
- `papers/Main.md`:
  - §3.3, the coupling-graph causal cone (:370);
  - :424;
  - the posit ledger (:738), items (vii)–(xiii).
- `papers/Substratum.md` :56, :62, :262 and :268. `papers/Methodology.md` :353.
- The H-BD sites in the book chapters and in `book/The-Incompleteness-of-Observation-FULL.md` (section 4).
- `verification/lean-mathlib/OIBridge/RegionTower.lean`, Section B, the causal cone (:242–309).
- `verification/programmes/black-hole-information/bh01_access_v1/REPORT.md`, the header and C4 (:118–134).
- `verification/audits/foundations/a1-remainder-20261119/REMAINDER.md`, rows C3, C4 and L10.

The local working tree is an older checkout (`556cfb08`). Everything above was read from the pin's objects, not from the working tree.

## 2. What the landed round (REPORT-r5) established

Layers used below:
- [P-main]: a paper proof on `main`;
- [K]: kernel-checked;
- [logical]: a short argument from definitions;
- [dim]: dimensional analysis.

"Reviewed" names the independent review that checked the item.

| # | Item | Verbatim source (REPORT-r5) | Layer | Scope and conditions | Review |
|---|---|---|---|---|---|
| E1 | Locality gives exactly the cone | "For a site-local bijective update, the Lieb-Robinson-type bound is the exact graph cone (Main sec. 3.3), with no tail. [...] D is adjacent to B, so D-to-B influence is inside the cone after one step. Hence no locality or propagation-speed principle bears on H-BD." | logical | Site-local bijective updates | r1 review: correct in substance |
| E2 | R1, exact threshold | "If eps_f < 1/q, then phi has no inter-site dependence: G_phi is empty, every partition is closed, and T(t) is a permutation for all t, so (C1) fails everywhere." | P-main (on `main` as a research record, not a manuscript theorem) | Counting measure; ledger (viii), (ix), (x), (xi), with (xiii) and (xi)'s second clause for the last step; one GR cut; q is the size of the read neighbour data; 1/q^k for range r > 1 | r1 review (r1 form); r2 delta: "R1 (single cut under (xi)): correct." |
| E3 | R1 without (xi) | The same conclusion holds under "observer-uniform" H-BD | P-main | An extension that GR does not state | r2 delta |
| E4 | R2(a), per-link transfer | "eps*(e) <= -ln(1 - eps_f)/N'_e"; at tau_BD ~ 1/H, "eps* <~ 3e-183" | P-main | (viii)–(xi); the independent set has disjoint V ∪ B read sets | r1 review: correct. Open nit: N' ~ (A/4)/6 should be about (A/4)/11; ln q ~ 420 is unchanged (r2 delta nit 4, not applied in r5) |
| E5 | R2(c), one-step hybrid bound | "sum_j \|T_ij(Delta t) - delta_{j, pi(i)}\| <= 4 sum_{V-B read links} eps*(e)" | P-main | Same as E4 | r1 review: correct, constant included |
| E6 | R2(d), multi-step bound | "sum_j \|T_ij(n Delta t) - delta_{j, v_n}\| <= 2 n delta <= 4 n sum eps* = O(t/tau_BD)" | P-main | Finite C_H, counting measure, injective phi. Reviewer's derivation, checked by the writer | r2 delta: "R2(d): correct; I could not break it." |
| E7 | Consequence | "Under (viii) + (xi), a bound on D-to-B influence is a bound on all hidden-to-visible influence at the cut." | P-main | Same as E4; the observer-uniform alternative was removed | r2 delta |
| E8 | Q1 conclusion | "H-BD does not follow from OI's principles. Under ledger (xi), at the single GR cut, it is contradicted below the q-threshold (R1) and reduces to an inert hidden sector above it (R2)." | P-main | Counting-measure H-BD on finite C_H; site-local bounded-range rules | r2 delta |
| E9 | Route 2 (typicality) closed | "The H-BD fraction is a property of the rule under counting, not of states, so typicality over states cannot lower it." | logical | Counting-measure H-BD | r1 review (Route 2 not singled out) |
| E10 | Route 3 (observer-relative partition) closed | "Defining B as everything that influences V within the window gives B = B_n, which is the cone form. It is not circular, but it is not thin. Requiring B to be thin is then the whole of H-BD." | logical | None stated | Same |
| E11 | Route 4 (restated (C2)) closed | "A (C2) that bounds influence is H-BD under another name" | logical | Main-independence rule | Same |
| E12 | Route 1 (causal) and Route 5 (horizon) | "Route 1 (causal) yields the cone form (P3, P5). Route 5 found no independent fix of tau_BD (P3)." | P-main (P3 preserved verbatim in P3-EVIDENCE.md) | Same | r3 delta |
| E13 | Q3, the 1/H scale | "The 1/H in H-BD cannot be obtained non-ad hoc. It should be replaced by the geometric statement tH in the cone form, which is derivable apart from the c-calibration factor." The Gibbons-Hawking rate match is BORDERLINE. | P-main + dim | The collar's thickness relative to R_H is tH. This controls "geometric thinness", not the deviation from a one-layer law. | r1 review: "The tH result is correct" |
| E14 | Q4, cone sufficiency | "Every identified use of H-BD or Step 2 is carried by the cone form plus App. B, in exact, window-dependent form. H-BD's only non-replaceable content is time-uniformity with a fixed one-layer B, which none of these uses consumes (consistent with P7(iii))." | Paper trace (a table, without written replacement statements) | The E3 row and the H-count/H-slope boundary-mode picture lie outside the claim | r1 review CF: "correct for every use that cites H-BD or Step 2"; headline narrowed in r2 |
| E15 | Cone form, baseline | GR (a) "is a paper derivation from Main sec. 3.3 (the coupling-graph cone) and App. B. It is exact and parameter-free. I did not check its Lean status." | P-main; see section 4 for [K] | Bijective, site-factorized update; uniform prior on C_{B_n}; App. B (D1)–(D5) for any deep cardinality | r1 review CF |
| E16 | Sec. 6 open paper step | "Decide whether a measure-form H-BD (L10) with a non-uniform deep law can coexist with maximal-entropy B and homogeneity. That is the only escape R2 leaves open." | Not attempted | A non-uniform deep law is a hypothesis on the prior | Not reviewed |

The owner accepted r5's mathematical results "in substance" (decision quoted in REPORT-r5 Revision r4; #1169 c.7169906297). Landing was authorized at #1169 c.7171625550 and merged as `6c970356`.

## 3. What the reviews found, and what remains open

- **Resolved by r2–r5.**
  - R1 was restated under (xi) at the single GR cut, and its novelty narrowed: it is ELABORATING relative to P3 for the linear case and unresolved for general nonlinear rules.
  - The observer-uniform alternative was removed from R2.
  - R2(d) was made rigorous by the injectivity argument.
  - The terrace geometry was proved.
  - The Q4 headline was narrowed to "every identified use of H-BD or Step 2".
  - E3-VOL was reclassified as an existing cross-corpus inconsistency.
  - The section 8 item 4 qualifier was restored.
  - The A.42 item 8 classifications were applied.
- **Open, non-blocking nits.**
  - r2 delta nit 1: drop "and 6" in "R1 without (xi)".
  - Nit 2: "the read component of x_{i+e}".
  - Nit 3: "up to gauge", as in Main (xi).
  - Nit 4: the N' constant.
  - r5 delta N1–N3, which concern provenance formatting.

  The record landed with these as they stand. None changes a result.
- **Open, substantive.**
  - O1. Q4 (E14) is a trace. It writes no replacement statement and no per-use proof that the cone form implies what each consumer uses. The r1 review checked the rows against the text, not against written statements.
  - O2. "time-uniformity with a fixed one-layer B" is named as H-BD's only content that cannot be replaced. Whether any statement weaker than H-BD but stronger than the cone, such as one about the transition law rather than about pointwise outputs, is derivable or survives in the selected model is not addressed. R1, R2 and GR:128 all concern the pointwise fraction.
  - O3. The Step 4 picture (GR:144, "the same physical degrees of freedom: the boundary modes V × B") was placed outside Q4's claim, and no derivation consumes it. Whether the selected model supports even a law-level version of it is open.
  - O4. E16 (measure-form H-BD, L10). This is a prior hypothesis, so it is not open to this unit.
  - O5. Q2's homogeneity argument remains a sketch, as r5 states.
- **Reviewer limitations carried forward.** The literature was cited from background knowledge. The Lean status of the cone was not checked; section 4 below supplies it.

## 4. The source: GR §3.2 at the pin, and what its conclusion needs

**Structure (GR:110–144).**
- Step 2's lemma (GR:112), part (a), is the exact cone statement. For every n ≥ 1 and every d* ∈ C_{D_n}, T_ij(nΔt) = T^{(B_n)}_ij(nΔt).
- Part (b) (GR:116–120) gives the bound Σ_j |T_ij − T^{(B)}_ij| ≤ 2t/τ_BD "Under H-BD".
- H-BD (GR:122) is posited: "There is a map φ^{VB} of C_V × C_B to itself such that, for every (v, b), the V × B component of φ(v, b, d) differs from φ^{VB}(v, b) for at most a fraction Δt/τ_BD of d ∈ C_D."
- The proof of (a) (GR:124) uses [Main §3.3] and counting. The proof of (b) (GR:126) uses injectivity and counting on finite C_D.
- GR:128 gives the frozen-D example and the linear dichotomy. "Under (vii), H-BD with τ_BD > 2Δt therefore holds if L = 0 [...] and fails if L ≠ 0. The update displayed in [Main §3.2] has L ≠ 0 at every cut where a boundary site has a deep neighbour".
- GR:130 gives the 10^-32 figure "when τ_BD ≳ 1/H, a value S1–S4 do not fix". It continues: "the emergent generator Ω_eff, as far as those data fix it, depends only on that local update and its causal cone; under H-BD those data agree with the one-layer law T^(B)_ij(t) to within 2t/τ_BD". It also states that "Steps 2 and 3 are consistency checks [...] and no result of §8.5(b) uses them."
- GR:132–138 is the corollary on deep-sector cardinality: exact clauses from (a) and App. B, plus H-BD clauses at O(t/τ_BD).
- GR:144, Step 4: "Under H-BD, Step 2's boundary-only dependence shows [...] fixed, up to O(t/τ_BD), by these same V × B dynamics; the matching does not use it".

**Kernel support for (a).** `OIBridge/RegionTower.lean` proves two statements:
- `iterate_dependsOnlyOn_ball`: after k steps, a function that depends only on A depends only on the k-ball of A.
- `readout_unaffected_outside_ball`.

The setting is a single alphabet Q, Finset neighbourhoods and a CouplingGraph structure. This is [K] support for the pointwise dependence step of (a) with a homogeneous alphabet. The counting step (|C_{D_n}| identical terms under the uniform prior) is [P-main] at GR:124 and App. B, Lemma B.3. This review did not check that the module builds at the pin.

**The exact statement the conclusion needs.** The Issue states the need as step (ii)'s conclusion: "the deep sector D has negligible effect on the visible–boundary dynamics for t ≪ τ_B". The operative statements that GR §3.2's text and the corollary use are N1 and N2. For a finite system with the uniform hidden prior, or under (D1)–(D5) for any deep cardinality:
- **N1.** For every n ≥ 1, every m ≤ n and every x_i, x_j, T_ij(mΔt) does not depend on the configuration, cardinality or prior of the deep sector beyond B_n. This is (a), together with App. B's T_ij(mΔt) = |F|/|C_{W_n}|.
- **N2.** Two systems with the same update on V ∪ B_{n−1}, in the sense of GR:132, have the same T_ij(mΔt) for m ≤ n, and so the same set of compatible emergent Hamiltonians. This is App. B, Lemma B.2(c) and the proof at GR:901.

H-BD adds N3: a fixed (t-independent) one-layer B with T = T^{(B)} + O(t/τ_BD) for all t ≪ τ_BD. N3 is what the "Under H-BD" clauses state. Whether any derivation consumes N3 rather than N1–N2 is the elimination question, and r5's Q4 traced it.

**Consumer sites at the pin** (`git grep` for `H-BD` and `τ_BD` in papers/ and book/, 2026-11-30T08:30Z):

| Site | Content |
|---|---|
| GR:116–126 | (b) and H-BD |
| GR:130 | The 10^-32 figure; the one-layer law |
| GR:132, :134, :138 | The H-BD clauses of the corollary |
| GR:144 | Step 4 |
| GR:589 | "at leading order under H-BD [...] only C_V and C_B enter, these two finite by holographic entropy bounds". The holographic clause belongs to E3-VOL. |
| GR:679 | "Steps 2–3 [...] are a consistency check that part (b) does not use" |
| Sub:56, :62, :262, :268(ii) and its transfer clause | Substratum consumers |
| Meth:353 | Methodology consumer |
| ch02:46, :144; ch03:220; ch07:46; ch18:170; appendix-b:169, :177–185, :192, :194, :210 | Book consumers |
| FULL.md :678, :776, :1083, :1913, :4905, :5850, :5858, :5860, :5864, :5866, :5873, :5875, :5891 | Book mirror |

The `.tex` and `.pdf` derivatives carry the same text. Since r5's pin (`e2e2a623`), the H-BD lines of GR §3.2 are unchanged (GR:105–145 identical). GR:589 changed, and the Substratum line numbers moved; the sites above are at the current pin. Sub:268(ii) already carries the cone alternative: "without H-BD, the law after n update steps uses exactly the visible data and the hidden sites within n steps of them".

**#1244 item 3 (c.6817631738) and the posit record (c.6818164393).**
- Item 3 confirmed that step (ii) "infers small influence from small motion". Its counterexample C0 = (v⊕b, b⊕d, d) gives "T(2) = ½J; the clamps give I or X". There are counterexamples under 5 of 7 readings of τ_B, and none under R5 (D→B influence) or R6.
- Item 3's recovery offered two forms: H-BD (posited), and the "Exact causal-cone form, on Main's premises".
- The posit record made H-BD "a named, **posited** hypothesis for the conditional gravity results", "not derived from OI", with τ_BD unfixed.
- The record authorized the §A.29 check, which became P3. P3's verdict was: "Posited with τ_BD ~ 1/H: ad hoc. With τ_BD left open: a conditional placeholder for rules outside the selected model."

## 5. Planning record: state and conflicts

- **C-P1. The planning-status block lags the authorization.** The #1245 block still reads "Readiness: blocked: owner decision". Its Authorization entry quotes the 2026-11-12 authorization and the selection "without authorizing execution yet" (#1169 c.7184626125). The 2026-11-30 owner authorization (c.7272956920) is recorded only as a comment. Under §A.45 rule 3, maintenance may record an existing owner decision. This unit makes no GitHub write and reports the lag.
- **C-P2. The Issue body's statement of H-BD is stale against its source.** The Question section and #1244 c.6818164393 state H-BD as "D's update permutes C_D, and [...] at most τ_S/τ_BD". P3's corrections and GR:122 state the fraction as Δt/τ_BD per step and drop the permutation clause, because bijectivity suffices. Under §A.45 rule 1 the source governs. This unit uses GR:122.
- **C-P3. No Goal link in the block.** The block predates §A.47's adoption for this Issue. Under §A.47 item 1, a Goal link is added to an existing block only by the owner. The plan carries its own Goal link.
- **C-P4. The routes and the earlier proposal.**
  - The brief names routes 1–3. The body lists five, and r5 closed routes 1–5 as stated in section 2.
  - REPORT-r5 sec. 6 proposed an exhaustive enumeration. The present authorization excludes computational experiments, so it is not part of this unit.
- **C-P5. Pin wording.** No conflict. The brief's `bfb66ac3` is origin/main; the local checkout is older and was not used.

## 6. Internal novelty search (§A.19)

- **Time.** 2026-11-30T08:30:36Z – 08:39:46Z (UTC).
- **Scope.** `git grep` over `papers/`, `book/`, `verification/` (including `lean/`, `lean-mathlib/` and all programme and audit records) and `tools/` at `bfb66ac3`. Also #1245 (body and 15 comments), #1244 c.6817631738 and c.6818164393, and PR #1564's six comments.
- **Not searched.** Other Issues and PRs, unlanded branches, and session material. P3's full check is not in the repository, as r5 records.

**Patterns and file counts (case-insensitive, extended regex):**

| Pattern | Files |
|---|---|
| `H-BD` | 77 |
| `tau_\{BD\}\|τ_BD\|tau_BD` | 32 |
| `one-layer` | 12 |
| `collar` | 7 |
| `cone form` | 19 |
| `Lieb.Robinson` | 6 |
| `light.cone\|lightcone` | 51 |
| `thin boundary\|thin-boundary\|thin layer\|thin-layer` | 9 |
| `boundary-only` | 38 |
| `influence bound\|influence time` | 36 |
| `passive-majority\|inert` | 151 |
| `deep sector\|deep-sector` | 125 |
| `Page curve\|area law\|area-law` | 120 |
| `typicality` | 92 |
| `quantum cellular automat\|QCA\|reversible cellular automat\|block-partition` | 17 |
| `coset` | 90 |
| `support size\|rank deficit\|law-level\|distributional` | 47; each hit inspected was in an unrelated sense ("law-level equivalence" at Main:62, observer-selection laws, BH-02 support conservation), and none concerns a boundary or one-layer law |

**Findings relevant to novelty:**
- **NS1. The cone form is prior corpus.** Sources: GR (a), App. B, Main §3.3, RegionTower.lean (kernel) and #1244 item 3's "exact causal-cone form". The `one-layer`, `collar` and `thin-layer` hits are all in GR, the book mirrors, the landed round, P3-EVIDENCE.md and a1exit snapshot records quoting them.
- **NS2. The pointwise linear dichotomy is prior corpus.** Sources: GR:128 and P3(b). P3(b) adds "at every B thickness and for every power φ^N", in preserved text only, with no derivation on `main`.
- **NS3. No T-level (law-level) comparison was found between the visible law and any one-layer law beyond the C0 example.** By T-level is meant a bound on the distance between the visible transition law and a law generated by an arbitrary map of C_V × C_B.
  - R2(c) and R2(d) bound T against a hidden-independent deterministic law under H-BD. That is the direction from H-BD to a law-level bound, not an obstruction.
  - GR:128 is fiberwise.
  - #1244's C0 is a single example against clamp laws.
- **NS4. The technique "a linear map with a uniform hidden input yields a uniform law on a coset of the image" is prior corpus.** It appears as BH-01 C4 (`bh01_access_v1/REPORT.md`:125–130, for GF(2)), which is "exploratory research, unreviewed for adoption". It is cited here as technique provenance only, not as support.
- **NS4a. A support-size counting argument also occurs in the corpus, in a different context.** BH-02 C2 (`bh02_scramble_v1/REPORT.md`:15) states that support size is conserved under permutations. It is technique provenance only.
- **NS5. The consumer-level replacement statements exist on `main` only as follows:**
  - the r5 Q4 table, at trace level;
  - the cone clauses already present at Sub:268(ii), GR:589 and GR:132.

  No record writes a replacement statement for each H-BD clause together with the consumers of that statement.
- **NS6. Measure-form H-BD (L10) is an open lemma.** It is recorded at `a1-remainder-20261119/REMAINDER.md` rows C4 and L10. It is outside this unit (O4).
- **NS7. Neither Lieb–Robinson nor QCA material occurs in the corpus outside the landed round's background citations.** The UNIV-1 RESULT hit and the SC34 track concern other questions.

## 7. External literature (bibliographic records only)

Records were found by web search on 2026-11-30. Only bibliographic records, abstracts and citing summaries were read; no full text was read. Each source is used only for the statement named.

| Source | Statement used | Relevance |
|---|---|---|
| E. H. Lieb, D. W. Robinson, "The finite group velocity of quantum spin systems", Commun. Math. Phys. 28, 251–257 (1972), doi:10.1007/BF01645779 [O] | For finite-range quantum spin interactions, information propagates with a finite (system-dependent) group velocity | A Hamiltonian light cone is approximate. The substratum's discrete update has an exact cone (Main §3.3). Neither bounds influence inside the cone. |
| B. Schumacher, R. F. Werner, "Reversible quantum cellular automata", arXiv:quant-ph/0405174 (2004) [O] | QCA are defined with translation-commuting steps and strictly finite propagation speed; the inverse of a nearest-neighbour QCA is nearest-neighbour, unlike the classical case | Strict cones in reversible local dynamics. The classical inverse neighbourhood can be larger, so the plan's cone statements are forward-time only. |
| P. Arrighi, V. Nesme, R. Werner, "Unitarity plus causality implies localizability", arXiv:0711.3975 [O] | A unitary that propagates information at most one graph edge per step is a finite-depth circuit of local unitaries | Causality is exactly a cone constraint. Nothing in it bounds in-cone coupling strength. |
| G. A. Hedlund, "Endomorphisms and automorphisms of the shift dynamical system", Math. Systems Theory 3, 320–375 (1969), doi:10.1007/BF01691062 [O] | Continuous shift-commuting maps are sliding block codes (Curtis–Hedlund–Lyndon) | Translation-covariant local rules (ledger (xi)) are cellular automata. Context only. |
| T. Toffoli, N. Margolus, "Invertible cellular automata: a review", Physica D 45, 229–253 (1990), doi:10.1016/0167-2789(90)90185-R; J. Kari, "Theory of cellular automata: a survey", Theor. Comput. Sci. 334, 3–33 (2005), doi:10.1016/j.tcs.2004.11.021 [O] | Reviews of invertible (reversible) CA | Background for reversible local updates. No statement used. |
| J. Kahn, G. Kalai, N. Linial, "The influence of variables on Boolean functions", Proc. 29th FOCS, 68–80 (1988) [O] | Some variable has influence ≥ c·Var(f)·(log n)/n | H-BD's fraction is an influence-type quantity. Vocabulary only; not used in any proof. |
| S. Popescu, A. J. Short, A. Winter, Nature Phys. 2, 754–758 (2006), doi:10.1038/nphys444; S. Goldstein, J. L. Lebowitz, R. Tumulka, N. Zanghì, "Canonical typicality", PRL 96, 050403 (2006) (via citing records) [O] | Typicality: for most global pure states, a small subsystem's reduced state is close to canonical | Typicality concerns states. H-BD is a property of the rule (E9), so not used. |
| J. Eisert, M. Cramer, M. B. Plenio, Rev. Mod. Phys. 82, 277–306 (2010), arXiv:0808.3773 [O] | Area laws for the entanglement entropy of lattice ground states | Bears on E3-VOL, which is deferred. Not used. |
| D. N. Page, PRL 71, 1291 (1993), gr-qc/9305007; PRL 71, 3743 (1993), hep-th/9306083 [O] | Average subsystem entropy; information in black-hole radiation (Page time) | Not relevant to influence bounds. Not used. |
| A. G. Cohen, D. B. Kaplan, A. E. Nelson, PRL 82, 4971 (1999), hep-th/9803132 [O] | UV/IR relation for effective field theory in a box | Bears on E3-VOL, which is deferred. Not used. |

**Literature conclusion.** The standard locality results (Lieb–Robinson, strict QCA and CA cones) give exactly the cone form, as r5's E1 states. No source was found that derives a bound on in-cone influence from locality, reversibility or translation covariance. That is consistent with r5's Q1 and Q2. This is a bibliographic finding and not a search result over full texts.

## 8. Off-`main` references in this file (§A.42 item 8)

- #1245 comments, #1244 c.6817631738 and c.6818164393, and the PR #1564 review comments: **provenance** for this review's account of the record. The statements this unit would rely on are on `main` in REPORT-r5.md, P3-EVIDENCE.md and GR.
- c.7272956920: **support** for the authorization statement in section 0, through the verbatim quotation with author and time given there.
- The external sources [O] are cited for the named statements only. No proof in the plan rests on them.
