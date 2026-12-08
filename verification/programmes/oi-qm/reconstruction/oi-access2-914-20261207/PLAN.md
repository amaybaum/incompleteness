# Unit plan OI-ACCESS-2: readiness laws and operational nonclassicality (#914)

Planning only, under the owner direction of 2026-12-07 (`amaybaum`, #914 comment 7484392683, section 6: "Approve planning a successor"), the owner decisions on this plan (`amaybaum`, #914 comment 7484828933, 2026-12-07T14:17:03Z) and the owner direction on the posted plan (`amaybaum`, #914 comment 7485020492, 2026-12-07T14:23:50Z). Successor to OI-ACCESS (record on branch `research/oi-access-914-20261207` at `f79a5d40`, results at #914 comment 7484141376). No manuscript, posit-ledger, census or `AGENTS.md` change; no premise is adopted.

## 1. Goal link (§A.47)

Serves #914 (OI ↔ QM). The work decides, in the owner's order: (T1, highest) whether a physically justified readiness law, with native dynamics, yields an accessible fragment that is not simplex-embeddable; (T2, high) whether class C's exclusion and joint-access pattern is a theorem for every register size, for the cell-permutation family; whether it holds for every count-preserving bijection is left open beyond the scope check of §4; (T3, supporting) the label of the class C instance M = 3, k = 2. A classical outcome and a nonclassical outcome count equally. Reproducing incompatibility inside a classical system does not establish quantum behaviour, and no verdict here says that it does.

**Candidate direction (not a target of this unit).** The owner records a candidate for later work (#914 comment 7485020492): whether one independently justified restriction on available information and preparations explains both BORN-NAT's record-mixing finding and the observation of §3.3 that requiring native preparation descent excludes preparation contextuality. It is not an implication between the two units' theorems, and no verdict here tests it. To allow a later comparison, the record states for each `nonclassical` instance the restriction under which it arose: its readiness law and its preparation provenance.

## 2. Overlap check

| Existing result (layer, location) | Use here |
|-|-|
| `ObsFoundRecord` (`HoldsRecord`, `rec_char`), `ReadinessBudget` (`cone_budget`), `OIBridge` (`leap`, `waveRule`) (K, `main`) | cited, not reproved |
| `OIAccess` (`Rec`, `RestHolds`, `JointAcc`, `NecExcl`, A1, A2) (K, predecessor branch) | imported; T2 is stated in its definitions |
| `comp/oi_access.py` battery B, facet LP, K-controls (E, predecessor branch) | extended; controls re-run unchanged |
| Mathlib `closure_of_isSwap_of_isPretransitive` (root namespace, `Mathlib/GroupTheory/Perm/ClosureSwap.lean`) (K, pinned Mathlib) | edge swaps generate every cell permutation once the action is pretransitive; pretransitivity of the edge-swap closure on rings and stars is proved here |
| BORN-NAT `g1`, `g5`, `g5_iff` (K, branch `research/born-nat-1059-20261207` at `4ddfe80f`) | correspondence only (§3.4); not imported |
| Literature (L): Schmid et al. 2021 (simplex embeddability ⇔ generalized noncontextuality); Selby et al. 2023 (accessible fragments) and Selby et al. 2024 (facet LP); Spekkens 2005 and Mazurek et al. 2016 (rebit hexagon fragment, bound 5/6); Spekkens 2007, 2016; Gross 2006 | definitions and controls; read in full before freeze |

## 3. Definitions, physical property first

### 3.1 Readiness law

**Property.** Before an interaction, an observer's register cells are in a state the observer can put them in with its own available operations, starting from what earlier evolution has left there. A readiness law states which register states, with which weights, are so available.

**Representation.** A probability law ρ_R on register states O, with support R, in a class (U, S or C) with carrier O × X and available family G.

**Admission criterion** (fixed now, applied before any label is computed). A **base law** is admitted iff (R1) holds. A **derived law** is admitted iff (R2) holds. For every admitted law, (R3) is recorded.

- (R1) it is defined from the class's own invariant structure (no structure for U; the form β for S; the cell count for C) and cell locality, without reference to any readout, target quantity or label;
- (R2) it is produced from an admitted law by available maps, or by conditioning on an actual earlier record outcome of nonzero probability, propagated by the native dynamics without re-uniformization;
- (R3) its `cone_budget` lower bound (the relative entropy of the register law against the uniform law, the minimum cone departure needed) is computed and stated. R3 is a reported cost, not a filter.

**Support levels** (§A.29), recorded per law: mathematical (well-defined and consistent with G), physical (a stated native mechanism that produces the law from a base law by R2, or "symmetry only" for a base law admitted by R1 alone), empirical (none is expected for any law in the family; stated as none). A law meeting only the mathematical level is investigated provisionally and its labels carry that status.

### 3.2 Accessible fragment

For an admitted law and an instance (its register cells and gate times), the **accessible fragment** has:

- preparations, each labelled by provenance:
  - `generated`: the system marginals of ready-product laws ρ_R ⊗ σ, where σ is an admitted law on the system cells under R1 (or R2) of the same class (uniform; for C, uniform at fixed count c), pushed by available maps, their mixtures, and their conditionings on actual earlier physical records (R2);
  - `supplied`: specifically arranged initial laws on the system cells, such as the point preparations R × X of the predecessor, together with their pushes by available maps, mixtures and record conditionings;
- effects: every effect physically available to the class at the instance's own register cells and gate times, after available maps with the same readiness law, including sequential readouts;
- operational equivalences taken relative to that effect set.

The **capped fragment** has the same preparations and adds every readout available within the caps of §5 (fresh cells, gate times). N1 is evaluated on the accessible fragment; N2 compares it with the capped fragment, and N3 evaluates every fragment between the two.

**No hidden measurements.** The effect set at each register size and gate count is every effect physically available to the class there, fixed by the class definition before any label is computed. The checker enumerates it in full, compares its size with the count fixed by the class definition (K-HIDDEN), and the record states the size per instance. A label computed on a proper subset of that set is invalid and is not reported (control K-HIDDEN).

**Preparations.** Supplied and generated preparations are both admitted, and every T1 label is reported with its provenance; a `nonclassical` reading with supplied preparations would count and be reported as such, but the §5 search contains none. Preparation costs are reported: R3 for readiness laws, and for a supplied preparation the relative entropy of its law against the uniform law on the system cells (log 2^M for a point preparation of M cells); nothing is excluded on cost. Spontaneous formation of the apparatus is not required. The §5 family uses generated preparations and is not enlarged; supplied preparations enter the controls (K-ARTIFACT, K-HIDDEN, K-REBIT, K-REBIT-NATIVE, K-REBIT-STAB, K-HIDIM) and T3.

### 3.3 Genuinely nonclassical

**Property.** The observer's own statistics admit no classical account that respects the operational equivalences the observer can itself establish, and this does not change when the observer uses further operations available to it within the stated bounds.

Three properties are kept distinct (owner, #914 comment 7485020492):

| Property | Meaning | Status here |
|-|-|-|
| Complete microscopic access | the observer can distinguish every underlying configuration | not required |
| Operational closure | the description accounts for every physically available measurement within the stated domain (N2) | required |
| Nonclassicality | no noncontextual classical model reproduces the operational statistics and equivalences (N1) | research target |

An instance is **genuinely nonclassical** (label `nonclassical`) iff, on its accessible fragment:

- (N1) B2 (simplex embeddability, the predecessor's battery) fails, with an exact certificate;
- (N2) operational closure: the operational equivalences among the fragment's preparations, and its GPT dimension, are unchanged when its effect set is enlarged by every readout available within the caps of §5 under the same readiness law (fresh cells, gate times, sequential readouts);
- (N3) N1 holds at every register extension up to the cap, with unchanged GPT dimension.

Under N2, adding available effects within the caps cannot restore embeddability; this is the accessible-fragment condition of Selby et al. 2023, taken relative to the observer's own accessible operations, not relative to the substratum. A failure without N2 or N3 is labelled `restricted-artifact`. Class C at k = 1 (supplied point preparations, single-cell readouts) fails N3 (B2 holds at k = 2) and cannot count; `restricted-artifact` does not depend on preparation provenance. N2 and N3 establish **bounded** robustness: robustness up to the caps, not under unrestricted extension.

**Why native descent is not a criterion.** The condition rank D = rank T for the native ontic model, considered for N2 and dropped, forces the native model to descend on the preparation side, so every fragment meeting it has a preparation-noncontextual native model. Every fragment containing the hexagon of Spekkens 2005 is preparation-contextual in every ontological model, so each native realization of it would read `restricted-artifact` by construction. The condition amounts to demanding complete observation of the substratum, which would fix a negative answer in advance. N2 instead measures completeness relative to what the observer can do, and presupposes neither outcome.

**Diagnostic (not a criterion).** For each `nonclassical` instance, report whether the native model descends on the preparation side (rank D = rank T, BORN-NAT's `g5` hypothesis V ⊓ N_X = 0). Where it does, the non-embeddability is measurement-side only. Where it does not, the fragment is preparation-contextual relative to the observer, which is the case for every fragment containing the K-REBIT hexagon (Spekkens 2005).

### 3.4 Link to BORN-NAT (correspondence, no dependency)

BORN-NAT's `g1` states that a preparation span closed under conditioning on complete record histories is record-monomial; its `g5`/`g5_iff` state that the inclusion descends to the operational quotient exactly when the span contains no unreadable vector, reproducing each readout with {0,1}-valued responses (preparation-side descent, not a noncontextual model). The BORN-NAT record is a halted, unverified record. The owner reads `g1` as: unrestricted conditioning on complete record histories excludes genuine record mixing, so quantum-like mixing may require restrictions on which conditional preparations are physically available (#914 comment 7484392683, section 2). Here R2 admits conditioning, and the diagnostic of §3.3 is exactly `g5`'s hypothesis. K-REBIT is also accepted as a shared control with BORN-NAT (#914 comment 7484828933); each unit computes it independently. No OI-ACCESS-2 verdict uses a BORN-NAT result, and no BORN-NAT verdict uses this unit. `RESULT.md` reports any agreement or disagreement as a comparison only.

## 4. Targets

### T1 (highest)

`lean/OIAccess2.lean` imports `OIAccess` only. One witness per direction (§A.34). Where effort must be allotted, the general Lean results (T1a, T1b, T1c's proof attempt, T1f, T2) take priority over the numerical search; the §5 and T1c families and their counts stay as fixed and are not enlarged.

- **T1a (sufficiency).** For a finite carrier Λ, preparation laws D and deterministic response functions E with T = D Eᵀ: if every linear relation among the rows of T holds among the rows of D, and every relation among the columns of T holds among the rows of E, then there are linear maps ι (states to ℝ^Λ) and κ (effects to ℝ^Λ) with ι(states) in the simplex, κ(effects) in [0, 1]^Λ and ⟨κ e, ι s⟩ = T(s, e), i.e. a simplex embedding. The preparation half overlaps BORN-NAT `g5` (off `main`, not imported). Graded under §A.31's productivity test.
- **T1b (sharpness of T1a).** Countermodels, with embeddability in (i) by an explicit witness and non-embeddability in (ii) by a linear inequality valid for every simplex embedding and violated by T, checked by `norm_num`: (i) the preparation-side condition fails and embeddability holds (two ontic states with equal responses), so T1a is not necessary; (ii) it fails and embeddability fails (the square bit as class C, M = 2, k = 1).
- **T1c (one-sided question, preregistered with three outcomes).** Does native preparation descent (rank D = rank T) alone imply embeddability, for an arbitrary finite carrier with deterministic responses? Decided first by an exhaustive generic search fixed now: |Λ| ∈ {3, 4}; two to four distinct preparation rows, each uniform on a nonempty subset of Λ; two or three distinct nontrivial binary measurements {S, Λ ∖ S}; one representative per orbit under relabelling of Λ. The family has 5319 instances (81 at |Λ| = 3, 5238 at |Λ| = 4); the script prints its count before the run, and a printed count other than 5319, or above 20 000, is a stop. Its run time counts toward the 6 h limit. The first instance with rank D = rank T and B2 `fails` (Farkas certificate checked by exact substitution) is the verdict `refuted`, and is then stated as a kernel theorem if it fits the line budget. With none, a kernel proof is attempted: `proved` if it succeeds, `open` otherwise. Search and proof decide the general question only as far as they reach; the §5 native family is not used for T1c. Motivation only: an uncertified reviewer probe suggested that a small counterexample may exist; it is not a result and decides nothing.
- **T1d (native reduction).** In class U with `AllBij`, sharp readiness, the capacity of `A1_extend` and preparation form (b) of §5, the accessible fragment at that capacity satisfies T1a's hypotheses, so it is classical (a corollary of A1 with T1a).
- **T1e (exact search).** Over the bounded family of §5, every instance is labelled by §6. This decides the target question for that family only.
- **T1f (optional).** A kernel theorem that N1 persists under arbitrary register extension for a stated class, pursued only if it emerges from T1a–T1d within the line budget; no further verification machinery is added for it.

### T2 (high)

Notation: M system cells and k register cells, N = M + k total cells (the predecessor's N). Class C: register cells ready at zero, system configurations `Fin M → Bool`, family all cell permutations. With supp f the least set of system cells that f depends on (well-defined on a full product, proved), for every k and M:

- `C_joint_iff`: `JointAcc` of (f, g) ↔ |supp f ∪ supp g| ≤ k;
- `C_excl_iff`: (∃ w ∈ G, `Rec` w f) ∧ `NecExcl` f g ↔ |supp f| ≤ k ∧ supp f ∩ supp g ≠ ∅;
- `C_excl_vacuous`: `NecExcl` holds whenever |supp f| > k (the predecessor's `NecExcl` is vacuous without a record; the computation required one, and both readings are stated).

Each direction has its own named theorem: `C_joint_mp`/`C_joint_mpr`, `C_excl_mp`/`C_excl_mpr`; `C_excl_vacuous` is one-directional. The family identification for rings and stars uses the Mathlib theorem cited in §2. Scope check, not a verdict: an exact computation at N ≤ 5 reports whether the rule survives enlarging the family to every count-preserving bijection.

### T3 (supporting)

Decide B2 for class C, M = 3, k = 2 with supplied point preparations (GPT dimension 7) by the exact facet LP with the dimension cap lifted. A `holds` result is certified by an explicit embedding and a `fails` result by a Farkas vector, each checked by exact substitution. Run only if the lifted LP passes the controls of §7; the T3 run itself is limited to one hour, and otherwise the case stays `undecided`. The instance fails N3 by construction (at k = 3 the full readout is classical), so its label is a restricted-fragment label and has no bearing on T1.

## 5. Search family (fixed now; count printed before any instance runs)

- **U:** |O| ∈ {2, 3, 4}, X two bits, readiness uniform on one fixed R ⊆ O for each |R| ∈ {1, …, |O|} (all subsets of one size are equivalent under `AllBij`).
- **S:** the native ring `leap (waveRule 1 4 q 1)` with q ∈ {2, 3, 5}; q = 2 is included as the smallest prime (the A2 theorems hold for every `ZMod n`). Readiness on one or two cells: uniform on one fixed representative subspace (coset of 0) of each symplectic class: for ℤ_q², dimensions 0, 1, 2; for ℤ_q⁴, dimension 0, 1, 2 isotropic (Lagrangian), 2 symplectic, 3, 4. Representatives are taken in the cell coordinates (u, p) and listed in the script; the verdict is confined to these representatives.
- **C:** rings with N = M + k ≤ 6, k ∈ {1, 2, 3}; readiness count-zero, uniform at fixed count c, or uniform.
- **Preparation forms:** (a) pushed ready-product laws and mixtures; (b) (a) with record conditioning.
- **Caps:** at most two fresh cells, two gate times and GPT dimension 9; above the cap the instance is `undecided`.

The script prints the instance count, broken down by class, readiness law and preparation form, and then runs. A count implying more than 6 h at the measured rate of the first ten instances stops the unit before the remainder runs.

## 6. Decision rule

Labels are generated from measurements over green controls (§7); text is not chosen after the outcome.

- Per instance: `classical` (B2 holds, all pairs compatible); `noncontextual-incompatible` (B2 holds, some pair incompatible); `restricted-artifact` (B2 fails, N2 or N3 fails); `nonclassical` (N1–N3 hold, bounded robustness); `undecided`.
- **T1 verdict.** If some admitted instance is `nonclassical`, the verdict lists each one with its law, its preparation provenance, its support levels, its certificate and the native-descent diagnostic. Otherwise it reads: "No admitted readiness law in the stated family, with generated preparations, yields a nonclassical accessible fragment; supplied preparations were not searched." Either verdict is confined to the family and the caps; a `nonclassical` label establishes bounded robustness (up to the caps), not robustness under unrestricted extension. It asserts operational nonclassicality, not quantum structure, and no `quantum-like` label is issued.
- **Provenance.** Every T1 label is reported with its preparation provenance (`generated` or `supplied`) and the size of its enumerated effect set.
- **T1c verdict:** `proved`, `refuted` or `open`, as §4 states.
- **Kernel verdicts** read the build exit status and `#print axioms`. A failed direction is stated as failed, with its countermodel.
- **§A.31.** A favourable or nonclassical label is rechecked against K-ARTIFACT and K-REBIT-STAB before it is reported.

## 7. Controls (any failure halts and voids every verdict)

Reused unchanged from OI-ACCESS: K-SPEK, K-BOX, K-SPECKER, K-CLASS, K-CAP, K-IMPORT-SEMANTIC and K-IMPORT-STATIC; the static walk adds the `BornNat` namespace to its forbidden list. New controls:

- **K-REBIT (positive).** The Mazurek et al. 2016 fragment: six rebit states at Bloch angles 0°, 60°, …, 300° in one plane and three binary measurements along 0°, 120° and 240°, outcome 0 along the axis. Pass requires all of the following, each checked exactly:
  - every probability lies in {0, 1/4, 3/4, 1};
  - the preparation equivalences: the equal-weight mixtures of the three antipodal pairs are equal, and the equal-weight mixtures of the trines {0°, 120°, 240°} and {60°, 180°, 300°} are equal;
  - the measurement equivalence: the fair mixture of the three measurements is trivial (probability 1/2 on every state);
  - B2 fails with a Farkas certificate checked by exact substitution;
  - A = (1/6) Σ_{t,b} p(b | M_t, P_{t,b}) = 1 exceeds the noncontextual bound 5/6 derived from those equivalences;
  - the fragment reads `nonclassical`, with N2 and N3 taken relative to its fixed effect set.
- **K-REBIT-NATIVE.** The same fragment given by a native deterministic model (Λ = outcome triples, product preparations) must reproduce K-REBIT's table, report native descent `fails` (rank D = 6, rank T = 3), and still read `nonclassical`, with N2 and N3 taken relative to its fixed effect set: the label must not depend on native descent.
- **K-REBIT-STAB (quantum, classical).** The rebit states |0⟩, |1⟩, |+⟩, |−⟩ with the Z and X effects must read `noncontextual-incompatible`. A quantum fragment does not read nonclassical by default.
- **K-ARTIFACT.** Class C, M = 2, k = 1 with supplied point preparations must read `restricted-artifact`, B2 failing at k = 1 and holding at k = 2.
- **K-HIDDEN.** Class C, M = 2, k = 2 with supplied point preparations. (i) With the full enumerated effect set the checker accepts the label and it reads `classical`. (ii) With the two-cell readout removed from the set passed to the battery, the checker detects the missing available effect against the class enumeration and rejects the label; the battery alone would return B2 failing (the square bit). (iii) With an enumerator variant that omits the two-cell readout, the enumerated count differs from the count fixed by the class definition and the label is rejected. The class C count is the closed form Σ_{s ≤ k} C(M, s) of moved-in system-cell sets. For U and S it is the count produced by closing the readiness set under the generated family, which the enumerator shares; the record states this. Dropping an available effect, in the enumeration or after it, therefore cannot produce `nonclassical` for class C, and for U and S it cannot do so after the enumeration.
- **K-HIDIM.** With the lifted LP and the facet LP alone (no ontic certificate): three classical bits with full readout (dimension 8) must read `holds`; the square bit ⊗ classical trit (dimension 9) must read `fails`, since restricting to one trit state recovers the square bit.
- **K-TABLES.** The T2 predicates reproduce all twelve predecessor tables exactly. This is a consistency check, not support for T2.

No verification infrastructure beyond these controls is added (owner, #914 comment 7484828933).

## 8. Hard stops and resources

- Stops: Lean over 800 lines; any axiom beyond `propext`, `Classical.choice`, `Quot.sound`; any `sorry`, `admit` or `native_decide`; a failed control; free disk below 500 MB (checked before each run); compute above 6 h in total; a printed T1c count other than 5319 or above 20 000; a step outside authorization.
- Lean runs only as `flock <lock-dir>/lean.lock lake env lean <file>` against the existing build, with no Mathlib download. Python runs under `nice`, standard library only.
- One writer and one independent non-author result review. No merge, dispatch or premise change.

## 9. §A.42 item 8 table

| Reference | Classification |
|-|-|
| `ObsFoundRecord`, `ReadinessBudget`, `OIBridge` | support on `main` |
| `OIAccess`, `comp/oi_access.py` (`f79a5d40`) | support off `main`: a gap, closed only by OI-ACCESS landing first; this record lands only with or after OI-ACCESS, and each landing needs its own owner decision. |
| Mathlib (pinned tag) | support, external library |
| BORN-NAT `g1`, `g5`, `g5_iff` (`4ddfe80f`) | provenance: no verdict uses them |
| #914 comments 7484141376, 7484392683, 7484828933, 7485020492 | provenance; the owner decisions are quoted with author and time in `RESULT.md` |

## 10. Record, branch and authority

- Record: `verification/programmes/oi-qm/reconstruction/oi-access2-914-20261207/` (`PLAN.md`, `RESULT.md`, `lean/`, `comp/` with outputs, recipe and SHA-256 digests).
- Branch: `research/oi-access2-914-20261207` from `f79a5d40`.
- Freezing this plan needs owner approval (§A.50 item 5), and execution needs a separate owner authorization.
