# The archive and the second write cannot both succeed here

**F1-A2 · #914 · Exact finite calculation · Author evidence for independent replay**

**Goal link (§A.47).** Does one preparation let the archive retain the first label through tick 7 while the actuator receives the second at 7? The two complete calculations return the empty set. The [individual witnesses](../archive-second-write-914/RESULT.md) still work. The proposed exclusion concerns this single installation under the [original service definitions](SCOPE.md). Independent review and matching replay are required before relying on the computational verdict.

## 1. Literal measurements

All counts in this section refer to **effective** settings. Each setting used all 25 ordered input pairs in one calibration. The direct method updated fourteen physical sites from two starting slices for seven ticks. It used the joint histories for prior ignorance and the full local pair at each cut for exact decoding across the other label. No input was discarded. A required pair shared by two different target labels defeats that read. A separate counter recorded each duty before applying any diagnostic filter.

| Duty | Effective settings |
|---|---:|
| P · both first records at tick 3 | 1,953,125 |
| H · P and uninterrupted archive readability through 7 | 3,100 |
| U · P and timely receipt of the second label at the actuator | 125 |
| J · H and U together | 0 |

The direct pass recorded 1,953,125 distinct consecutive settings, 1,953,125 full input masks and 48,828,125 trajectories with a successful extraction of all nine parameters on each. These totals exclude the fixed control attempts. The [coverage argument](COVERAGE.md) gives a bijection between the twelve relevant positions and the nine effective coordinates plus three free currents. For any fixed lift the remaining tail effect is a relabeling of the second input independent of the first. Thus each effective setting represents 125 assignments to the twelve positions with the same service decisions. The other fourteen slots lie in the separate sector. The number of lifts is distinct from the number of U settings.

## 2. Where joint service fails

The following **nested** counts use the order specified before the run. H and U above were also checked independently of these stages.

| Stage | Requirement added | Survive | Removed |
|---|---|---:|---:|
| 0 | Full effective domain | 1,953,125 | 0 |
| 1 | U | 125 | 1,953,000 |
| 2 | One first label with $F_5\ne D$ | 0 | 125 |
| 3 | Archive reads at 4 and 5 | 0 | 0 |
| 4 | Archive reads at 6 and 7 | 0 | 0 |

Here $F_5$ is the actuator current and $D=(d2)_3$ is an earlier delay-line value fixed by the preparation. The [release criterion](../archive-second-write-914/RELEASE.md) allows a deviation from $D$ only at the unique label for which $e=(d1)_4$ equals the constant arm sum $A=(f2)_6+R_6$. All 125 U settings passed this criterion, including constancy of $A$, independence from the second input at the relevant earlier cuts and bijectivity of $e$ in the first label. Each of the five labels was the permitted exception for 25 settings. **No setting used that exception.** In every U setting $F_5=D$ on all five first labels. The constant can depend on the calibration.

**Why this blocks the final archive read.** The [feedback identity](../archive-second-write-914/FEEDBACK.md) ties $H_7=F_5$ pointwise to a single port alignment $z=v$. In an aligned setting, $H_7$ must be constant at $D$. In an unaligned setting, it must miss $D$ everywhere. Neither can be a permutation of the five first labels. The independent lag at the archive cannot repair the collision. Thus the direct observation about U, combined with the prior identity, obstructs the archive at 7 even without imposing its intervening reads.

The second stage is the first empty **filter**. The restriction it detects is on the intermediate current at 5. This does not mean the archive must fail by 5. The all-zero release witness retains the archive through tick 6, using the lag at that cut, and loses its exact record at 7.

## 3. Independent reconstruction

The other implementation starts from necessary conditions for J. It uses no direct survivor list. A putative joint setting forces one exceptional input, both port inequalities and an even repair of the first archive map. See [the branch derivation](COVERAGE.md) and [the original reduction](../archive-second-write-914/RESULT.md). The three domains each contain 125 triples. Their visits do not count physical settings.

| Reconstruction | Visits | Wrong image counts | Wrong cycle type | Wrong repair branch | Still to test |
|---|---:|---:|---:|---:|---:|
| Nonidentity · $(p,u,\ell)$ | 125 | 81 | 28 | 0 | 16 |
| Identity with $m\ne0$ · $(p,u,\ell)$ | 125 | 81 | 28 | 16 | 0 |
| Identity with $m=0$ · $(p,u,D)$ | 125 | 70 | 40 | 15 | 0 |

Here $\ell=C+d$ and $m=j_*-f_*$ at the exceptional input. Neither identity branch reached an identity repair. The first two rows use the same triples with different eligibility conditions. The last row supplies $D$ and derives $\ell$.

Of the 16 nonidentity repairs with the right cycle type, one failed realization by the arm, and 14 of the other 15 repeated a value at $j=H_5$. The remaining normalized triple $(4,2,1)$ had proposed exceptional input 4. Its four regular correspondences from $j$ to $\delta$ admit only one permutation completion. That completion failed the involution test. No delay can implement the required conjugate of a reflection there.

No branch produced a complete candidate. Consequently no quadratic root case or final candidate check was exercised in production. No positive J expansion occurred either. The weight of this calculation rests on the complete early rejection record and branch arguments. It independently excludes J under those arguments. It does not independently count U or establish by itself that every U has $F_5=D$.

## 4. Checks and reproduction

- Both implementations passed the known physical U and H cases, including the opposite failures. For the retention setting the attempts $(x,y)=(0,1),(1,0)$ shared actuator pair $(0,0)$ at 7. For the release setting $(0,0),(1,0)$ shared archive pair $(0,0)$ there. Both implementations tested a pooled collision, a prefix leak and a lag-only record. The set comparator matched empty sets, caught a single member replacement and checked the index endpoints.
- The direct H and U intersection, direct J and final stage agreed exactly. The raw J bitmap equaled the expanded reconstruction bitmap byte for byte. Forward normalization of direct hits and the reconstructed representatives agreed by membership. Each set was empty. The expansion factor of 100 in COVERAGE applies only to a normalized J representative.
- [Replay instructions](REPLAY.md) and [source checksums](SOURCES.sha256) specify each command and encoding. The [direct counts](direct.json), [reconstruction counts](reduced.json), [complete branch trace](trace.json) and [set comparison](reconciliation.json) record the decisions. [Direct](direct-controls.json), [reduced](reduced-controls.json) and [comparison](reconcile-controls.json) controls precede production. [Output checksums](OUTPUTS.sha256) include regenerated bitmaps. Compare them from the fresh output directory against this source directory's manifest. The complete outputs, including the raw sets, must agree on independent replay.

## 5. Physical interpretation

**Supplied.** The fixed reciprocal graph, simultaneous two-slice update, self-inverse cube over five symbols, independent occupied inputs in the initial state, product stock, exact local reads and deadlines. Preparation of the calibrated stock is external to the calculation.

**Conditional consequence.** There is a conflict between two separately achievable duties under one common calibration and evolution. The arithmetic finding that U always gives $F_5=D$ is stronger than the abstract release criterion. The feedback relation explains why that finding prevents joint service. A structural proof of why every timely release suppresses the allowed exception would remove reliance on that part of the enumeration. The finite evidence identifies the target for such a proof. It does not supply one for other installations.

The global state retains the initial signals reversibly. The first records arrive physically at tick 3. Exact continued readability at H and timely second delivery at F are separately demonstrated. Failure of exact decoding need not erase all local information. No downstream act, later independently chosen signal, vacant-input control or repeated autonomous renewal was tested. No inference follows about arbitrary registers, all systems with this microscopic drive, OI in general or quantum incompatibility. These histories have an ordinary positive input law. No interference or Feynman composition mechanism was tested. Physical measurement sourcing remains **NOT PASSED**. P-C is unresolved.
