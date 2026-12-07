# BORN-NAT: result (halted at a failed control)

**Standing.** Execution of the unit plan `PLAN.md` in this directory, the text posted at #1059 comment 7483721994. Branch `research/born-nat-1059-20261207`, from the BORN-PHYS head `644b914f50673ac8d5f21d058b048957a8763afe`, whose directories are unchanged; `main` baseline `3bc7a92607d793196d4be94d2a38f09d34bff0d4`, at which the posit ledger of `papers/Main.md` (§4.5) was read. Not merged. Model-written; no independent result review has been made. Nothing here is established (§A.46 items 1 and 7). No premise is adopted, and no manuscript, posit-ledger entry, registry, `OIBridge` module or record outside this directory is changed.

**Authorization.** Owner decision recorded at #914 comment 7483759015 and #1059 comment 7483759862 (`amaybaum`, 2026-12-07): "Execute" for the plan posted at #1059 comment 7483721994.

**Halt.** The run stopped at the plan's hard stop "a failed control" (plan §7). The K-reach positive control on the fitted 4-cycle (plan §6), which the plan runs first, did not return its preregistered outcome. Continuing needs a recorded owner decision.

**Goal link (§A.47).** As in the plan: #1059 (Foundational), #914 comment 7463668990's Q3. The unit would decide which conditions on an update and a preparation set admit a non-monomial record action, and whether native rules outside N1/N2 meet them. The halted run decides neither question; it supplies G1, the sharp form of G2, G3, G4 and G5 in the kernel, and a defect in the plan's exponent-analysis controls (§3).

## Files

| Path | Content |
|-|-|
| `PLAN.md` | the plan text as posted |
| `lean/BornNat.lean` | 431 lines; imports Mathlib only; namespace `BornNat` |
| `lean/BornNat.out` | its output: 13 `#print axioms` lines |
| `comp/natalg.py` | exact label reduction, ranks over $\mathbb Q$ and modulo two primes, exact phase-I simplex, the §6 classifier, exponent-analysis rules |
| `comp/bornnat.py` | the first check in the plan's order (K-reach first) and the certificate export |
| `comp/natcheck.py` | independent certificate checker (imports neither of the two files above) |
| `comp/first.out` | output of `python3 bornnat.py first cert-first.json` |
| `comp/cert-first.json` | the exact certificates of the first check |
| `comp/check.out` | output of `python3 natcheck.py cert-first.json` |

## 1. Control lines and verdict

`lean/BornNat.lean` compiles with exit status 0 and no output beyond the 13 `#print axioms` lines, each reading `[propext, Classical.choice, Quot.sound]`. It contains no `sorry`, `admit`, `native_decide` or added axiom.

Control lines, verbatim from `comp/first.out`:

```
K-reach pos (fitted 4-cycle): dimQ=3 rank_mod=[3, 3] dimM=3 rays=4 label=mixing embed=simplex-embeddable
  exponent C p=2: no (L-eff: effect (0, 0) vanishes on rays [1, 2])
  exponent C p=4: no (L-d3)
  exponent R p=2: no (L-eff: effect (0, 0) vanishes on rays [1, 2])
  exponent R p=3: no (L-ind: rays [0, 1, 2, 3] dependent)
  exponent R p=4: no (L-d3)
  exponent sets: R=[] C=[] head=non-Born rule
  expected (plan): mixing, simplex-embeddable, exponent set {2} over R, K-generic generic, head represents
  label part: green; exponent part: FAILED; K-exact ranks: green
K-reach pos (fitted 4-cycle): FAILED
K-reach pos (native R3, C4, beta=id, cylinder on all sites): dimQ=2 rank_mod=[2, 2] label=monomial G1cond=True -> green
controls green: False
hard stop: a K-reach positive control failed; K-red, K-hand, K-generic, K-G, the remaining K-reach records and the R3 instances were not run; no verdict line
```

`comp/check.out` re-verifies every certificate in `cert-first.json` (dim $Q$, injectivity of the coordinates, each extreme-point Farkas certificate, the monomial flags, invertibility of $A$ on the mixing model, and each exponent-analysis certificate).

**Verdict: void.** The controls are not green, so no verdict line is generated (plan §6). No unit verdict, no label of any §3 instance and no reach record is asserted.

**Labels per instance.** Only the two K-reach control instances were classified.

| Instance | Class | $\dim Q$ | $\dim M$ | rays | label | sub-labels | G1 condition |
|-|-|-|-|-|-|-|-|
| 4-cycle shift, $X=\mathbb Z/4$, $f=x+1$, readout the identity, uniform laws on $\{x,x+1\}$ | `fitted` | 3 | 3 | 4 | `mixing` | `simplex-embeddable`; exponent sets $\emptyset$ over $\mathbb R$ and $\mathbb C$, `non-Born rule` | false |
| R3 on $C_4$, $\beta=\mathrm{id}$, cylinders on all four sites, both phases | `native` | 2 | 2 | 2 | `monomial` (direct) | none | true |

## 2. Theorems

**Layer.** Kernel-checked formal proof (`lean/BornNat.lean`), over any field $k$, with a finite configuration set $X$ and an arbitrary family of readouts $\rho:\tau\to X\to R$ (for a dynamics, $\rho_t=r\circ f^t$). $N_X$ is the set of vectors with every readout zero; $\mathrm{Conc}(l)$ the vectors whose readouts are concentrated on the history $l$; `RecMono V` is $V\le\big(\bigvee_{l\text{ realized}}V\cap\mathrm{Conc}(l)\big)+N_X$, i.e. $\sum_\lambda Q_\lambda=Q$; `Cond V` is G1's condition $1_{E_l}V\subseteq V+N_X$ for every realized $l$.

| Target | Direction | Kernel witness | Statement |
|-|-|-|-|
| G1 | `Cond` ⟹ `RecMono` | `g1` | for every subspace $V$, with no dynamics and no hypothesis on the readouts |
| G2 | `RecMono` ⟹ `Cond`, under independence | `g2_of_indep` | holds when the signatures $(\delta_{l_t})_t$ of the realized histories are linearly independent (`Indep`) |
| G2 | refuted in general | `exists_counter_of_not_indep` | if the signatures are dependent (and $\tau\neq\emptyset$), some $V$ is record-monomial and fails `Cond` |
| G2, sharp form | both directions | `g2_iff` (⟹ from `g2_of_indep`, ⟸ from `exists_counter_of_not_indep`) | `Indep` ⟺ every record-monomial $V$ satisfies `Cond` |
| G3 | one direction | `g3`, `g3_points` | a span closed under every restriction $1_{E_l}$ satisfies `Cond`; in particular the span of the point laws on any set $S\subseteq X$ ($S=X$: N1) |
| G4 | — | `g4_pow`, `g4_quot`, `g4_gen`, `NX_inv` | for a bijection $e$, the push-forward has order dividing `orderOf e` $>0$; the induced map on every quotient by an invariant subspace has finite order (hence is invertible); the orbit set of any preparation set is mapped onto itself; $N_X$ is invariant |
| G5 | $V\cap N_X=0$ ⟹ embedding | `g5` | the inclusion descends to $Q$, maps each state to itself, and reproduces every readout as the pairing with the $\{0,1\}$-valued response function of $\{x:\rho_tx=y\}$ |
| G5 | converse | `g5_iff` | the inclusion descends to $Q$ exactly when $V\cap N_X=0$ |
| L-eff core | — | `psd_eq_zero_of_span` | over $\mathbb R$ or $\mathbb C$, a positive semidefinite matrix whose quadratic form vanishes on a spanning family is zero |

G3 is not stated as a special case of BORN-PHYS's L4 in the kernel: L4 concerns readouts diagonal on a Hilbert-space subspace, G3 the classical analogue (V spanned by point laws). The two share the conclusion's form, and the plan's K-red use of L4 was not reached. Minkowski–Weyl (G4's polyhedrality) is cited and was not used.

**Paper links.**
- *Label reduction* (used by `natalg.py`). Readouts factor through the push-forward $m$ along the history map, and $m\circ f_\#=\sigma_\#\circ m$ with $\sigma$ the shift on realized histories. Hence $Q\cong\Phi(M)$ with $M=m(V)$ the $\sigma_\#$-span of the preparation masses and $\Phi$ a basis of the readout functionals; `RecMono` holds iff $\Phi(M)$ is spanned by the label columns $\Phi(e_l)$ it contains; `Cond` holds iff $\Phi(e_l)\in\Phi(M)$ for every $l$ in the support of $M$. Applied to the history model (finite, deterministic, of the same form), G5 gives `simplex-embeddable` whenever $\dim M=\dim Q$.
- *L-ind.* For $n\le p+1$ pairwise non-proportional $a_1,\dots,a_n$, the $p$-th powers are linearly independent (for each $i$, a product of $p$ linear forms vanishing at every $a_j$, $j\ne i$, and not at $a_i$, separates). The Hermitian form $a^{\otimes k}\otimes\bar a^{\otimes k}$ ($p=2k$) gives the same with $n\le k+1$, using the form times its conjugate.
- *L-d3.* Let $\dim Q=3$ with $n\ge4$ extreme rays represented at $p=2$, and $W$ the span of the amplitudes. If three amplitudes are independent, the span of their rank-one images is all of $Q$'s image and is diagonal in that basis, so every further rank-one element of it is proportional to one of the three, contradicting $n\ge4$. Hence $\dim W=2$ (real or complex), and any two distinct rays have amplitudes spanning $W$. Over $\mathbb R$, $p\ge3$ is excluded by L-ind ($4$ rays in $3$ dimensions are dependent). Over $\mathbb C$, $p=4$: the vectors $\nu_2(a_i)$ must lie in a 2-dimensional subspace by the same argument, while any three distinct $\nu_2(a_i)$ are independent by L-ind, which excludes $n\ge4$.
- *L-eff.* For even $p$, an effect $e=\sum_j\beta_j\langle b_j,\cdot\rangle^p$ with $\beta_j\ge0$ is a sum of nonnegative terms on the rays; if it vanishes on rays whose amplitudes span $W$, every $b_j$ with $\beta_j>0$ annihilates $W$ and $e=0$ on $Q$. At $p=2$ this is `psd_eq_zero_of_span` with $E=\sum_j\beta_jb_jb_j^*$. With L-d3, a nonzero effect vanishing on two distinct rays excludes $p=2$ over $\mathbb R$ and $\mathbb C$.
- *G2 counterexample with preparation laws* (by hand, not kernel-checked). $X=\{0,1\}^2$, $f(u,w)=(w,w)$, $r(u,w)=u$, preparations $\delta_{00},\delta_{11},\tfrac12(\delta_{01}+\delta_{10})$. Their span $V$ is $f_\#$-invariant, $\dim Q=2$, and $V$ is record-monomial ($[\tfrac12(\delta_{01}+\delta_{10})]=[\tfrac12(\delta_{00}+\delta_{11})]$). The functional $v\mapsto\mathrm{rd}_0(v)(0)-\mathrm{rd}_1(v)(0)$ vanishes on $V+N_X$ and equals $\tfrac12$ on $1_{E_{01}}\cdot\tfrac12(\delta_{01}+\delta_{10})=\tfrac12\delta_{01}$, so G1's condition fails. The map $f$ is not a bijection; whether G2 can fail for a bijection with probability preparations is open.

## 3. The failed control

The plan's K-reach positive control states that the fitted 4-cycle reads `mixing`, `simplex-embeddable`, "with exponent sets $\{2\}$ over $\mathbb R$ and K-generic `generic`, so `represents`". The first two parts are green. The third is not, under the plan's §6 definition of representability, which requires, besides the rays and $A$, that "every site-0 readout effect is a non-negative sum of the dual $p$-th power functionals".

On the 4-cycle, $Q$ is 3-dimensional with the four extreme rays $[\mu_x]$, $\mu_x$ uniform on $\{x,x+1\}$ (a square), and each readout effect $\delta_y$ at time 0 takes the values $\tfrac12,\tfrac12,0,0$ (cyclically) on them. It is nonzero and vanishes on two distinct rays, so by L-d3 and L-eff no representation exists at $p=2$ over $\mathbb R$ or $\mathbb C$; L-ind and L-d3 exclude $p=3,4$. The exponent sets are empty and the head reads `non-Born rule`. The checker re-verifies the zero pattern, the dependence and the counts from the model on $X$.

The same holds for the K-hand (iii) object, which the plan identifies with this model ("the rebit square (K-reach's 4-cycle; $a_k=(\cos k\pi/4,\sin k\pi/4)$, $B$ the rotation by $\pi/4$)"). Its amplitudes and $B$ represent the rays and $A$ at $p=2$; the readout effects of the 4-cycle are then the quadratic forms of indefinite matrices (for $y=1$, $\begin{pmatrix}1/2&1/4\\1/4&0\end{pmatrix}$ in the coordinates of $a_k$), not nonnegative sums of $\langle b,\cdot\rangle^2$. The square with these effects is the square-bit fragment.

The plan's K-generic control draws configurations from $\dim Q$, the number of rays and the spectrum and cycle type of $A$ only, with no effects, and states that every 4-ray cone in $\mathbb R^3$ "is linearly a rebit square". That reading of representability omits the effect clause. Under it the 4-cycle would read $\{2\}$ over $\mathbb R$ (rays and $A$ by the plan's construction; $p=3,4$ excluded by L-ind and L-d3); that reading was not run, and adopting it would amend §6. The plan's definition and its controls therefore disagree, and the disagreement decides whether this control passes.

## 4. Classification of findings (§A.31)

- **NEW.** The plan's exponent analysis, read as written, excludes every even exponent for a mixing fragment as soon as one nonzero readout effect vanishes on a set of rays whose amplitudes span the amplitude space (L-eff); with $\dim Q=3$ two such rays suffice (L-d3). The preregistered positive control of K-reach and the object of K-hand (iii) are of this kind and read `non-Born rule`. The effect clause and the effect-free K-generic draws cannot both hold as written.
- **NEW.** G2 is false in general and its sharp form is an iff: closure under record conditioning is necessary for every record-monomial subspace exactly when the realized record histories have linearly independent signatures (`g2_iff`). A counterexample with probability preparations and an invariant span exists for a non-bijective map (§2).
- **POSITIVE.** G1 holds over any field for any family of readouts, without dynamics, unitarity or an inner product; G5 is an iff for the inclusion embedding.
- **ELABORATING.** The label reduction makes every §6 quantity a computation on the realized-history system, and G5 applied to that system gives `simplex-embeddable` from $\dim M=\dim Q$ without a linear program; on the 4-cycle it does.

## 5. Open items

- **Owner decision on §6.** Whether representability includes the effect clause (then K-reach's and K-hand (iii)'s expected outcomes change) or not (then §6 is amended); either needs separate owner approval.
- Everything after K-reach's positive controls: the K-reach records per family, K-red, K-hand, K-generic, K-G over instances, the first-check R3 instances on $C_4$, and the full run.
- **Grid size (not computed).** Read with every coordinate subset $A$, equality patterns indexed by pairs and record selection applied to every base family, the §3 grid has about $2.2\times10^5$ instances before symmetry (R4 alone $256\times474$); the listed symmetries reduce it at most fourfold, which stays above the $2\times10^4$ stop. This is a paper count; the plan's reduced count was not printed, since the run halted before it.
- Record selection's form (conditioning at time $-1$ followed by one step) and R4's eventual-image preparations are not fixed by the plan and were not exercised.
- G2 for bijections with probability preparations.
- Simplex-embeddability by the linear program when $\dim M>\dim Q$, and an explicit-construction routine for exponent analysis (neither was needed or implemented).

## 6. Discrepancies with the plan

1. **Halt at the first control.** The plan's K-reach positive control returned exponent sets $\emptyset$, not $\{2\}$; per §7 the run stopped. No other control, no instance outside K-reach and no full run was executed, and the reduced count was not printed.
2. **Exponent analysis.** It is implemented as the three paper rules of §2 with certificates; no construction routine exists, so `yes` is never returned, and an instance not excluded by the rules would read `undecided`. On the 4-cycle every $(F,p)$ is excluded, so this does not affect the outcome.
3. **K-reach's native monomial instance.** R3 on $C_4$ with $\beta=\mathrm{id}$ and cylinders on all sites was chosen as the native `monomial` instance; the plan names none.
4. **G2.** Planned as an open converse to be tested by computation; it is refuted in the kernel and sharpened to `g2_iff`. The refutation in the kernel uses a subspace inside $N_X$; the counterexample with preparation laws is a paper example.
5. **G3 and L4.** L4 is not restated in the kernel (§2).
6. **Additions.** `NX_inv`, `g4_quot`, `g4_gen`, `g5_iff` and `psd_eq_zero_of_span` are not named in the plan.
7. **Literature (Step 4).** The plan's list is cited and no new search was made.
8. **Review.** No independent result review has been made.

No other stop was reached: the Lean file has 431 lines against the 900-line cap; the axioms are the three allowed; no hypothesis outside §3 was used; nothing touches the posit ledger; free disk stayed above 500 MB; total CPU was under one minute.

## 7. Support off `main` (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| BORN-PHYS, `born-phys-1059-20261207/` at `644b914f` | branch base; L4, `weilForm_eq_zero`, N1/N2 instances and the $(3,2)$ model for K-red and K-hand, none reached | provenance; the branch descends from it, so this record lands only with or after it |
| BORN-HM `4cffd46a`; BORN-W6-SYMP `270b4d8d`; BORN-WINDOW `0ac00a90`, BORN-GRAPH `13ded97a`, BORN-PARITY-LEAN `2df2c34a` | inherited through BORN-PHYS; not used | provenance |
| BORN-MIX `RESULT.md` §4 | K-hand (iii), not reached | provenance |
| born-exp-lean on `main` (`dedf1e52`) | plan §8 preserved results, not reached | provenance |
| Main posit ledger at `3bc7a926` (§4.5: (iii), (iv), (viii)–(xi), (xiii), (xv)) and SM §4.2 | plan §3 posit departures; read, no instance run | support on `main` for the plan's statements; this record states nothing from them |
| #914 comments 7483759015, 7483140555, 7483395021, 7463668990; #1059 comments 7483721994, 7483759862 | authorization, direction, goal, plan text | provenance |

`BornNat.lean` imports Mathlib only; the Python files use the standard library only.

## 8. Recipe and digests

From the repository root at this record's commit, with the toolchain `leanprover/lean4:v4.33.0` and a built Mathlib (as in `verification/lean-mathlib`), and Python 3 (run with 3.13).

```sh
cd verification/lean-mathlib
LP=$(ls -d "$PWD"/.lake/packages/*/.lake/build/lib/lean | paste -sd: -)
cd ../programmes/oi-qm/born/born-nat-1059-20261207/lean
LEAN_PATH="$LP" lean BornNat.lean | cmp - BornNat.out
cd ../comp
python3 bornnat.py first cert.json | cmp - first.out
cmp cert.json cert-first.json && rm cert.json
python3 natcheck.py cert-first.json | cmp - check.out
```

Expected: each `cmp` prints nothing. Each Python run takes under one second.

SHA-256:
- `PLAN.md` `b9b0d49237bad9d5c28d47ad4816d85b38aa87059eba983562f66c271fa3440b`
- `lean/BornNat.lean` `b86e5bd68e197f9fb595765623cbdca6a95c02026985914cb10deec40157803f`
- `lean/BornNat.out` `adc95ab0e207e4c48e6af4d044edfe712fe635ac7f78afa23b1d24e63a963633`
- `comp/natalg.py` `7c232752947086ead687597eb76b4d1f351e94b7f651d903f5623e66f8f35895`
- `comp/bornnat.py` `b6fd3003606bce52302aa4a94b7fa4f06c21a3f00665024d7b0e9579694f9795`
- `comp/natcheck.py` `71530882b402745da0a9dd14525b1baafc79f1394c809e5e6faba06bb8c3a609`
- `comp/first.out` `3069be1099929c467cac0a5e08894a39b3420a5773e0c4c5021fc49ff275ffc3`
- `comp/cert-first.json` `32a6e36435dac4b2244943e6c312f8337bfdc183d8ed997e8135c194a014ea09`
- `comp/check.out` `1aa1b50b83d2f0df21c887144741cd1a64771a2685d7b230fba4bcda854caab2`
