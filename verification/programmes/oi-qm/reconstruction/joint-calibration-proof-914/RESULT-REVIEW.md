# Independent result review of the archive and actuator comparison

**Private at signing · WP-2 · F1-A3 · #914, row 20 · Draft #1984**

**Goal link (§A.47).** For #1973 M1 and the register question in #1723, determine whether the installed return explains a restriction on reuse and whether the exclusion covers the original physical preparations.

**Verdict.** I accept T1–T9 at the stated mathematical scope. The fixed-setting controls are L1. The universal conclusions are L2 for this installation. I find no blocking error, disagreement with the result, or open proof obligation for those claims. T6 has a structural reduction, a discriminating relaxation, and a bounded finite conclusion. The last exclusion still needs the two finite domains in this proof. T9 has the required unrestricted quantifiers over calibration. Owner acceptance, disclosure of this review and preservation are separate decisions.

I was the sole independent non-author reviewer of the locked result. I reviewed the analytical arguments, the translation of the physical comparison, and the kernel evidence in one cycle. I had no role in producing the result. No author adjudicated these findings.

## Scientific revision and trust

I reviewed `research/joint-calibration-proof-914` at `fc3b24bf7d7fbd9d22fd736794d53adaaba9d8d4`, tree `f5381d2241fc556091be03d4e5a8df5761df2de2`. The GitHub commit, ref, draft head, single parent and path list in the recorded read-backs agree. For every one of the 18 additions under `verification/programmes/oi-qm/reconstruction/joint-calibration-proof-914/`, I compared the retrieved file with the added lines, recomputed the Git blob ID from the bytes, and verified SHA-256 against both the publication and locked manifests. The Lean digests also match `VERIFY.md`. The four document digests are below.

| Document | SHA-256 |
|---|---|
| SCOPE.md | `b0ed2d2fd5f86f4bd52c78c95b157a54c4c23d42c2233aad96a0f132e7891390` |
| ANALYSIS.md | `ba45c4d153c06db8bb9834a1dde50e6b70fd3161c22d18ed24f6ba4cb5807657` |
| RESULT.md | `7fc49e2589555641dd3be912971f168d87abd5a4ed3a62d653767bc883e1577e` |
| VERIFY.md | `75a1bd55be58dc5a90c376a1e15fc1afd8bc98d1b9241eefdf509c224a19b2e2` |

I checked the five F1-A documents SCOPE, PROOF, RELEASE, FEEDBACK and RESULT and the F1-A2 documents COVERAGE and RESULT against the draft's base tree. F1-A supplies the specification. Its arm, timing, witness and feedback arguments were checked against the actual definitions here. The earlier direct computation observed clearing under U. The earlier reconstruction excluded J and used conditions specific to J. Neither run, its counts, an earlier review, nor CI supplies a premise of this proof.

**Independent replay.** The repository pin matches Lean 4.33.0. I verified the x86-64 Linux release archive, 574,882,764 bytes, SHA-256 `4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c`. The extracted file set, file contents and symbolic link targets match the archive. Local ownership and modes differ. I checked the admitted version record and binary digest. The review output directory was absent before the first invocation. I used the metered binary once per file, sequentially, with `-j1 -M3000`, fresh outputs, and a sanitized import path containing only the new build and the pinned libraries. Each project import came from an earlier source in this replay. Std is the sole external import. The Bash procedure in `VERIFY.md` suffices for clean reproduction without private inputs.

| Order | Module | Wall seconds | Axiom reports |
|---:|---|---:|---:|
| 1 | Installation | 2.763 | 29 |
| 2 | Views | 5.605 | 38 |
| 3 | Witnesses | 0.802 | 16 |
| 4 | Ports | 2.297 | 29 |
| 5 | Exchange | 0.476 | 5 |
| 6 | Feedback | 0.481 | 3 |
| 7 | Release | 0.749 | 12 |
| 8 | Normalize | 1.348 | 5 |
| 9 | Repair | 2.140 | 9 |
| 10 | Delay | 1.652 | 8 |
| 11 | Projection | 0.841 | 6 |
| 12 | Clearing | 7.321 | 4 |
| 13 | Joint | 0.561 | 3 |
| 14 | Contrast | 1.731 | 6 |

All exits were zero. I saw no warnings, admissions, new axioms, unsafe proof injection, native decisions, external certificates or project cache dependencies. The replay took **28.767 Lean wall-seconds**, with peak resident memory 1,233,804 KiB. Every output matched the corresponding clean author output byte for byte. I checked the types and all 173 reports against the declarations and manifest.

| Reported dependencies | Count | Examples in namespace A3 |
|---|---:|---|
| None | 22 | `operations`, `Release.second_difference`, `Contrast.shortcut_fails` |
| `propext` | 76 | `Exclusion.aligned`, `Exclusion.unaligned`, `Nine.feedback`, `feedback`, `Contrast.single`, `Contrast.actual_value` |
| `propext, Quot.sound` | 14 | `t1` |
| `propext, Classical.choice, Quot.sound` | 61 | `t2` through `t9`, `Exclusion.projection`, `Exclusion.coverage`, `Nine.forced`, `clearing`, `no_final_read`, `Contrast.contrast` |

The report count refers to explicit queries. Eight scalar helpers in Normalize and seven supporting lemmas in Repair, including `eps_zero` and `coincides`, have no individual query. I inspected their statements, proofs and use in the reported reductions. The enclosing declarations report transitive dependencies. The principal results, reduction stages, coverage and final checks have explicit reports. I found no trust gap.

## Physical correspondence and controls

**T1.** The three paths share S and F as specified. There are fourteen sites, degree three at F, one at Y and two elsewhere. The separate adjacency, no-duplicate, degree and sum checks rule out a repeated operand or missing reciprocal contact. The source map and inverse assign the current at S to the first label and the lag at Y to the second. All other slots, thirteen currents and thirteen lags, are independently addressable by `Cal = Stock → Fin 5`. Both labels include zero. The modular operations agree with the field formulas. The pair order is current then lag. The whole step uses the old slice, subtracts the local lag and copies the old current. `t1` proves agreement with the labelled equations and uniqueness through cut 7.

**T2.** `R_iff` proves both directions for arbitrary targets, pooling all ordered input pairs. On a collision the target must agree. Agreement makes a decoder on attained views well defined and it extends to all pairs. For ignorance the other input is held fixed. The singleton count equation in `Independent` is the uniform conditional factorization with denominators cleared. For a deterministic history this means identical histories across the varied label. `prefix_X` and `prefix_Y` use the ordered joint sequence of both pairs at all earlier cuts. The early leak, pooled sum and lag-only fixtures give the required negative, negative and positive controls.

Both labels lie in one colour-plus-time sector, since the Y label is a lag. The opposite slot at a given calibration is fixed across attempts. Only a full-range target forces five disjoint nonempty relevant-slot classes to be singletons. The exact slot must then permute the target. Unique first paths carry the first symbol to both readers at 3. The lag at Y must enter its own current before traversing six edges to F. The proofs cover all cuts before 3 and 7, respectively. The archive reads at 4 and 6 use the preceding currents.

**T3 and T4.** In the original twelve-slot order the retention start is $(-1,1,-1,-1,-1,0,0,0,2,0,-2,0)$ with all other stock zero. It extracts to $(1,0,-1,0,1,0,2,2,0)$. The archive codes at 5 and 7 are $4+3r^3$ and $r$ for $r=g(x+1)+1$. Together with the first read and carried lags they prove H. The F views at 7 on $(0,1)$ and $(1,0)$ coincide at $(0,0)$. The all-zero stock instead gives $F_7=-y$, $H_5=-g(x)$ and $H_7=0$. It proves U, permits the archive read through 6, and has archive collision $(0,0)$ on inputs $(0,0)$ and $(1,0)$ at 7. The two opposite failures are proved directly.

## The restriction on release

**T5 in both directions.** I traced the nine coordinates from the original slices. In particular $D=(d2)_3$ precedes both influences. The incident currents and subtracted lags give $B=F_5$ and $A=(f2)_6+R_6$ independently of $y$. The map $e=(d1)_4$ permutes $x$, while $η=(d3)_4$ permutes $y$ independently of $x$. Equal extractions allow one invertible relabeling of the second input for every first input. The proofs of ignorance apply anew even if earlier constant values differ. No multiplicity or inverse lift is needed for the forward exclusion.

For necessity, the saturated read gives a common shifted response $W=F_7+D$. Once this commonality holds, surjectivity of $e$ suffices to locate the row for $k=g(W(0))$. Inverting there forces $A=e=k$ and determines $W$ everywhere. At the other rows the probes $-e,-k$ give a second difference $6(B-D)g(k-e)^2$. Its coefficient is nonzero in this field. Cancellation is used only off the eligible row. Thus `release_necessary` gives constant $A=k$ and $B=D$ for $e≠k$. For sufficiency the involution gives $F_7=g(k+η)-D$ even at $e=k$, and `release_sufficient` recovers U including P and ignorance. Injectivity gives exactly one eligible input. It need never deviate. `Release.free_value` confirms that the final equation alone allows any exceptional value.

**T6 from U.** Only the assumed failure of clearing turns eligibility into a true singleton. The exact support test compares $M+T$ with $d$. Subtracting $D$ from $B$ introduces no division. The regular return uses $M+T=d$. The exceptional return uses $M+T+e=g(f+B)$ with the actual $B$. The following checks are decisive.

1. Shifting by $q,z$ preserves the exception after relabeling. The scale is one for $v=z$ and $v-z$ otherwise. Both nonzero scales preserve the equations with inverse factors on the odd cuts. Both normalized alignments $v=0,1$ survive. No archive success, port inequality or injectivity of $j$ is assumed.
2. Every possible physical exception gives exactly one changed argument in the prediction on $r$. The missing value is the true image of that argument. In the identity case its next image is fixed. In a five-cycle the four unchanged successive arrows from the missing value end at the damaged argument. The centre test recovers the offsets for a nonidentity arm only. A compatible identity is retained without selecting its undetermined offset or imposing a return test. This safely includes every degenerate identity case.
3. For regular offsets $a=δ-f_*$ and $b=j-f_*$, any non-opposite pair fixes $g(f_*+D)=-(a+b)(a^2+b^2)$, including a zero operand. If every pair is opposite, a nonzero $f_*+D$ would exclude $δ=f$ at one regular input and hence everywhere by `Nine.delta_iff`. The two distinct regular offsets of twice that value and its negative would both force $j=f$. By `Nine.j_iff` this requires $s=u$ twice, impossible for a permutation. The zero fallback is therefore sound. `Nine.forced` explicitly replaces the unknown delay by zero on the reconstruction side.
4. `Exclusion.coverage` maps any contrary physical start to a passing triple. In the nonidentity case the reconstructed tuple uses the unique delay and the actual fifth response in the all-input test $A=e_*$. The implication only needs to retain every genuine exception. Kernel reduction rejects both complete domains of $5^3$ triples $(p,u,ℓ)$, including zeros. There is no quadratic branch, omitted root, additional calibration sweep or separate J campaign. Consequently `t6` and `clearing` identify $F_5=(d2)_3$ for every input under U.

**Analytical contrast.** I checked the first-contact cycles, offset formulas and both sign reductions in ANALYSIS §7. For $i=2$ the comparison at $s=u$ leaves $p^2=-1$, and the regular discrepancy is $p$. For $i=-2$ the repeated regular offset forces $p^2=p$, and the true exceptional discrepancy is $2+2p$. Neither vanishes on its stated domain. These sign calculations are analytical. The kernel independently covers the singleton family, the failure of the artificial completion, and the contrast with a freely prescribed $j$. The latter keeps the physical $δ$. Prescribing the return at the actual fifth value permits release in that relaxation, whereas the installed update cannot supply that function everywhere. This identifies a substantive role of the H return without demanding a readable H. It establishes no physical intervention or necessity claim across other apparatuses.

## Archive consequence and limits

**T7.** I checked both directions of the exchange along the chain from $H_7=B$ through $(h2)_6=T$, $γ=h$, $Z=P_2$, $β=r$, $Q_2=x$ and finally $z=v$. The shared operands, symmetric sums, lag subtraction and local involution suffice. The feedback proof is independent of clearing. Given uniform $B=D$, alignment makes the archive current constant, while misalignment omits $D$. Its lag is fixed. Neither case allows an exact final read even with no intermediate read requirement.

**T8 and T9.** `no_final_read` combines T6 and T7. This excludes J and is stronger than failure of uninterrupted retention alone. The printed final type is

~~~text
A3.t9 : (∃ c, H c) ∧ (∃ c, U c) ∧ ¬∃ c, H c ∧ U c
~~~

The two witnesses may differ. The last existential requires the same unrestricted calibration and deterministic trajectory for both duties over all inputs. No assumptions about preparation feasibility, normalization, candidate counts or externally checked data remain.

The proof does not determine resource minima, exact setting counts, residual partial information or a case-free general law. Global recoverability of the supplied two-slice rule is compatible with local failure. The preparation, deadlines and exact readout are model conditions. Stock renewal, implementation of a decoder, downstream use and a later independent choice remain outside the demonstration. The positive classical input law supplies no quantum measurement conclusion. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.

**Signed by Codex independent non-author reviewer `a3_fc3b_non_author` · 2026-12-18 08:09:33 UTC**
