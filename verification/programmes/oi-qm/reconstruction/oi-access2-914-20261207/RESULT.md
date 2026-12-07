# OI-ACCESS-2: result

**Standing.** Execution of the unit plan `PLAN.md` in this directory, the text posted at #914 comment 7485121829. Branch `research/oi-access2-914-20261207`, from commit `c564df924d321c956e8006b7b76ee88201ec544e`, cut from OI-ACCESS's head `f79a5d400ea795491b5aa9a6eafa350b7b0db0dc`. Not merged. Model-written; the independent non-author result review the plan requires has been made (verdict ACCEPT WITH FIXES: seven fixes, all wording or scope in this file, none changing a verdict or a label), and its fixes are applied here. Nothing here is established (§A.46 items 1 and 7). No premise is adopted, and no manuscript, posit-ledger entry, registry, `OIBridge` module or record outside this directory is changed.

**Authorization.** Owner decision recorded verbatim at #914 comment 7485154990 (`amaybaum`, 2026-12-07T14:28:37Z, coordinating session):

> OI-ACCESS-2: approve execution as posted, with both remaining choices accepted.
>
> Keep supplied preparations outside the main search and explicitly qualify any negative result accordingly. Evaluate N1 at each register size, enforcing operational closure throughout.
>
> Prioritize general Lean discoveries over expanding the search. Preserve the existing resource limits and independent result review.
>
> No merge, premise adoption or manuscript change is approved.

The plan's own owner records are #914 comments 7484392683, 7484828933 (2026-12-07T14:17:03Z) and 7485020492 (2026-12-07T14:23:50Z). The owner direction at #914 comment 7489301109 (`amaybaum`, 2026-12-07T16:49:49Z) lets currently authorized units finish within their resource limits; it changes no stop or authorization of this unit.

**Goal link (§A.47).** As in the plan: #914 (OI ↔ QM). The unit decides, for the stated family and caps, whether a physically justified readiness law with native dynamics yields an operationally closed, nonclassical accessible fragment (T1); states the class C access pattern as a theorem for every register size (T2); and labels the dimension-7 class C case (T3).

**Stops.** No hard stop was reached: every control is green, the Lean file has 671 lines (limit 800), no target uses an axiom beyond `propext`, `Classical.choice`, `Quot.sound`, the file contains no `sorry`, `admit` or `native_decide`, the printed T1c count is 5319, free disk stayed above 500 MB, and compute stayed well below 6 h (section 7).

## 1. Verdicts

| Target | Verdict | Layer | Axioms |
|-|-|-|-|
| T1a | proved: an ontic model whose preparations and responses satisfy every linear relation of its table (`PrepDesc`, `EffDesc`; for `T = D Eᵀ` these are rank D = rank T and rank E = rank T) gives a simplex embedding into the ontic carrier (`T1a`, with `factor`, `lin_of_desc`) | kernel | propext, Classical.choice, Quot.sound |
| T1b | proved: neither condition is necessary on its own. (i) `T1b_i`: preparation-side descent fails and the table embeds; (ii) `T1b_ii`: the square bit, preparation-side descent fails and no embedding into any finite carrier exists (via `sq_ineq`) | kernel | same |
| T1c | refuted | exhaustive finite computation (search) and kernel (`T1c_refuted`) | same |
| T1d | proved in two parts: (a) class U, every bijection, at the capacity of `A1_extend`: the record readout effects are the point indicators of the system state, and the rest map is injective for every ready state; (b) every fragment with all point preparations and all point effects embeds (`T1d`, `points_descent`, `T1a`). That the class U form (b) fragment at that capacity contains every point preparation and every point effect is a paper step (the injective rest map decodes to x, so it is one bijection for every ready state and the record-conditioned preparation is a point); it is not kernel-checked | kernel for (a) and (b); paper for the identification | same |
| T1e | no `nonclassical` label in the stated family with generated preparations; qualified below | exhaustive finite computation, exact arithmetic | none (no kernel statement) |
| T1f | not pursued (optional; no general persistence theorem emerged within the line budget) | none | none |
| T2 | proved, both directions of each equivalence separately | kernel | propext, Classical.choice, Quot.sound |
| T3 | B2 fails (Farkas certificate, dimension 7); label `restricted-artifact` | exact computation | none |

Every axiom line of `lean/OIAccess2.out` reads `[propext, Classical.choice, Quot.sound]` (24 lines); the build exit status is 0.

**T1a under §A.31's productivity test:** CONFIRMING. T1a states, for a finite carrier, that an ontic model whose preparation and response maps factor linearly through the operational quotient is a simplex embedding, which is one direction of the known correspondence between simplex embeddability and noncontextual ontological models (Schmid et al. 2021); it yields no fact stronger than that restatement. Its role here is as the kernel basis of every `ontic` B2 certificate and of the class S rank argument.

### T1c

The family of plan §4 has 5319 instances (81 at |Λ| = 3, 5238 at |Λ| = 4), printed before the run. 3744 instances have native preparation descent (rank D = rank T); in 4 of them B2 fails. The first: Λ = {0, 1, 2, 3}; preparations uniform on {0,1}, {0,2}, {1,3}, {2,3}; measurements {0}|{1,2,3}, {0,1,2}|{3}, {0,1,3}|{2}; B2 fails by a facet-LP Farkas vector (dimension 3, 4 × 4 facets) checked by exact substitution. `T1c_refuted` states it in the kernel: `PrepDesc cxD (tab cxD cxE)` holds and no simplex embedding into any finite carrier exists, since every embedding satisfies p(5|1) ≤ p(5|0) + 2 p(0|3) + 2 p(3|1) and the table violates it (1/2 ≤ 0). Native preparation descent alone therefore does not imply embeddability; by T1a, preparation-side and effect-side descent together do.

### T1e (the §5 family)

164 instances, printed before the run with their breakdown: class U 18, class S 54, class C 92 (forms a and b equally). Projection after the first ten instances: 5622 s against the 6 h limit. Every preparation in the family is `generated`; supplied preparations entered only the controls and T3. Labels:

| Class | classical | noncontextual-incompatible | restricted-artifact | undecided | nonclassical |
|-|-|-|-|-|-|
| U | 10 | 8 | 0 | 0 | 0 |
| S | 33 | 4 | 0 | 17 | 0 |
| C | 52 | 0 | 32 | 8 | 0 |

Every undecided instance is excluded from the nonclassical label: the 17 class S instances meet T1a's rank hypotheses (rank D = rank E = rank T; dimensions 11 to 1849, above the cap of 9), so B2 holds by T1a; the ranks are counted on characters (section 3, item 4), an exact derivation stated in the script's docstring, cross-checked against explicit exact ranks of the native model for the 3 instances at q = 2 and not for the 14 at q = 3 and 5; and the 8 class C instances (M = 4, k = 2, dimension 11) fail N2 (rank 11 against capped rank 16). The 32 `restricted-artifact` instances are exactly the class C instances with k < M within the cap: B2 fails with a Farkas certificate, and operational closure fails at the accessible size (the capped readouts reach every system cell, so the capped rank is rank D, above the accessible rank). Class C with k ≥ M is classical throughout. The effect-set size of every instance, the K-HIDDEN outcome, R3 and the extension data are in `comp/oi_access2.out`.

**T1 verdict**, as generated from the measurements (`comp/oi_access2.out`, verdicts block): "No admitted readiness law in the stated family, with generated preparations, yields a nonclassical accessible fragment; supplied preparations were not searched. Every undecided instance (dimension above the cap) is excluded from the nonclassical label by a certified embedding or a failing N2. The verdict is confined to the family and the caps; it asserts nothing about quantum structure." For class S it is further confined to the representatives listed in the script (plan §5). No `quantum-like` label is issued. No native-descent diagnostic arises, since no instance is `nonclassical`.

**Support levels**, per law (plan §3.1): mathematical, well defined and consistent with the family; physical, symmetry only (base laws admitted by R1), with form (b) preparations produced by R2 (conditioning on an actual record outcome, propagated by the native family); empirical, none. No law in the family has physical support beyond symmetry and R2, or any empirical support, so every T1e label carries the provisional status of plan §3.1 (`comp/oi_access2.out`: "Labels carry the provisional status of laws supported at the mathematical level only"). R3 per law is printed per instance: for U, log2(|O|/|R|) bits; for S, (2c − dim W) log2 q bits; for C, k bits (count zero), k − log2 C(k, c) bits (count c), 0 (uniform).

### T2

For every k and M, class C with the register ready at zero and every cell permutation available:

- `C_joint_mp`, `C_joint_mpr` (`C_joint_iff`): `JointAcc` of (f, g) ↔ |supp f ∪ supp g| ≤ k;
- `C_excl_mp`, `C_excl_mpr` (`C_excl_iff`): (∃ w ∈ G, `Rec` w f) ∧ `NecExcl` f g ↔ |supp f| ≤ k ∧ supp f ∩ supp g ≠ ∅;
- `C_excl_vacuous`: `NecExcl` holds whenever |supp f| > k;
- `depOn_supp`, `depOn_iff`: supp is well defined on a full product;
- `ring_closure`, `star_closure`: the edge swaps of a ring and of a star generate every cell permutation (Mathlib's `closure_of_isSwap_of_isPretransitive`).

**Scope check (not a verdict).** Enlarging the family to every count-preserving bijection of {0,1}^N, for N ≤ 5, every k from 1 to N − 1 and the predecessor's quantities (232 pairs): both rules survive in all 232 pairs. Feasibility was decided exactly from counts (only the number of register and system words of each weight carrying each label matters), and for N ≤ 4 a brute force over every count-preserving injection agrees with the count-based check. Beyond N = 5 the question stays open, as the plan states.

### T3

Class C, M = 3, k = 2, supplied point preparations, dimension 7: B2 fails by the lifted facet LP (12 × 16 facets), the Farkas vector checked by exact substitution, in 0.5 s (limit 1 h). The lifted LP had passed K-HIDIM. N2 fails (rank 7 against capped rank 8) and B2 holds at k = 3 and k = 4, so the label is `restricted-artifact`, which has no bearing on T1.

## 2. Controls

All 14 controls are green (`comp/oi_access2.out`, first block).

- Reused from OI-ACCESS, unchanged code on the predecessor's functions: K-SPEK, K-BOX, K-SPECKER, K-CLASS, K-CAP, K-IMPORT-SEMANTIC (4088/4088 class S readout maps equal to words in the native step and the declared gate).
- K-IMPORT-STATIC: 33 roots (14 new, 19 predecessor), walk through types and proof bodies with `Complex`, `InnerProductSpace`, `Matrix.unitaryGroup` and the `BornNat` namespace forbidden: zero hits at every root; countercontrol `Complex.I_mul_I`: 17 hits.
- K-REBIT: every probability in {0, 1/4, 3/4, 1}; the three antipodal-pair mixtures equal, and the two trine mixtures equal; the fair mixture of the three measurements trivial; B2 fails (Farkas, dimension 3, 6 × 6 facets); A = 1 > 5/6; label `nonclassical`. As the plan states, N2 and N3 are taken relative to the fragment's fixed effect set: its capped fragment and its extension are the fragment itself, so these two conditions hold by construction and the label checks the decision rule's path, not robustness.
- K-REBIT-NATIVE: table equal to K-REBIT's; rank D = 6, rank T = 3, native descent fails; label `nonclassical`. B2 is the same facet linear program on the same table as K-REBIT; the control establishes that a native model with failing descent neither triggers the ontic certificate nor changes the label.
- K-REBIT-STAB: B2 holds (explicit embedding, carrier 4); Z and X incompatible; label `noncontextual-incompatible`.
- K-ARTIFACT: B2 fails at k = 1, holds at k = 2; label `restricted-artifact`.
- K-HIDDEN: closed-form count 4; (i) the full set is accepted and reads `classical`; (ii) with the two-cell readout removed the checker rejects the label, while the battery alone returns B2 failing; (iii) the enumerator variant has count 3 and is rejected. For U and S the count is the one produced by closing the readiness set under the generated family, which the enumerator shares; for these classes the check guards dropping after the enumeration only.
- K-HIDIM: three bits (dimension 8) hold by an explicit embedding (carrier 8); square bit ⊗ trit (dimension 9) fails (Farkas, 12 × 12 facets).
- K-TABLES: the T2 predicates reproduce all twelve predecessor tables exactly (consistency, not support for T2).

**BORN-NAT comparison.** K-REBIT is a shared control. No BORN-NAT K-REBIT output is used by this record, so no comparison is made.

## 3. Readings, deviations and discrepancies

1. **N3 under enforced closure.** Following the owner decision ("Evaluate N1 at each register size, enforcing operational closure throughout"), at each register extension (k + 1, k + 2) the closure is checked first (the extension's rank equals its capped rank); N1 (B2) is evaluated at every size where closure holds and the dimension is within the cap, and recorded as `closure fails` otherwise. N1 at the accessible size is evaluated for every instance within the cap. No label depends on this: a size where closure fails cannot carry `nonclassical`.
2. **Facet LP.** The plan's exact facet LP is solved with floating point used only to choose a basis (with column generation); every returned certificate, an explicit embedding or a Farkas vector, is computed from that basis in exact rational arithmetic and checked by exact substitution, and the exact simplex, warm-started from the candidate basis, decides whenever the candidate does not certify.
3. **Capped fragments.** For class C the capped readouts reach every set of at most 2(k + 2) system cells (two fresh cells, two gate times), which covers every system cell in the family. Under the narrower reading (k + 2 cells), N2 still fails for every k < M, since any readout of more than k cells raises the rank above the accessible rank. For U and S, N2 is decided by the bound rank T_cap ≤ rank D: it holds wherever the accessible rank equals rank D, which is every U and S instance.
4. **Class S construction.** Stated in the script's docstring: the readout of a schedule determines, and is a post-processing of, the coset of K = {s : C s ∈ W₀}; form (a) gives only the uniform preparation (the p coordinates never change and the system part s ↦ Aᵗ s + B p is onto), and form (b) gives every coset of every Aᵗ K. Ranks are counted on characters (rank D = |Ξ_P|, rank E = |Ξ_E|, rank T = |Ξ_P ∩ Ξ_E|); in every form (b) instance Ξ_P = Ξ_E, which gives T1a's hypotheses, and every form (a) instance has dimension 1. For q = 2 every instance is also built as an explicit native model on Z₂⁸, and its exact ranks equal the character count (an internal exactness assertion, not an added control). Gate times are distinct and taken modulo the period.
5. **Class U.** Mixtures are omitted from the preparation list (they lie in the convex hull and change no rank, embedding or compatibility). Form (b) conditions on one register outcome and propagates by a further bijection.
6. **Pairs with more than 40 readouts.** For U with |O| = |R| = 3, form (b), the joint-measurability LP was run on the pairs among the five sharpest readouts; it found an incompatible pair, so the label `noncontextual-incompatible` rests on an exact LP verdict. A finest-readout test (a readout whose effects are each supported on one point) decides `all-compatible` exactly where it applies.
7. **Hygiene.** Commit `3027f65d1` contained a disallowed character sequence (a vector literal) in `lean/OIAccess2.lean`. It was corrected forward in `e932fd56b`, which restates `cxD` and `cxE` with conditionals; history was not rewritten.

## 4. Verification status and remediation (§A.46 item 4)

Status: independently reviewed (one non-author result review, ACCEPT WITH FIXES; fixes applied). The reviewer's full replay of `comp/oi_access2.py`, run as `python3 -E -s` (`-I` blocks the import of the sibling module `oi_access.py`), reproduced `comp/oi_access2.out` line for line, timing fields excepted; the reviewer also rebuilt the Lean module (exit 0, axiom and import lines identical to `lean/OIAccess2.out`) and checked the T1c counterexample independently in exact arithmetic. A model's review is evidence of review, not independent mathematical verification (§A.46 item 8). Remaining gaps: the class U identification step of T1d is paper-level, and the class S character-count ranks are cross-checked exactly only at q = 2. Accountable Issue: #914.

**Next step: owner decisions.** Questions as they stand:
- whether to integrate this record, which lands only with or after OI-ACCESS (section 5), each landing with its own owner decision;
- whether any successor is wanted (for example the T1d identification in the kernel, or the class S ranks at q = 3 and 5 checked explicitly), noting that new research expansion is paused (#914 comment 7489301109).

No premise is adopted and no manuscript change is proposed.

## 5. §A.42 item 8

| Reference | Classification |
|-|-|
| `ObsFoundRecord`, `ReadinessBudget`, `OIBridge` | support on `main` |
| `OIAccess`, `comp/oi_access.py` (`f79a5d40`) | support off `main`: a gap, closed only by OI-ACCESS landing first; this record lands only with or after OI-ACCESS, each landing with its own owner decision |
| Mathlib (pinned tag) | support, external library |
| BORN-NAT `g1`, `g5`, `g5_iff`, and its record at `4ddfe80f` | provenance: no verdict uses them |
| #914 comments 7484141376, 7484392683, 7484828933, 7485020492, 7485121829, 7485154990, 7489301109 | provenance; the execution decision is quoted above with author and time |
| commits `c564df924`, `3a6d4e941`, `3027f65d1`, `e932fd56b` on this branch | provenance (checkpoint history) |

## 6. Resources

Compute: the recorded run of `comp/oi_access2.py` took 600 s wall time (399 s user, 96 MB maximum resident memory); the T1c search inside it took about 70 s. Development trials and Lean compilations took about two hours in total. Free disk stayed above 1.5 GB throughout.

## 7. Recipe and digests

1. Compile `verification/programmes/oi-qm/reconstruction/observer-foundations-1794-20261206/lean/ObsFoundRecord.lean` and the predecessor's `lean/OIAccess.lean` (branch `research/oi-access-914-20261207`, `f79a5d40`, SHA-256 `57906d8f764c63f80b0d93eb033cc8ba333392cf526b49ca825e028195bd7590`) to `.olean` files in a directory `D`, with Lean v4.33.0 and the Mathlib v4.33.0 tag (`lake env lean -o D/<name>.olean <name>.lean`).
2. With `LEAN_PATH` set to `D` followed by the project path, run `lake env lean OIAccess2.lean` from `lean/` and append the line `lean exit status <status>`. Expect `lean/OIAccess2.out`: exit status 0, 33 `K-IMPORT-STATIC` lines ending `hits=0`, the countercontrol at 17 hits, and 24 axiom lines each `[propext, Classical.choice, Quot.sound]`.
3. From `comp/`, run `python3 oi_access2.py` (standard library only; it imports `oi_access.py` beside it and reads `../lean/OIAccess2.out`). It exits with status 0 and reproduces `comp/oi_access2.out` except the bracketed durations, the `elapsed` lines and the projection value, which are timings.

| File | SHA-256 |
|-|-|
| `PLAN.md` | `8f9b81b5d407d68314c6026398c7538169e50ea4849694458b3556528ebc8720` |
| `lean/OIAccess2.lean` | `7cc9e4e5ad43dd93620555d3b79ed37eddb42b087204e741b6422876ade5ab0c` |
| `lean/OIAccess2.out` | `d0725a37d96e4b968a3e037e9f29cdcfcfdcc583852a709b61270d1f46f75270` |
| `comp/oi_access.py` | `f197a806b5c0a16b03f18768921deb04d045677a98c20f2469d8d0b212de34c0` |
| `comp/oi_access2.py` | `8c06c5b6fd0a08787ac4d59e2fe3aaf1859356562fb4471209b53828593bcc3f` |
| `comp/oi_access2.out` | `e5bce2e96d41f48173614df6a40b2a61d46ffb2ab3a03ed545cdb08b9191ed6c` |
