# L2 unit plan BORN-NAT: under which conditions on the update and the preparations a non-monomial record action is possible (#1059)

Planning only. Owner direction (`amaybaum`, 2026-12-07, #914 comment 7483140555): "The successor should use Lean to investigate the general conditions under which nontrivial amplitude mixing becomes physically possible. Do not introduce quantum geometry merely to recover exponent 2." Successor to BORN-PHYS (branch `research/born-phys-1059-20261207` at `644b914f50673ac8d5f21d058b048957a8763afe`). Branch `research/born-nat-1059-20261207` from that head; `main` baseline `3bc7a92607d793196d4be94d2a38f09d34bff0d4`, against which the posit ledger is read. Record: `verification/programmes/oi-qm/born/born-nat-1059-20261207/`. No posit, manuscript, registry or `main` Lean change; execution needs owner authorization.

## 1. Goal link (§A.47)

Serves #1059 (Foundational) and #914 comment 7463668990's Q3. Decides which conditions on an update and a preparation set admit a non-monomial record action, and whether native rules outside N1/N2 meet them; it bears on H0 or W6 only through §6 Reach.

## 2. Starting point

BORN-PHYS: N1 (permutation rule) and N2 (Weil-covariant stabilizer rules, single-site fixed-rest preparations) admit no non-monomial action on graphs with $n\ge3$, by definition (`weilForm_eq_zero`). This unit removes those restrictions, seeks the general condition, and makes the definitional pre-check first (§6, K-reach).

Owner priorities (#914 comment 7483140555): non-additive dynamics (very high), preparations without single-site restrictions (very high), rounded nonlinear updates (high). They map to R1, R3 and R4; to H-prep's $g$ list with $|A|\le n-2$ and the record-selected preparations; and to R2. The same comment directs: "Do not introduce quantum geometry merely to recover exponent 2." The later direction (`amaybaum`, 2026-12-07, #914 comment 7483395021) adds: "Do not introduce new assumptions merely to make the mathematics converge toward quantum mechanics. If the underlying physical conditions produce a different operational theory, that is itself a scientific finding." A non-quantum operational theory, such as native noncontextual mixing or `exponent-other`, is therefore a finding on the same footing as a quantum one.

**Relation to CTRL-COH.** Owner direction (#914 comment 7483395021): "I would particularly emphasize the connection between BORN-NAT and CTRL-COH, since they may address two aspects of the same underlying physical mechanism." BORN-NAT asks under which conditions on the update and preparations a non-monomial record action is possible; CTRL-COH asks whether available operations generate continuous reversible transformations of K. The shared object is the effective action on K, and specifically its part outside the permutation maps of the record basis. Such an action is necessary for a positive result in either unit and sufficient for neither. Joint outcomes: both negative on a native class locate a common obstruction in its update or preparations; mixing without continuity means non-permutation actions at discrete angles only (finite non-permutation groups); continuity without mixing means a continuous action that leaves record mixing absent; both positive is a candidate common mechanism, still subject to the classical-realization caveat (G5, simplex-embeddability). The units share no assumptions: each keeps its own admission rule, and neither result is a premise of the other.

## 3. The native class (physical statement first)

**Readout.** One reading of site 0's current value at a chosen time $t$.

**Preparations (hypothesis H-prep, introduced and challenged).** *Physical property:* an observer prepares by constraining what it can touch. It controls a bounded accessible region $A$ and cannot set the remaining sites, which are left at maximal entropy given the constraint. *Mathematical form:* the uniform law on $\{x: g(x|_A)=c\}$. Here $A$ is a set of coordinates of $X$: a coordinate is a (site, slice) pair for R1 and R2 (slices $t-1$, $t$), a site for R3 and R4, and the Margolus phase of R3, which every preparation fixes. The constraint $g$ is one of: all values on $A$ fixed (cylinder); the sum over $A$ mod $q$; an equality pattern on a pair in $A$; or, as **record selection**, an H-prep law conditioned on site 0 having read $y$ one step earlier. A preparation set is $\mathcal P(A,g)=\{\mu_{A,g,c}\}_c$. Cylinders leaving exactly one site free are BORN-PHYS's fixed-rest preparations. They are run and reported separately, and the "without single-site restrictions" verdict uses $|A|\le n-2$ sites or the non-cylinder $g$. *Support:* mathematical: consistent; physical: motivated by finite capacity (ledger (xv)) and the maximal-entropy selection (ledger (iv)); empirical: none distinctive. Point laws enter only as controls.

**Rules** (finite search space, fixed now; phase space $|X|\le 729$). *Physical property common to R1–R4:* local, finite-range, deterministic update rules whose nonlinearity comes from the local map (R1, R4), from rounding (R2) or from block composition (R3). Support: mathematical, consistent; physical, motivated by (viii)–(ix) locality and finite capacity, with no independent motivation for any particular nonlinearity; empirical, none distinctive. Studied as mathematical objects; none adopted.
- **R1, second-order with nonlinear local map:** $x_i(t+1)=F(x_{i-1},x_{i+1})-x_i(t-1)$ over $\mathbb Z/2$ on $C_3,C_4$, all 16 maps $F$; and $F(x_{i-1},x_i,x_{i+1})$, all 256 maps, on $C_3$.
- **R2, rounded second-order:** $x(t+1)=\lfloor(\sum_{\rm nn}x(t)+a)/c\rfloor-x(t-1)\bmod q$ on representatives $0,\dots,q-1$, $a\in\{0,1\}$, $c\in\{2,3\}$; $q=3$ on $C_3$; $q\in\{4,5\}$ on the path $P_2$. Includes SM §4.2's rounded bijection form.
- **R3, block-permutation (Margolus):** $\mathbb Z/2$ on $C_4,C_6$, alternating pair partitions, one block bijection $\beta$ of $(\mathbb Z/2)^2$ (all 24).
- **R4, first-order nonlinear automaton:** all 256 elementary rules on $C_4,C_5,C_6$; reported on $X$ and on the eventual image.

**Posit departures (studied as mathematical objects; no posit changes).** R1 and R2 keep (xiii)'s second-order form ($F$ arbitrary). They depart from its linear §3.2 instance and from (x)'s wave rule, and R2 from SM §4.2's exact amplitude-scale invariance. Three-argument $F$ departs from (xi)'s second clause. R3 departs from (xiii), from (xi)'s first clause (translation by one site) and from its second clause (β reads the site's own value). R4 departs from (xiii) and, for rules that read the centre cell, from (xi)'s second clause. On its eventual image it is a bijection, consistent with (iii)'s eventual-image restriction; on $X$ it departs from bijectivity outside that scope, which (iii) treats as a representation choice. A result proposing a ledger change goes to the owner (§A.50 items 2 and 6).

**Admission rule (fixed in advance).** A model is `native` iff its rule is in R1–R4, its preparation set is a $\mathcal P(A,g)$ above, and its readout is the site-0 readout. Nothing is selected by reference to any record law, counting law or target statistic, and no state is solved for. A model whose rule, preparation or readout solves a condition on its record laws (Main §3.4's realizations, BORN-HM's NS models) is `fitted`. Any other model outside the class is `non-native`; `fitted` is a subclass of it. Extending the list after the first output makes a new unit.

## 4. Lean target (Hilbert-free)

One standalone file `BornNat.lean` (Mathlib only), over a field.

**Objects.** Finite $X$, a map $f:X\to X$, a readout $r:X\to R$, a preparation set $\mathcal P\subseteq k^X$. $V$ is the span of $\{f_\#^t\mu\}$; $N_X=\{v\in k^X:\ r_\#f_\#^tv=0\ \forall t\}$, $N=N_X\cap V$; $Q=V/N$ with the induced action $A$. For a realized record label $\lambda=(r f^tx)_{t}$ ($x\in X$), $Q_\lambda$ is the set of classes whose time-$t$ readout is a multiple of $\delta_{y_t}$ for all $t$. The record action is **record-monomial** iff $\sum_\lambda Q_\lambda=Q$ over realized labels. Then $AQ_\lambda\subseteq Q_{\sigma\lambda}$ with $\sigma$ the shift; the sum is reported as direct or not, and "monomial at the record level" is claimed only where it is direct. Labels not realized by any $x$ are not used.

**Targets** (directions separate, §A.34):
- **G1 (sufficiency).** If $1_{E_\lambda}\cdot V\subseteq V+N_X$ for every realized record-history atom $E_\lambda=\{x:(r f^tx)_t=\lambda\}$ (closure of the preparation span under record conditioning, modulo unreadable vectors), the action is record-monomial.
- **G2 (necessity).** The converse: record-monomial implies G1's condition. Open; the computation tests it on every instance.
- **G3 (reduction).** If $\mathcal P$ contains all point laws, G1's condition holds (N1). BORN-PHYS's L4 (readouts diagonal on $K$) is stated as a special case.
- **G4 (finite order).** For a bijection $f$, $A$ is invertible of finite order on $Q$ and permutes the finite generating set $\{[f_\#^t\mu]\}$; hence (Minkowski–Weyl, cited) the cone is polyhedral and its extreme rays are permuted.
- **G5 (classical case).** If $N=V\cap N_X=0$, the inclusion $Q\cong V\hookrightarrow k^X$ is a simplex embedding of the accessible fragment.

G4 is a definitional reachability fact (§6, K-reach), proved before the search: for a bijection `stochastic` is unreachable. G5 gives the `simplex-embeddable` sub-label without a linear program wherever $N=0$, and serves as that program's positive control.

## 5. Exact finite computation

For every native instance (rule × graph × $q$ × $(A,g)$): $V$, $N$, $Q$, $A$, the $Q_\lambda$ and G1's condition over $\mathbb Q$ by fraction-free elimination; extreme rays by exact rational feasibility; the §6 label.

## 6. Decision rule (preregistered)

Verdicts come from build exit status, `#print axioms` and exact outputs over green controls; otherwise void.

**Labels per instance.**
- `uninformative`: $\dim Q\le1$, or every preparation gives the same signature. Reported, and excluded from every other label.
- `monomial`.
- `classical-noisy`: non-monomial, $A$ invertible, cone simplicial ($A$ permutes a basis of rays whose readouts are not record-concentrated).
- `mixing`: non-monomial, $A$ invertible, cone non-simplicial. Sub-labelled first `simplex-embeddable` or `nonclassical`, by the exact linear program for simplex-embeddability of the accessible fragment (states: the cone; effects: the site-0 readouts at every time, and the unit) (Schmid et al. 2021; Selby et al. 2024).
- `stochastic`: non-monomial, $A$ not invertible on $Q$ (R4 on $X$ only; unreachable for bijections by G4).
- Any instance fitting none of these is a control failure (K-exhaust).
- For `mixing`, the **exponent analysis** at $p\in\{2,3,4\}$ and for each field $\mathbb F\in\{\mathbb R,\mathbb C\}$. The question is whether there are a finite set of amplitude vectors $a_i\in\mathbb F^m$, a linear $B$ and readout amplitude vectors such that, after one linear isomorphism of $Q$, the extreme rays are the $p$-th power images $a_i^{\otimes p/2}\otimes\bar a_i^{\otimes p/2}$ (even $p$, $\mathbb C$) or $a_i^{\otimes p}$ symmetrized ($\mathbb R$), $A$ is the induced map of $B$, and every site-0 readout effect is a non-negative sum of the dual $p$-th power functionals. This is decided by exact spectral and dimension conditions, then explicit construction; otherwise `undecided`. The case $p=1$ holds for every model and is not a label. Exactly $\{2\}$ and not generic (K-generic): `Born-type candidate`; exactly one $p\ne2$ and not generic: `exponent-other`; none: `non-Born rule`; several, or generic: `represents`.

**Unit verdict (precedence).** Native `mixing`/`nonclassical` > native `mixing`/`simplex-embeddable` > native `stochastic` > native `classical-noisy` > `mixing-non-native-only` > `none in the class` (all native instances `monomial` or `uninformative`, and no family `reach-undetermined`) > `undecided`. Within `mixing`, sub-labels are reported as counts per family; the headline sub-label follows `Born-type candidate` > `exponent-other` > `non-Born rule` > `represents` > `undecided`.

**Controls.**
- **K-reach (two-sided; run first).** For each rule family and each label and sub-label of §6, record one of: (a) a witness instance of the same rule family, with any preparation set; (b) a proved unreachability lemma (G4: `stochastic` for bijections; the $p=1$ remark); (c) `reach-undetermined`. A native witness found outside the §3 grid is reported as an off-grid native instance with that flag and does not enter the unit verdict. A family whose native `mixing` is unreachable by (b), or whose reach is (c), does not count toward `none in the class`. Positive controls: the fitted 4-cycle shift ($X=\mathbb Z/4$, $f=x+1$, readout the identity, preparations the uniform laws on $\{x,x+1\}$) reads `mixing`, `simplex-embeddable`, with exponent sets $\{2\}$ over $\mathbb R$ and K-generic `generic`, so `represents`; a native `monomial` instance reads `monomial`.
- **K-red (N1/N2 reduce).** N1 with point laws: `monomial` (G3). BORN-PHYS's N2 instances with $V$ taken as the span of the point laws on the orbit of each state's support (BORN-PHYS's object $K$): `monomial` (G3, L4). The same instances with $V$ the span of their laws, which is BORN-NAT's object, are reported as instances and are not a control. A quantum model enters only through its record laws: $Q$ is the span of the signatures $(p_\mu(t+s,\cdot))_t$ over preparations $\mu$ and delays $s$, with $A$ the shift. The $(3,2)$ Weil model enters K-hand only.
- **K-hand.** (i) Replace 2 by $r\in\{1,3,4\}$ wherever it appears in an encoding or readout; a route giving $r$ for each $r$ is `represents`. (ii) A route needing unitarity or an inner product is `kinematic-2`. (iii) Positive controls: the rebit square (K-reach's 4-cycle; $a_k=(\cos k\pi/4,\sin k\pi/4)$, $B$ the rotation by $\pi/4$) is exactly $p=2$ representable over $\mathbb R$ by explicit construction; BORN-MIX's B-b1 reads `kinematic-2`; the fine-graining embedding reads `represents`; the $(3,2)$ Weil model reads `kinematic-2` (its $Q$-label is reported, not expected).
- **K-generic.** For each `mixing` instance and each $p$ at which it is representable, draw 20 random rational configurations with the same $\dim Q$, the same number of extreme rays, and a finite-order linear map with the same spectrum permuting them with the same cycle type (fixed seed). If at least one is representable at the same $p$ and field, the label at that $p$ is `generic`, which reads `represents`. Control check: the rebit square must read `generic` at $p=2$ (every 4-ray cone in $\mathbb R^3$ is linearly a rebit square), and a non-generic case must be exhibited, or the control is void.
- **K-G.** On every instance, G1's condition true and the classification non-monomial is a control failure (G1 is kernel-checked, so the implementation is at fault). The classification monomial with G1's condition false is a G2 counterexample, which is reported and then refutes G2.
- **K-exact.** Ranks over $\mathbb Q$ agree with ranks modulo two primes. Every extreme-ray, simplex-embeddability and representability decision carries an exact rational certificate (a feasible point, or a Farkas dual), which an independent checker re-verifies.

**Verdict template.** "On [class], the native interface supplies [no non-monomial action / a classical-noisy one / a stochastic one / a polytope mixing action, simplex-embeddable: yes/no, exponent: … / only non-native ones]; G1: proved; G2: [proved / open / refuted at instance]; reach: [per family]."

**Reach.** Only a native `Born-type candidate` without `kinematic-2` or `represents` bears on H0 or W6, conditionally on Main §3.1's open conditions. By G4 exact Born geometry cannot occur at finite size; comparison with a non-polyhedral cone is asymptotic and outside this unit. `stochastic`, `exponent-other` and `non-Born rule` are findings about OI's effective rule. Negative labels close routes only for the stated class.

## 7. Method, first check, stops, resources

Lean-first (§A.47 item 5): G4, G5, then G1, G3; computation where Lean is not apt.
- **First check (minutes).** K-reach, K-red, and R3 on $C_4$ with all 24 $\beta$ and every $(A,g)$.
- **Literature (Step 4).** Heller 1965, Jaeger 2000 (minimal linear realizations); Spekkens 2007; Barrett 2007; Masanes–Müller 2011; Galley–Masanes 2017; Toffoli–Margolus 1987; 't Hooft 2016; Wetterich 2010; Lamperti 1958; Schmid–Selby–Wolfe–Kunjwal–Spekkens 2021; Selby et al. 2024 (linear program for simplex-embeddability); Shahandeh 2021.
- **Hard stops.** A failed control; Lean beyond 900 lines (gap named); axioms beyond `propext`, `Classical.choice`, `Quot.sound`; any `sorry`, `admit` or `native_decide`; free disk below 500 MB; a contradiction with §8; a hypothesis outside §3; an outcome altering the posit ledger (§A.50 item 2); a step outside authorization; the compute limits below.
- **Resources.** Lean via `flock <lock-dir>/lean.lock lake env lean <file>` against the shared prebuilt Mathlib; never download Mathlib. Python under `nice`. Instances are reduced by symmetry: ECA reflection and complement classes (88), graph automorphisms, and $c$-orbits. The reduced count is printed before the run. Per-instance limit: 60 s, after which the instance is `undecided`. Total CPU at most 6 h. Exceeding either limit, or a reduced count above $2\times10^4$, is a stop that publishes partial state, and the stop is reported. One writer, one independent non-author result review, no dispatch, no merge, no premise adoption.

## 8. Preserved results (controls)

Main §3.1, §3.4; every BORN-EXP to BORN-PHYS theorem and exact output.

## 9. Scope and §A.42 item 8

**Scope.** Finite $X$; the listed rules, graphs, alphabets and preparation lists; single-site readout at one time.

| Reference | Used for | Classification |
|-|-|-|
| BORN-PHYS `644b914f` | L4, `weilForm_eq_zero`, N1/N2 instances, $(3,2)$ model (K-red, K-hand) | support off `main`: this record lands only with or after it |
| BORN-HM `4cffd46a`; BORN-W6-SYMP `270b4d8d`; BORN-WINDOW `0ac00a90`, BORN-GRAPH `13ded97a`, BORN-PARITY-LEAN `2df2c34a` | inherited through BORN-PHYS; NS models as fitted instances | support off `main`: same |
| BORN-MIX `RESULT.md` §4 | K-hand (iii) object | support on `main`; model-reviewed, not established; never a premise (§A.46 item 7) |
| born-exp-lean on `main` (`dedf1e52`) | §8 preserved results: the even-exponent exclusion | support on `main`; the branch is provenance |
| Main posit ledger ((iii), (x), (xi), (xiii); (iii) as worded at `3bc7a926`) and SM §4.2 on `main` (`3bc7a926`) | posit departures; rounded rule form | support on `main` |
| #914 comments 7483140555, 7483395021, 7463668990 | direction, goal | provenance |

**Assumption most likely wrong.** H-prep's maximal entropy outside $A$; a favourable label is pressure-tested against K-hand and K-reach first (§A.31).
