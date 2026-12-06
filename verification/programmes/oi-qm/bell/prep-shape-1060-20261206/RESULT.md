# PREP-SHAPE-1060: result

Unit plan: `PLAN.md` in this directory, the plan text of comment 7461950673 on #1060 (its
preamble and footer omitted; `amaybaum`, 2026-12-06T17:50:22Z). Execution authorized by owner
decision on #1060, comment 7461986926 (`amaybaum`, 2026-12-06T17:52:53Z), quoted: "Run the plan as posted on #1060: paper
classification, one short Lean lemma on a research branch, one independent review; no merge, no
premise change." Base `main` at `2f8544bbd283031068d58b85402967915ad7ea9e`; branch
`research/prep-shape-1060-20261206`. No premise, posit-ledger entry or manuscript is changed.

Goal link (§A.47): #1060 (BELL-SEL sub-question 2, BELL-QSET) and #868 (C-1). The unit decides
the shape of the closure of OI's preparable response-table laws for a Bell pair, or names the
missing specification.

## 1. Verdict

**UNDECIDED, for deterministic measurement-independent completions.** The corpus does not define
𝒫_R. Under the hypotheses of Main §3.3, Corollary (Bell–lattice obstruction), it bounds every
completion by |S| ≤ 2 (P-5) without fixing 𝒫_R; outside them no pair update or preparer is specified for preparation-indexed adjacency or for the
boundary-mode proposal, and the gluing theorem's clause (4) is inadmissible as a T2 family (built
from supplied quantum states and instruments). The gap is the specification of OI preparations.

How the rule applies (plan §6), from the results below:

- CURVED requires an admissible family with a curved closure. None is identified: every family
  the corpus specifies either has a polytope closed convex hull (§4, P-1, P-2) or has unspecified
  procedure maps.
- POLYHEDRAL requires every admissible family to have a polytope closure. Not shown: R1 closures
  over growing regions, and R2 or R3 families on an infinite carrier, can be curved for suitable
  procedure menus, and the corpus fixes no menu (P-4).
- UNDECIDED: the corpus does not define 𝒫_R. Met.

Partial results carried with the verdict (layers in §4):

- Under H-PREP, and for R2 and R3 families acting on a finite carrier with the fixed prior, the
  prepared law set and its correlation image are polytopes, never Q, for deterministic
  measurement-independent completions; a continuous procedure parameter does not change this.
- For OI procedure families (substratum maps on the fixed prior, with mixing), a curved closed
  convex hull requires an unbounded carrier, on which Main fixes no prior and no procedure set;
  freely chosen distributions on a finite carrier can be curved (C3) and are not admissible.
- For deterministic measurement-independent completions, the point mass of a setting-dependent
  table is signalling, so no set of no-signalling laws contains it; if the affine span of a
  no-signalling family contains the point mass of every table in its support, those tables are
  local and its correlations lie in L. This is the response-table form of diagnostic (S) of
  `prepared-pair-source.md` §5; a candidate must violate it, and which restricted preparation
  family OI makes available remains unspecified.
- Any family reaching CHSH value S carries p_dep ≥ (S − 2)/2 (kernel-checked), so √2 − 1 at the
  Tsirelson point; for every budget c > 0 the budget-c set contains no-signalling points outside
  Q, so a dependence budget alone does not select Q.

No candidate joint-system mechanism results. The owner lane criterion ("Identify a physically
justified joint-system mechanism beyond classical shared information") is not met by any
mechanism the corpus specifies (§5).

## 2. Controls (plan §7 step 1, §4)

`comp/controls.py`, exact arithmetic in Q(√2) (rationals plus an exact sign test), exhaustive over
the 256 deterministic response tables of the CHSH scenario. Output `comp/controls.out`; exit
status 0; every line PASS.

| Control | Content | Layer | Status |
|---|---|---|---|
| C1 | every local table has \|s\| ≤ 2, so p_dep = 0 gives CHSH ≤ 2 | exhaustive finite computation; kernel (§3) | PASS |
| L-a pointwise | \|s(t)\| ≤ 2 + 2·[t dependent] for all 256 tables | exhaustive finite computation; kernel (§3) | PASS |
| C4 | a dependent table reaches \|s\| = 4 | exhaustive; kernel (`chsh_tight_dep`) | PASS |
| C2, L-c | each of the 8 PR boxes is the uniform law on two one-way tables (only the second wing reads the remote setting), no-signalling with uniform marginals: option (a) class | exact | PASS |
| L-b witness | the Tsirelson box (E = ±1/√2) equals (1 − w)·local + w·PR as a law on tables, w = (S − 2)/2 = √2 − 1, local part a uniform law on 8 local tables with CHSH 2 | exact in Q(√2) | PASS |
| L-b budget (minimality from L-a) | L-a gives p_dep ≥ √2 − 1 at the Tsirelson box; the decomposition attains it | exact | PASS |
| Rigidity witness | shared-sign mixture: no-signalling, E00 = E01 = E10 = 1, E11 = 1 − 2p, CHSH = 2 + 2p = 2 + 2 p_dep, for p = 1/4, √2 − 1, 1 | exact | PASS |
| CC1–CC3 | countercontrols: without the dependence term the bound fails on some table; a PR weight 1/2 does not reproduce the Tsirelson box; a signalling table is caught by the no-signalling test | exact | PASS (each comes out as required) |
| C3 | the SIC remark of Main §3.4 (a convex subset of a simplex need not be a polytope) | not recomputed; no result below derives polyhedrality from carrier finiteness alone (P-1 uses finiteness of the procedure set) | preserved |

Scope of the exact layer. The L-b statement for all no-signalling boxes (the decomposition into a
local part and an (S − 2)/2 share of one PR box) rests on the polytope description of the
no-signalling set in the CHSH scenario (Barrett, Linden, Massar, Pironio, Popescu, Roberts,
PRA 71, 022101 (2005)), cited and not re-checked; only the Tsirelson instance is computed. That
the rigidity boxes with p > 0 lie outside Q uses the Tsirelson–Landau–Masanes characterization of
CHSH-scenario quantum correlators (Landau, Found. Phys. 18, 449 (1988); Masanes,
quant-ph/0309137), cited and not re-checked: with E00 = E01 = E10 = 1 it forces E11 = 1.

Literature attributions (plan §3), checked at the level of the published abstracts:

- Pironio, PRA 68, 062102 (2003), arXiv quant-ph/0304176: the violation of a Bell inequality is a
  lower bound on the average communication needed to reproduce the correlations; for the maximal
  CHSH violation √2 − 1 bits are necessary and sufficient. L-a is the response-table form of this
  bound, with the weight of setting-dependent tables in place of average communication.
- Hall, PRA 82, 062117 (2010), arXiv 1006.3680: measures signalling by the change of an
  underlying marginal probability under a distant setting change, a supremum-type measure, not a
  weight; it is not the L-a quantity.

## 3. Lean (plan §7 step 2)

`lean/PdepBound.lean`, namespace `OIBridge.PrepShape1060`, 152 lines, Mathlib only.

- `chsh_le_two_add_two_pdep`: for a finite set of response tables, responses in [−1, 1], a law p
  (nonnegative, total 1) used for every setting pair, |E00 + E01 + E10 − E11| ≤ 2 + 2·p_dep, with
  p_dep the weight of the tables in which some response depends on the remote setting.
- `chsh_le_two_of_pdep_zero` (control C1) and `chsh_tight_dep` (control C4).
- `chsh_pointwise` is the statement and proof of `OIBridge.Compose868.chsh_pointwise`
  (`verification/programmes/oi-qm/reconstruction/compose-868-20261206/lean/ClassicalComposition.lean`),
  restated because that module is not a target of the `lean-mathlib` package and imports modules
  this check does not build.

Checked with `lake env lean` from `verification/lean-mathlib` (toolchain v4.33.0): no errors, no
warnings, no `sorry`. `#print axioms` for the three theorems: `propext`, `Classical.choice`,
`Quot.sound`. Continuous integration does not check this file.

## 4. T2 under R1–R3 (plan §7 step 3, paper)

Notation as in the plan: T the 256 response tables (Main §3.3, Corollary (2): Ω is the table of
the four responses, finite for a site set of any cardinality), 𝒫 ⊆ Δ(T), correlation image the
linear image of 𝒫. A procedure is substratum dynamics on the prior followed by the response read,
so for a fixed initial ontic state it yields one table: a map f from the carrier X to T. R3 is
read as a bound on the carrier X on which procedures act; a bound on |Ω| with Ω the table holds
automatically (|T| = 256).

**P-1 (finite carrier).** Let X be finite with fixed prior μ. The laws f_*μ, f : X → T, are at most
|T|^|X| in number. The prepared set is this finite set or, with external mixing, its convex hull:
a polytope in either case, however the procedures are parameterized, a continuous parameter
included. Layer: paper, elementary. Applies to every R2 and R3 family on a finite carrier, and to
each 𝒫_R of R1 (with its finitely many procedures, as R1 states).

**P-2 (product preparations, R2).** With wing carriers X_A, X_B, polytope wing sets P_A, P_B with
vertices v_i, w_j, and any joint response map π : X_A × X_B → T, each μ_A ⊗ μ_B equals
Σ α_i β_j v_i ⊗ w_j, so conv{π_*(μ_A ⊗ μ_B)} = conv{π_*(v_i ⊗ w_j)}: a polytope. Layer: paper.
Setting dependence enters through π, not through the preparation; product preparation constrains
the shape, not the dependence. Without shared mixing the product-law set is the bilinear image of
P_A × P_B: it lies in this polytope and need not be convex. Shapes in P-4 and §1 are those of the
closed convex hull (mixing as in H-PREP).

**P-3 (point masses and no-signalling).** For a deterministic table t, the point-mass law δ_t is
no-signalling exactly when t is local (`comp/point_masses.py`: all 256 tables; 16 no-signalling
point masses; output `comp/point_masses.out`, exit 0). Hence a set 𝒫̄ ⊆ NS contains no δ_t with t
dependent. If the affine span of 𝒫 contains δ_t for every t in the supports of its elements (for
instance 𝒫̄ = Δ(T′); the no-signalling equalities are affine), every such t is local, p_dep = 0 on
𝒫̄, and the correlation image lies in L (C1). Layer: exhaustive finite computation plus paper.
This is the response-table form of the preparation-span diagnostic of
`verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/prepared-pair-source.md` §5, which
works at the level of complete histories and the affine span of the available laws; there,
condition (S) is recorded as not supplied for OI.

**P-4 (where curvature can occur).** By P-1 and P-2 a curved closed convex hull of an admissible family
needs an unbounded carrier: the closure of ∪_R 𝒫_R over growing regions (R1), or R2 or R3 procedures acting on an
infinite carrier. Both shapes occur in general for increasing unions of polytopes; which occurs is
fixed by the procedure menu on each region. Main fixes the prior for a finite representative
(§1.2, Remark on the measure as a realization datum; Remark on status: no construction for an
infinite S) and in Corollary (2) admits a law on an infinite site set without specifying which
procedures act on a region. The limiting family is therefore not fixed by OI's premises: open.

**P-5 (reference graph).** Under the Corollary's hypotheses (nearest-neighbour reference update,
setting and readout regions as stated, finite regions), every deterministic completion satisfying
(iv) has |S| ≤ 2 (Main §3.3, Corollary (2); paper). Every admissible family meeting those
hypotheses, polyhedral or curved, is therefore not a candidate.

**P-6 (budget is not a selector).** For every c ∈ (0, 1], the budget-c set contains the
no-signalling box (1, 1, 1, 1 − 2c) at p_dep = c (exact at c = 1/4, √2 − 1, 1, §2; for general c the law is affine in c, paper), which lies outside Q for c > 0
(literature, §2). With L-b, the least budget containing Q is √2 − 1, and Q is not of the form
"budget-c set ∩ NS" for any c. Layer: exact plus cited literature.

T2 items (a)–(c) are reported only for a curved family; none is identified.

## 5. Mechanism classification

Criteria (plan §7 step 3): (i) beyond classical shared information, (ii) curved closure under
R1–R3, (iii) p_dep excess over (S − 2)/2 and no-signalling membership.

| Mechanism | (i) | (ii) | (iii) |
|---|---|---|---|
| Preparation-indexed adjacency (Main §3.3 option (a); SM §3.1 state-dependent G(x)) | in kind: responses read the remote setting, p_dep > 0, which shared information alone cannot give (C1). Physical support: proposed; the pair update and preparer are not specified (`prepared-pair-source.md`; Main §3.3, H-Bell) | not classifiable: no procedure maps. With a finite menu of adjacency choices per region, each 𝒫_R is a polytope (P-1); a candidate would further need the clause of P-3, which the corpus does not state | lower bound (S − 2)/2 (kernel); excess undetermined; no-signalling not supplied (balance equations of `prepared-pair-source.md` §4) |
| Gluing theorem clause (4), joint branch register (Main §3.4) | classified under (i) only, as a representation control: the joint register applies supplied I_a ⊗ I_b to a supplied state, and the induced per-setting laws reproduce the quantum law to the theorem's accuracy. Representation by construction, not derivation; its dependence is carried by supplied quantum data | not assessed: inadmissible family (plan §5) | any deterministic measurement-independent completion of its laws with S > 2 has p_dep ≥ (S − 2)/2 (L-a) |
| Boundary-mode proposal (#868; book §18.4; `pair-operation-source.md`) | undetermined: the accepted source assessment finds no concrete pair update or preparer and no executing interface change | not classifiable | not classifiable |

The representation control shows that the class of deterministic measurement-independent
completions with setting-dependent responses does not itself exclude quantum points (L-b, L-c,
clause (4)); a selection of Q would have to come from which laws the preparations generate.

## 6. Support levels and open items

- H-PREP (introduced, used in the Remark and, for R1, in P-1): mathematical,
  consistent; physical, introduced, not stated in Main; empirical, none.
- The P-3 clause (preparations that can neither concentrate on nor approximate the dependent
  tables they use): mathematical, implied by no-signalling of every prepared law (P-3), necessary in its
  span form (S) for a family to leave L; physical, the restriction it describes is not specified
  for OI (`prepared-pair-source.md` §5: (S) not supplied); it has the form of an uncontrollability restriction on preparations, and
  its source, if any, is open; empirical, none. It is recorded as a necessary condition, not as a
  premise.
- Operational no-signalling of every prepared law: an observation-level requirement (Main §3.3
  option (a)), used in P-3.
- Open: the specification of 𝒫_R for any preparation outside the Corollary's hypotheses; whether
  any such specification yields a curved closure reaching Q outside L inside NS; whether OI's
  premises fix a limiting family on an infinite carrier.

Classification under §A.31: P-1 ELABORATING (answers plan §10's risk for finite carriers: a
continuous parameter does not produce curvature there); P-3 CONFIRMING (table-level form of the span
diagnostic); P-2, P-5, P-6 and the controls CONFIRMING. Assumption-watch marker:
preparation completeness, whether a given response table can be prepared with certainty or
approximated; it decides P-3 and is unstated for OI.

## 7. Scope limits

CHSH scenario, response-table laws, deterministic measurement-independent completions only. No
joint state space or joint test (H-K2 not engaged). No claim that OI realizes any setting
dependence physically. P-3 and P-5 exclude Bell violation only for the classes stated; they are
not a no-go for every observer-level extension or preparation rule.

## 8. Reproduction

From the branch head, in `verification/programmes/oi-qm/bell/prep-shape-1060-20261206/comp`:

```
python3 -I controls.py        # output byte-identical to controls.out, exit 0
python3 -I point_masses.py    # output byte-identical to point_masses.out, exit 0
```

From `verification/lean-mathlib` (after `lake exe cache get`):

```
lake env lean ../programmes/oi-qm/bell/prep-shape-1060-20261206/lean/PdepBound.lean
```

Expected: no output, exit 0.

References off `main` (§A.42 item 8): #1060 comments 7461950673 and 7461986926, and the other
Issue comments named in `PLAN.md`, are provenance; the plan text and the authorization are quoted
here. Every file this record uses as support is on `main` at the base commit or in this directory.
