# OI-POSTQM-1060: which Bell correlations native records reach (unit plan)

Goal link (§A.47): lane 5 (#1060, BELL-SEL and BELL-QSET, under #868; #914 row 16). The unit
decides whether the kick-setting native class's reachable CHSH set lies within 2, within 2√2 or
beyond, and which condition separates them, serving both candidates the owner named (#914
comment 7478182045, `amaybaum`, 2026-12-07T09:49:51Z): "We should investigate both possibilities
without presupposing that quantum mechanics is universally valid." Planning: #914 comment 7461487579;
method: comments 7465078572 and 7465392532. Authorization: not authorized. Base `D`: REACH-NS head
`ee047804ce06b0d1c6e333831aabd5943fbc0291`; branch `research/postqm-1060-20261207`; records
`verification/programmes/oi-qm/bell/postqm-1060-20261207/`.
#1060's readiness is `blocked: O-K2` (#868: joint-test validity and composition). Stage 1
needs no O-K2 definition; T4 and claims about performable Bell tests do. Whether stage 1 may run
is put to the owner.

## 1. Setting and named conditions

Ledger form (xiii), `(p_i, c_i) ↦ (c_i, F_i(c) − p_i)`, on a finite graph with a finite abelian site
group; initial laws are Main Lemma 3's canonical (uniform) measure on arranged sets, conditioned on
pre-setting native heralds; kick settings unless stated; complete detection; (xiv). Conditions, property first:

- **NS-obs**: the observer's records do not reveal the remote setting (complete readout marginals).
- **NS-hist**: the same in every cell of the complete non-wing native history (REACH-NS).
- **ROB**: no-signalling survives finite preparation precision (every nearby law on the support).
- **A5**: the update is additive (Main's named conditional assumption).
- **CONE**: each readout lies outside the other wing's graph cone (Main §3.3 (iii)).

## 2. Exploratory probe (run; not a verdict input)

- P1. NLREACH's W re-derived from the update on the Z_4 triangle: herald-selected states
  `v = g(u) + 1`; CHSH 3 and 4, every readout marginal no-signalling. CONE fails (A's rule reads B):
  each of the four point masses signals with total variation 1. A5 fails; the
  site-dependent rule meets neither (x) nor (xi)'s translation clause.
- P2. On W's support only the uniform law is no-signalling. Bias 1/100 on two
  states: CHSH 76/25 or 4 (first or second kick pair), each with signalling 1/50.
  The identity sig((1 − ε)μ + εδ_s) = ε·sig(δ_s) holds at every support state. W's values fail ROB; a record of A's pre-setting value signals (NLREACH §5).
- P3 (classical control). The triangle without wing-to-wing reads: max CHSH under no-signalling
  over all 65536 kick pairs is 2.
- P4. Additive remote shifts on a uniform pad, `y_A = u + p(b)`, `y_B = u + q(a)` on Z_n, all shifts
  and outcome functions: max |S| = 2 for n = 2, …, 6, though the remote setting moves A's readout.

Reading: a coset pad law, or ROB, keeps |S| ≤ 2; nothing found separates ≤ 2√2 from > 2√2
(NLREACH's graph laws give 14/5, 3 and 10/3).

## 3. Targets (Lean first; a kernel witness per direction)

- **T1 (robust no-signalling is locality).** For a finite deterministic setting-response model on a
  support Σ, under (xiv): no-signalling on a relative neighbourhood of a law in the simplex on Σ iff
  every state of Σ has a local table; then |S| ≤ 2 for every law on Σ. Known (Valentini 2002; Wood
  and Spekkens 2015); OI content: whether ledger item (iv) makes the canonical measure the
  fine-tuned law. Witnesses `rob_imp_local` (⇒; linearity and P-3),
  `local_imp_ns_all` (⇐); sharp companion `admixture_sig`.
- **T2 (pad transfer).** Additive response to kicks, law uniform on a coset: NS-obs iff Bell-local,
  at any graph distance. The ⇒ direction is NPREP's `weighted_local_model` and
  `coset_chsh_le_two`, the herald form `herald_chsh_le_two`; new here only the A5 composition in one
  kernel theorem: single-value heralds under NS-obs, any herald set under NS-hist. Several-value
  heralds under NS-obs alone: T2-H.
- **T2-H (several-value heralds; exact probe).** Under A5 (additive, translation-invariant rule)
  with NS-obs only, does a several-value herald realize natively a non-coset pad law with |S| > 2?
  Abstractly, uniform laws on bijection graphs with additive shifts reach 4 (Z_4, g = (0,1,3,2))
  and 18/5 (Z_5); over Z_2 and Z_3 every bijection is affine, so NPREP's enumerations cannot find one. Search
  space, fixed before running: site groups Z_4 and Z_5, every such rule
  and herald set on NPREP's graphs. Rule: realized iff some herald-conditioned law there has NS-obs,
  non-coset support and |S| > 2, in exact rational arithmetic. Result type: exhaustive finite
  computation; under 15 minutes, outputs under 5 MB. If realized, T2's corollary is exactly
  single-value heralds or NS-hist and (b0) for A5 does not extend to NS-obs alone; otherwise the
  negative covers this space only.
- **T3 (ledger realization; stage 2).** Whether a law with NS-obs and |S| > 2√2 exists for a rule
  meeting (x), (xi) and (xiii) on a finite cubic representative. Exact 2√2 is not a
  target (rational correlators; NLREACH N4).
- **T4 (Tsirelson candidates; stage 2).** Fixed now, each stated physically:
  macroscopic locality of coarse-grained native records (Navascués and Wunderlich 2010; implies
  CHSH ≤ 2√2); information causality (Pawłowski et al. 2009; recovers 2√2 for CHSH); causal
  locality of the reduced observer-level process (Main ref. [24]). Does native dynamics imply each? W realizes the
  Popescu–Rohrlich box (1994), violating the first two.

## 4. Decision rule (preregistered; verdict text generated from measurements)

R(P): the reachable |S| set under conditions P, at kernel level.

- **(a) BEYOND-Q** if some P containing NS-obs, the canonical measure and a rule meeting
  (x), (xi) and (xiii) has sup R(P) > 2√2 (T1 excludes ROB). Template:
  "Under [P], native law [id] reaches |S| = [v] > 2√2 (kernel: [ids]); no-signalling holds at the
  canonical measure only; signature: signalling ε under admixture ε, and for an observer holding
  [record]." Confronted first with Bell tests (§A.24): none reports CHSH significantly above
  2√2, so covering them is a miss; undetermined coverage prints (c).
- **(b) QBOUND** if a T4 condition C follows from native premises and
  sup R(P ∪ C) ≤ 2√2 with a value above 2 attained. Template: "[C] follows from [premises]
  (kernel: [ids]); under it |S| ≤ 2√2, and [id] attains [v] > 2."
- **(b0) BELL-LOCAL** if every P containing ROB, or A5 with kicks and NS-hist, gives sup R(P) ≤ 2. Template:
  "Under [P], every native law is Bell-local (kernel: [ids]); a value above 2 requires [failed
  condition]." For A5 it agrees with Main §3.3 (option (a)'s update is not linear); for ROB,
  option (a)'s no-signalling holds only at a fine-tuned law. Recorded as a finding.
- **(c) OPEN** otherwise. Template: "Within [P] the reachable set is [R]; no native condition
  selecting 2√2 was derived; candidate [C] would add [property], judged under §A.29."

The (b0) verdicts for ROB (Valentini 2002; Wood–Spekkens 2015) and for A5 with NS-hist (NPREP)
are predictable from known results, reported as compositions, not discoveries; stage 1's
open content is T2-H and the A5 composition. Verdicts print only over green controls; each
carries its P.

## 5. Controls and countercontrols

K1 classical control ≤ 2. K2 W fails CONE, ROB, A5, (x) and (xi); NPREP's one-time-pad law fails
NS-hist. K3 W at CHSH 3 and 4. K4 admixture identity at
every support state. K5 P-3 (256 tables, 16 local). K6 T2's local model reproduces each P4 box
exactly. Each kernel theorem's hypotheses have a named instance.

## 6. Stops and resources

Hard Lean stop at 450 new lines: work stops, the strongest proved statement kept and the gap
named; continuing needs a recorded owner decision. Stage 1 is T1, T2, T2-H and K1–K6. Stage 2 (T3, T4) is a separate unit needing its own owner
approval. Lean reuses an existing Mathlib build. Scripts under 15 minutes, records under 5 MB, one sparse worktree, no garbage
collection. One writer, one independent non-author result review.
No posit, Main, manuscript, registry or CI change; no merge.

## 7. References off `main` (§A.42 item 8)

| reference | claim | classification |
|---|---|---|
| NLREACH `bc9caaa4`: W, `pointMass_ns_iff`, graph-law values | P1, K3, T1, §2 | support off `main`; T1 restates P-3 with proof; the branch descends from it, landing no earlier |
| REACH-NS `ee047804` (base `D`): T-RP, NS-hist | NS-hist | support off `main`, as above; post-stop items accepted (#1060 c.7477822539), not used |
| NPREP `6dbe6c5b`: `fibre_coset`, `weighted_local_model`, `coset_chsh_le_two`, `herald_chsh_le_two`, one-time-pad law | T2, K2 | support off `main`, as above |
| `chsh_pointwise`, Main §3.3, Lemma 3 | T1, CONE, measure | support on `main` |
| Issue comments | direction, authorization | provenance |

## 8. Corpus search on `main` (§A.19)

Main §3.3 (PR behaviour, Bell ceiling, corollary, options (a) and (b)), Lemma 3, ref. [24]; Substratum (E-inputs: Bell violations attaining 2√2; Bell/Tsirelson
test); the Computation paper's model hypothesis; BELL-QSET in #1060 (#1291 provenance). No result on
`main` bounds native correlations by 2√2.

## 9. Risks

- Likeliest wrong assumption: that exact no-signalling at the canonical measure, rather than ROB,
  is the physical standard. Both are stated; neither chosen.
- Literature: Tsirelson (1980); Fine (1982); Navascués, Pironio and Acín (2007).
