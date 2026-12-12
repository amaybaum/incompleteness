# BORN-PHYS: result

**Standing.** Execution of the unit plan `PLAN.md` in this directory, the text posted at #1059 comment 7480676732 without its posting preface. Branch `research/born-phys-1059-20261207`, from the BORN-HM head `4cffd46a374d39f917ac0ee2865ab4ecf0e97944`, whose directories are unchanged. Not merged. Kernel proofs in Lean 4 with Mathlib, exact finite computation and short paper arguments. Model-written. One independent non-author result review returned ACCEPT WITH FIXES; its fixes are applied in this head. Nothing here is established (§A.46 items 1 and 7). No premise is adopted, and no manuscript, posit-ledger entry, registry, `OIBridge` module or record outside this directory is changed.

**Authorization.** Owner decision recorded at #914 comment 7480887767 and #1059 comment 7480888317 (`amaybaum`, 2026-12-07): answer "Execute (Recommended)", option text "Run the plan as posted on #1059, with one independent result review and no merge or premise adoption." The run stopped once on free disk below 500 MB; resumption past that stop was approved by the owner at #914 comment 7482199278 (`amaybaum`, 2026-12-07).

**Goal link (§A.47).** As in the plan: #1059 (Foundational), #914 comment 7463668990's Q3. The unit decides whether the native interface supplies a non-monomial action on records. Lane criterion (owner, quoted in the plan): "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule." It is not met (§7).

**Support off `main` (§A.42 item 8).**

| Reference | Used for | Classification |
|-|-|-|
| BORN-HM, `born-hm-1059-20261207/` at `4cffd46a` | FH (`fh`, `fh_graph`, `C4_fh`), `twin-iff`, the NS construction and its $K_{1,3}$ instance (K-prior) | support off `main`: this record lands only with or after it |
| BORN-W6-SYMP, `born-w6-symp-1059-20261206/` at `270b4d8d` | DQ (i), DQ (ii) (full HM), T1's argument, T5's clock register, the $(3,2)$ model (K-pos) | support off `main`: same landing condition |
| BORN-WINDOW `0ac00a90`, BORN-GRAPH `13ded97a`, BORN-PARITY-LEAN `2df2c34a` | imported by BORN-HM's kernel file, which FH lives in | support off `main`: same landing condition |
| BORN-MIX `RESULT.md` §4 (B-a, B-b1, B-b2) | answer (a) and the verdict's second clause (B-a, B-b1); B-b1 is also K-hand (iii)'s object | support on `main`; model-reviewed, not established; answer (a) and that clause carry its status (§A.46 item 7) |
| born-exp-lean on `main` (`dedf1e52`) | preserved results (plan §8): the even-exponent exclusion | support on `main`; the branch is provenance |
| `OIBridge/LiftSource.lean` on `main` | `reversibleExtension_conj_monomial`, compared with L4 and not used | provenance |
| #914 comments 7480887767, 7482199278, 7479733543, 7479834483, 7463668990; #1059 comments 7480676732, 7480888317 | authorization, resumption, direction, goal, plan text | provenance |

`BornPhys.lean` imports Mathlib only.

**Notation.** As in BORN-HM and BORN-W6-SYMP: graph adjacency $A$ on $n$ sites, $V=(\mathbb Z/q)^{2n}$ with points $x=(p,c)$, update $M(p,c)=(c,Ac-p)$ of period $P$, slice $C_t=(0\,|\,I)M^t$, $D_i$ the directions at site $i$, $\ell_t=\bigcap_iC_tD_i$, pinned modules $N_i^{01}$, $K_i$ one round of the refinement, $\ell^K_t=\bigcap_iC_tK_i$. For a model, $Q_t(y)=U^{-t}P_yU^t$, $S$ the support of the free state, $K=\bigvee_mU^mS$, and $K_x$ the joint eigenspace of label $x$ (every $Q_t(y)$ acts as $[y=C_tx]$).

**Definitions fixed before the run** (in `comp/classify.py` and the header of `comp/cp6.py`, committed with the first check, before the full run).
- *Record-monomial.* The joint eigenspaces $K_x$ span $K$ and $U$ maps each into a single one. If the readouts do not commute on $K$, there is no record decomposition and the model is non-monomial. A record action given as a matrix $R$ on records is monomial when every column has one nonzero entry, `nonmonomial-stochastic` when it is otherwise entrywise non-negative with column sums 1, and non-monomial otherwise.
- *Native class tested.* (N1) the classical permutation rule: $U|x\rangle=|Mx\rangle$ with point and counting states; (N2) the Weil-covariant stabilizer rule: $U$ is the Weil operator of an $M$-invariant alternating form $\Omega$ on $V$, the readouts are the eigenprojections of the Weyl operators of the slice functionals, and each preparation's state is the stabilizer state of its deterministic coordinate functionals. Neither rule takes a counting law or a pinned module as input. A model is `fitted` when its construction takes such an input.
- *Fitted class.* BORN-HM's NS models, with states Fourier-rotated on the lines $z+\mathbb Zw$ for $w\in\bigcap_iN_i^{01}$, completed to all times by a clock register: $H=\mathbb C^V\otimes\mathbb C^P$, $U|z,j\rangle=|Mz,j+1\bmod P\rangle$, with the readout of sector $j$ classical for $j\in\{0,1\}$ and Fourier-rotated otherwise.
- *K-hand.* A route is the set of readout exponents $p\in\{1,2,3,4\}$ for which its conclusion holds, as a function of the exponent $e$ written into encoding, embedding norm or readout and the exponent $k$ of the kinematics. The route is `represents` if $f(r,2)=\{r\}$ for $r\in\{1,3,4\}$, else `kinematic-2` if $f(2,r)\neq\{2\}$ for some such $r$, else `independent`.
- *D4 precedence.* First, a native non-monomial model gives `nonmonomial-stochastic`, `exponent-other` or `nonmonomial-native`. Otherwise a fitted non-monomial model gives `nonmonomial-fitted-only`. Otherwise all instances `monomial-forced` gives `monomial-forced`. Otherwise `undecided`.

## Files

| Path | Content |
|-|-|
| `PLAN.md` | the plan text |
| `lean/BornPhys.lean` | 295 lines; imports Mathlib; namespace `BornPhys` |
| `lean/BornPhys.out` | its output: 7 `#print axioms` lines |
| `comp/physalg.py` | exact arithmetic over $\mathbb Z/q$ and $\mathbb Q(\zeta_q)$, the graph dynamics, pinned modules and refinement |
| `comp/classify.py` | the record classifier, the K-hand route classifier and the D4 precedence |
| `comp/cp6.py` | C-P6, K-mono, K-hand (iii), K-pos, K-prior |
| `comp/first.out` | the plan's first check (`python3 cp6.py first`) |
| `comp/phys.out` | the full run (`python3 cp6.py full`) |

SHA-256 of these files is listed in §8.

***

## 1. Verdicts

`lean/BornPhys.lean` compiles with exit status 0 and no output beyond the 7 `#print axioms` lines, each reading `[propext, Classical.choice, Quot.sound]`. It contains no `sorry`, `admit`, `native_decide` or added axiom. `comp/phys.out` ends with `controls green: True`. All preregistered controls are green (§3).

**D4: `nonmonomial-fitted-only`** (`phys.out`, by the precedence above).

Generated verdict, by the plan's template: "On C4, C5, C6, $K_{1,3}$, $K_{3,3}$ and the cube at $q=3,5$, with the native class taken as N1 and N2 and the preparations free at a nonempty site set, the native interface supplies only fitted non-monomial actions, found on $K_{1,3}$ (`blockMonomial_of_diag`, `blockMonomial_of_diag_S`, `weilForm_eq_zero`); RS, TY, NC and EN select the exponent only through the cited kinematic assumption: the $\ell^2$ (unitary) kinematics in B-b1, the embedding norm in the fine-graining route, and the inner product defining the contexts in Gleason's theorem."

Per instance (`phys.out`):

| Graph | $q$ | $P$ | times $t<P$ with $\ell^K_t\neq0$ | $\dim\bigcap_iN_i^{01}$ | admissible $\Omega$ | label |
|-|-|-|-|-|-|-|
| C4 | 3, 5 | 12, 20 | none | 0 | 0 | `monomial-forced` (composition on paper; decomposition assumed) |
| C5 | 3 | 15 | 2, 4, 5, 9, 10, 12 | 0 | 0 | open at every listed time |
| C5 | 5 | 25 | 2, 4, 5, 7, 9, 10, 14, 15, 17, 19, 20, 22 | 0 | 0 | open at every listed time |
| C6 | 3, 5 | 18, 30 | none | 0 | 0 | `monomial-forced` (composition on paper) |
| $K_{1,3}$ | 3, 5 | 12, 12 | 1, 2, 3, 4, 5, 7, 8, 9, 10, 11 | 1 | 0 | `nonmonomial-fitted` at every listed $t\ge2$; $t=1$ lies in the window |
| $K_{3,3}$ | 3, 5 | 12, 20 | none | 0 | 0 | `monomial-forced` (composition on paper) |
| cube | 3, 5 | 12, 30 | none | 0 | 0 | `monomial-forced` (composition on paper) |

How each column is used:
- *Native class.* On every instance the space of $M$-invariant alternating forms is nonzero (dimension 6 to 22), and its admissible part is 0. So under N2, $\Omega=0$, every Weyl operator commutes, every readout is diagonal on $K$, and `blockMonomial_of_diag` makes the model record-monomial. Its record action is the permutation $x\mapsto Mx$ of $V$, which is non-negative and monomial. N1 is the same permutation. No native model is non-negative and non-monomial, so `nonmonomial-stochastic` is not assigned.
- *Fitted models.* On $K_{1,3}$, $w=(e_{\rm centre},0)$ spans $\bigcap_iN_i^{01}$. At every listed $t\ge2$ the NS clock model meets DQ (i) at every time and full HM by the paper NS argument of §2, with the exact criterion checks of `phys.out` (and exact enumeration of single-site fibres at $s=0,1$ for $q=3$). The clock model is not built as a matrix, and the entry `DQ (i)+HM exact: True` in `phys.out` is the conjunction of those checks. Its readouts at times 1 and $t$ do not commute on $|0\rangle$ in sector 0, with $\langle0|Q_t(C_t0)|0\rangle=1/q$, so it is non-monomial and has no record basis.
- *C5.* Here $\bigcap_iN_i^{01}=0$, so NS does not apply, and whether any model meets full HM with a non-diagonal readout at these times is open. It is BORN-HM's open item "sharpness beyond NS".
- *`monomial-forced`.* On the instances with $\ell^K_t=0$ at every $t$, FH (BORN-HM) makes every readout act on each $S_x$ as $[y=C_tx]$, under `hm2` and `det` at every time. These enter from full HM and DQ (i) through BORN-W6-SYMP's paper links. On C6, $K_{3,3}$ and the cube FH applies through `fh_graph`; on C4 it applies through `C4_fh`, where the $\{0,1\}$-diagonal decomposition is assumed, not derived. `blockMonomial_of_diag_S` then makes $U$ block-monomial on $K$. The composition of the two is a paper step, not kernel-checked: FH's per-time conclusion, taken at every $t<P$, supplies `hSx`. The label holds for models meeting full HM and DQ (i), whose trace rule carries $p=2$.

**Scope of the native negative.** On every listed instance the negative for the native class follows from the definitions of N1 and N2, before the dynamics is evaluated. N1 is the permutation $x\mapsto Mx$ of $V$, so it is record-monomial by definition. Under N2, each single-site preparation makes every coordinate functional off its free site deterministic, so $\Omega$ vanishes on every coordinate pair that avoids some site. With $n\ge3$ that is every pair, and `weilForm_eq_zero` gives $\Omega=0$ whatever the graph, $q$ or $M$. Every listed graph has $n\ge4$. In `omega_spaces` these rows alone have full rank on each instance, and the $M$-invariance rows do not affect the result. Within N1 and N2, `nonmonomial-native`, `nonmonomial-stochastic` and `exponent-other` were therefore unreachable on the listed instances. K-pos shows that the admissibility routine can return a nonzero form only at $n=2$. The D4 label records that N1 and N2 admit no non-monomial action on these graphs and that fitted ones exist on $K_{1,3}$. It does not reach native rules outside N1 and N2, and it does not show that no native non-monomial action exists.

**Answers to the plan's question.**
- (a) No §3 candidate forces an exponent beyond native preparations, by the cited results (BORN-MIX B-a and B-b1, the fine-graining criterion of plan §3) and the frame-function paper lemma (§2). These are cited, not re-proved here. On the listed instances N1 and N2 supply no non-monomial action, which is where every exponent route meets.
- (b) Of the routes examined (B-b1, the fine-graining embedding, the DQ models), each that selects $p=2$ does so through kinematics. B-b1 reads `kinematic-2` and the fine-graining embedding reads `represents`. Every DQ model reads `kinematic-2` by construction, the native $(3,2)$ Weil model and the fitted NS models included.
- (c) Within N1 and N2, with the single-site preparations, no non-monomial action exists on any graph with three or more sites. This follows from the definitions (N1 is a permutation; N2 forces $\Omega=0$ by `weilForm_eq_zero` and the paper admissibility link), not from the graph dynamics. Native rules outside N1 and N2 are not tested.
- (d) Within N1 and N2 no non-quantum effective rule is supplied either: the record action is the permutation $x\mapsto Mx$ of $V$, which is neither `nonmonomial-stochastic` nor `exponent-other` nor `non-Born-rule`. Outside N1 and N2 the question is open.

**Reach.** Negative labels close routes only for the stated class: N1 and N2, the listed graphs, $q\in\{3,5\}$, the additive odd-prime fragment, and the preparations free at a nonempty site set. This bears on neither H0 nor W6: `nonmonomial-native` was not returned. A native rule outside N1 and N2, a non-additive or rounded update, or a preparation set without the single-site preparations is not reached.

## 2. Theorems

**Layer.** Kernel-checked formal proof (`lean/BornPhys.lean`, namespace `BornPhys`). The coefficients are any commutative ring and $H$ any module, with times indexed by $\mathbb N$.

| Kernel name | Statement |
|-|-|
| `JE`, `mem_JE` | The joint eigenspace of label $x$: $Q_t(y)v=[y=C_tx]\,v$ for all $t,y$. |
| `JE_map`, `JE_map_le`, `JE_map_pow_le` | From $Q_t(y)U=UQ_{t+1}(y)$ and $C_{t+1}x=C_t(Mx)$: $U$ maps $K_x$ into $K_{Mx}$, and $U^m$ maps it into $K_{M^mx}$. |
| `JE_indep` | With $x\mapsto(C_0x,C_1x)$ injective, the joint eigenspaces are independent. |
| `blockMonomial_of_diag` | **L4.** If $K$ is $U$-invariant and $K=\bigvee_x(K\cap K_x)$ (every readout diagonal on $K$), then the blocks $K\cap K_x$ are independent, span $K$, and $U$ maps each into the block of $Mx$: monomial at the record level, arbitrary inside blocks. |
| `orbitSpan`, `le_orbitSpan`, `orbitSpan_invariant` | $\bigvee_mU^mS$, which contains $S$ and is $U$-invariant. |
| `diag_on_K_of_diag_on_S` | If $S=\bigvee_xS_x$ with every readout diagonal on each $S_x$ ($S_x\le K_x$), then $\bigvee_mU^mS$ is spanned by its joint eigenvectors. |
| `blockMonomial_of_diag_S` | The two above together: under the same hypotheses, $U$ is block-monomial on $\bigvee_mU^mS$. |
| `weilForm_eq_zero` | With $n\ge3$, a bilinear form on $\mathrm{Fin}\,2\times\mathrm{Fin}\,n\to R$ that vanishes on every pair of coordinate vectors avoiding some common site is zero. |
| `nonvac` | **K-nonvac.** The classical permutation model on $\mathbb Z/3$ ($C_tx=x+t$, $x\mapsto x+1$, $S$ the span of one point function) has $K\cap K_0\neq0$ and $S\neq K$, and satisfies the conclusion of `blockMonomial_of_diag_S`. |

**Reuse.** `reversibleExtension_conj_monomial` (`OIBridge/LiftSource.lean`) is not used. It concludes a monomial conjugation from reversibility of a correlation-family channel extension in a fixed basis. L4 concludes block-monomiality from diagonality of the readouts, with arbitrary multiplicity inside blocks. The hypotheses are of different kinds, and neither theorem gives the other.

**Paper links.**
- *N2 admissibility* (T1's argument, BORN-W6-SYMP). A single-site preparation free at $i$ makes every coordinate functional $p_k,c_k$ with $k\neq i$ deterministic, and each of these is read at some time ($c_k$ at 0, $p_k$ at $P-1$). The state is then a common eigenvector of their Weyl operators, which forces $\Omega(f,g)=0$ for each such pair. By `weilForm_eq_zero`, $\Omega=0$ when $n\ge3$. The exact computation (`phys.out`) confirms this on each listed instance, with $M$-invariance and isotropy of the time-0 readouts added.
- *NS models.* Under a classical readout at $s$, a state rotated along $w$ has the fibre's counting law smeared along $C_sw$. That smeared law equals the counting law iff $C_sw\in C_sD_i$ for every free site $i$; for $s\in\{0,1\}$ this holds iff $w\in\bigcap_iN_i^{01}$. At rotated times the Born law equals the counting law because $W$ is unitary on each line. The states are linear in the fibre indicator, so every DQ (ii) relation holds. The clock register makes $U$ a permutation of $|z,j\rangle$ with these readouts.
- *Frame functions* (§3 NC, the plan's paper lemma). Let $\mathcal R$ be a finite family of contexts of projectors in which every projector lies in some context. Its frame functions $FF(\mathcal R)$ (non-negative weights summing to 1 on every context) form a polytope, since they are bounded by 1 and cut out by finitely many linear conditions. Suppose $\mathcal R$ contains two rank-one projectors $|a\rangle\langle a|,|b\rangle\langle b|$ with $0<|\langle a|b\rangle|<1$. Project the Born image $\{\Pi\mapsto\operatorname{tr}\rho\Pi\}$ to these two coordinates. The image of the pure states in $\mathrm{span}\{a,b\}$ is a filled ellipse $E$ not containing $0$. Every other state's pair is a multiple $s\in[0,1]$ of a point of $E$, so the projection is $\mathrm{conv}(E\cup\{0\})$, which has infinitely many extreme points. A linear image of a polytope has finitely many, so the Born image is not a polytope and is a proper subset of $FF(\mathcal R)$. NC on a finite family therefore does not single out Born weights; Gleason's theorem ($\dim\ge3$) and Busch's need the full projection lattice, which the inner product defines.

## 3. Controls

All green. They were preregistered in the plan (§6), and their implementation was fixed in `comp/classify.py` before the full run.

| Control | Check | Result |
|-|-|-|
| K-mono | One-site dynamics $M(p,c)=(c,-p)$ over $\mathbb Z/3$. The permutation model reads monomial (9 joint eigenspaces, each mapped into one). The Fourier-block model $U=\Pi_M(I_3\otimes F_3)$ reads non-monomial (readouts at times 0 and 2 do not commute). The column-stochastic record action $\begin{pmatrix}1/2&1/2&0\\1/2&1/2&0\\0&0&1\end{pmatrix}$ reads `nonmonomial-stochastic`. A cyclic permutation action reads monomial. On the listed instances the native record label is assigned from $\Omega=0$ through L4, and the fitted label from `ns_model`'s commutator witness; neither passes through `classify_unitary`, which K-mono and K-pos exercise. | green |
| K-hand (iii) | The fine-graining embedding yields $p=r$ for each $r\in\{1,2,3,4\}$: `represents`. B-b1 yields $\{2\}$ under (i) and $\{r\}$ under (ii): `kinematic-2`. The routes are the closed-form encodings in `classify.py`; the control checks the label rule on them, and the `independent` outcome is not exercised. | green |
| K-pos | $(3,2)$ Weil model, $\Omega=p_0\wedge c_1+p_1\wedge c_0$ on $\mathbb C^9$. Checks: $TT^\dagger=\lambda I$; $W(f)T=TW(fM)$ for all 81 $f$; $\Omega$ lies in the admissible space computed for the ring; DQ (i) holds with 0 failures over 19 preparations × 6 times × 9 outcomes. Classified non-monomial (readouts at times 0 and 1 do not commute), native, `kinematic-2`. | green |
| K-prior | BORN-HM's $K_{1,3}$ model ($q=3$, $t=5$, $w=(e_{\rm centre},0)$). Checks: $w$ in every $N_i^{01}$; exact enumeration of every single-site fibre at $s=0,1$ shows 0 failures; $\langle0|Q_5(C_50)|0\rangle=1/3$. Classified non-monomial, fitted. | green |
| K-nonvac | Kernel: `nonvac`. | green |
| Preserved results (plan §8) | The $\ell^K_t$ data reproduce BORN-HM: $\ell^K_t=0$ at every $t$ on C4, C6, $K_{3,3}$ and the cube; on C5 at $q=3$, $\ell^K_t=\ell_t\neq0$ at six times with $C_t\bigcap_iN_i^{01}=0$; on $K_{1,3}$ at $q=3$, $\ell_t=0\neq\ell^K_t$ exactly at $t=5,11$. K-pos reproduces BORN-W6-SYMP's $(3,2)$ model. No contradiction with Main §3.1, §3.4 or any BORN-EXP to BORN-HM result. | green |

**Pressure test (§A.31).** No label favourable to the framework was returned.
- The native-class negative was tested against K-pos. The admissibility computation admits the $(3,2)$ form at $n=2$, so the routine can return a nonzero form. At $n\ge3$ it cannot, because the single-site constraints alone cover every coordinate pair (`weilForm_eq_zero`). On the listed instances the native negative is therefore fixed by N2's definition, and no control can make it fail there (§1, scope of the native negative).

## 4. First check

`comp/first.out` (about 7 s): C-P6 on C5 and $K_{1,3}$ at $q=3$, K-mono and K-hand (iii), with all controls green.
- The native Weil class is trivial on both graphs.
- $K_{1,3}$ admits fitted non-monomial models.
- C5's times are open.

Because the native negative rests on the record-level step, the first check selected L4 for formalization first. The full C-P6 run followed it.

## 5. Discrepancies with the plan

1. **Native class.** The plan gives Weil covariance as an example of a native rule. The run tests two stated rules, N1 and N2. A native rule outside them is not covered.
2. **$U$ for fitted models.** BORN-HM's models specify readouts at a window, with no $U$. Here they are completed by a clock register, as in BORN-W6-SYMP's T5, which gives DQ (i) at every time. BORN-W6-SYMP records that such a register makes "U non-monomial on K" a freedom of the model rather than a requirement of the counting laws. This is why the fitted/native distinction carries the content.
3. **Record classifier.** The plan does not define "non-monomial" when the readouts do not commute on $K$. The classifier reads that case as non-monomial with no record basis, so "non-negative on records" does not apply to it.
4. **L4's hypotheses.** Labels are injective on the window $(C_0x,C_1x)$, not on all times. This is a stronger hypothesis than the plan's injectivity of $x\mapsto(C_tx)_t$, so L4 is proved in a narrower setting. It holds for the graph dynamics, since $(C_0x,C_1x)=(c,Ac-p)$ determines $x$. Times are indexed by $\mathbb N$, and the coefficients are any commutative ring. "Every $Q_t$ diagonal on $K$" is stated as $K=\bigvee_x(K\cap K_x)$.
5. **Additions.** `JE_indep`, `diag_on_K_of_diag_on_S`, `blockMonomial_of_diag_S` and `weilForm_eq_zero` are not named in the plan. K-nonvac is a model on $\mathbb Z/3$, not on a listed graph.
6. **`monomial-forced`.** The composition of FH with `blockMonomial_of_diag_S` is a paper step (§1).
7. **DQ (i) of the fitted models.** It is checked by exact enumeration on $K_{1,3}$ at $q=3$. At $q=5$ it rests on the exact linear-algebra criterion and the paper reduction (§2).
8. **$K_{1,3}$ at $t=1$.** $\ell^K_1\neq0$, but $t=1$ lies in the window $T=\{0,1\}$, where the decomposition hypothesis makes the readout diagonal. No model is sought there.
9. **Literature (Step 4).** The plan's list is cited and no new search was made.
10. **Review.** One independent non-author result review returned ACCEPT WITH FIXES; its fixes are applied in this head.
11. **Interruption.** The run stopped on free disk below 500 MB before the first check. The plan text and `comp/physalg.py` were preserved as a checkpoint. `comp/classify.py` was rewritten, because its first write had failed. The resumption was approved by the owner (#914 comment 7482199278).

No other stop was reached:
- every control is green;
- no contradiction with §8 appeared;
- no hypothesis outside §3 was used;
- the Lean file has 295 lines, against the 800-line limit;
- nothing touches the posit ledger.

## 6. What the run exposed (§A.31)

- **ELABORATING (assumption-watch marker).** The native Weil class at $n\ge3$ collapses for a purely combinatorial reason: the single-site preparations' deterministic coordinate functionals cover every pair of coordinates. This is T1's and T3's mechanism, now a kernel lemma (`weilForm_eq_zero`). Every native non-monomial action in this class therefore needs a preparation set without the fixed-rest preparations. BORN-W6-SYMP's Lane 1 risk (whether fixed-rest preparations are native) is the exact point on which N2's verdict turns.
- **ELABORATING.** On $K_{1,3}$ at $q=3,5$ (exact checks, with fibre enumeration at $q=3$), and in general by the paper NS argument of §2, a clock register gives a model whose readouts do not commute on $K$ whenever $\bigcap_iN_i^{01}\neq0$, at every time where $C_tw\neq0$. On $K_{1,3}$ this happens at nine of its twelve times, against two times ($\ell_t=0\neq\ell^K_t$) in BORN-HM's window question. The register's $U$ is a permutation of $|z,j\rangle$, and the non-monomiality is carried by the sector readouts, as BORN-W6-SYMP's T5 records. Record-level non-monomiality is therefore cheap in fitted models and carries no exponent information.
- **POSITIVE.** L4 needs neither unitarity nor an inner product: it holds over any commutative ring. Its record-level conclusion is independent of the kinematics, and so of the exponent, so K-hand's `kinematic-2` flag attaches to the DQ trace rule and not to L4.
- **CONFIRMING.** K-hand (iii) reproduces BORN-MIX's hidden assumption in B-b1 and the Barnum and Schlosshauer–Fine reading of the fine-graining route.

## 7. Lane criterion and open items

**Lane criterion: not met.** No outcome derives H0, W6 or the Born rule. Kernel theorems certify the implications, not the physical standing of full HM, DQ (i), the stabilizer rule or the fixed-rest preparations.

Open items:
- **C5.** Fitted models at times with $\ell^K_t\neq0$ and $C_t\bigcap_iN_i^{01}=0$ (BORN-HM's sharpness beyond NS).
- **Native rules outside N1 and N2.**
- **Preparation sets without single-site fixed-rest preparations.**
- **Even $q$, non-additive or rounded updates.**
- **A kernel proof of the composition FH with `blockMonomial_of_diag_S`.**

## 8. Recipe and digests

From the repository root at this record's commit, with the toolchain `leanprover/lean4:v4.33.0` and a built Mathlib (as in `verification/lean-mathlib`), and Python 3 (run with 3.13, standard library only). `lean` is the v4.33.0 binary.

```sh
cd verification/lean-mathlib
LP=$(ls -d "$PWD"/.lake/packages/*/.lake/build/lib/lean | paste -sd: -)
cd ../programmes/oi-qm/born/born-phys-1059-20261207/lean
LEAN_PATH="$LP" lean BornPhys.lean | cmp - BornPhys.out
cd ../comp
python3 cp6.py first | cmp - first.out
python3 cp6.py full | cmp - phys.out
```

Expected: each `cmp` prints nothing. `BornPhys.out` holds 7 lines of the form `'<name>' depends on axioms: [propext, Classical.choice, Quot.sound]`. The two Python runs take about 7 s and 9 s.

SHA-256:
- `PLAN.md` `75dccc5813004a10b848779af077f24294c0c5dcb28b8c80fabbe24a72605d2d`
- `lean/BornPhys.lean` `81ce0b3381b12735d685d53cc50fb3128a41183524ff9d1b07b44491c26f79e5`
- `lean/BornPhys.out` `6420d2cd0048aded3274629501719f21f7f9ffd1fac9f76d266ac54e9ce4d2e6`
- `comp/physalg.py` `dbbe70cd5fd132f46dc0e5beddf170aea98c0466ad965d265664f5ff927f7bad`
- `comp/classify.py` `a8e3086b2f5923dd58b779f66ebb26f7797a921a225e9ff39ee4fd2bbcb08567`
- `comp/cp6.py` `3daac7b38bd00ad875c496aaeb080b54710cd64fc5478e32175893925f3c25f7`
- `comp/first.out` `a6fdf1ea3b0eba94cd7569f0398e131b721a192e1cf17d110fa2e571efa7f5c6`
- `comp/phys.out` `6706605b694aebfacb3c26f3f41fbcf9d34f57f39de4a7400108b9b2ef6734e0`
