# BORN-NAT: result (resumed run, halted at a failed control)

**Standing.** This is the resumed execution of the unit plan `PLAN.md` in this directory, as amended by `amendments/AMEND-1.md`. The plan is the text posted at #1059 comment 7483721994.
- Branch `research/born-nat-1059-20261207`, from the BORN-PHYS head `644b914f50673ac8d5f21d058b048957a8763afe`. BORN-PHYS's directories are unchanged.
- `main` baseline `3bc7a92607d793196d4be94d2a38f09d34bff0d4`.
- The first run halted at the K-reach square's exponent control. Its report is `RESULT.md` at `43452c9b55688b67fa32e1725bc47a51bc6b17c7` (identical at `4ddfe80f`), with the stop report at #1059 comment 7484319986.
- Not merged. Model-written; no independent result review has been made. Nothing here is established (§A.46 items 1 and 7).
- No premise is adopted. No manuscript, posit-ledger entry, registry, `OIBridge` module or record outside this directory is changed.

**Authorization.** Owner decision recorded at #914 comment 7484828933 (`amaybaum`, 2026-12-07T14:17:03Z): "BORN-NAT: Approve resumption after the amended controls, preparation definitions and reduced search grid pass the targeted independent review." The run was started by the WP-2 writer under that record.

**Halt.** The run stopped at the plan's hard stop "a failed control" (plan §7). The amendment fixes the square's expected sub-label as `simplex-embeddable` (A2.1; plan §6 K-reach). Under the plan's own definition, the exact linear program for simplex-embeddability of the accessible fragment, the square reads `nonclassical`. The independent checker verifies the Farkas certificate, and it is verified by hand in §2. The controls are therefore not green, and no verdict line is generated. Continuing needs a recorded owner decision.

**Goal link (§A.47).** As in the plan: #1059 (Foundational), #914 comment 7463668990's Q3.
- The unit would decide which conditions on an update and a preparation set admit a non-monomial record action, and whether native rules outside N1/N2 meet them.
- The halted run decides neither question.
- It supplies two kernel results: the realized-history form of record-monomiality, and the refutation of G2 for a bijection with probability preparations.
- It also exposes a defect in the plan's use of G5 for the `simplex-embeddable` sub-label.

## Files

| Path | Content |
|-|-|
| `PLAN.md`, `amendments/AMEND-1.md` | the plan as posted; amendment 1 |
| `lean/BornNat.lean` | 645 lines: the 431 lines of `4ddfe80f` unchanged, then the A9 appendix; imports Mathlib only |
| `lean/BornNat.out` | its output: 15 `#print axioms` lines |
| `comp/natcore.py` | the resumed run's per-instance classification, built on `natalg.py`'s exact primitives |
| `comp/frag.py` | the exponent analysis of a fragment: exclusion rules L-ind, L-d3, L-eff; the A2.3 routine; closed-form certificates; K-generic draws (A2.5) |
| `comp/rules.py` | the rule families R1–R4 and the preparation sets of A4–A6 |
| `comp/run.py` | `controls`, `count`, `grid`, `summary` |
| `comp/check2.py` | the independent checker of the resumed run; imports none of `natalg.py`, `natcore.py`, `frag.py` |
| `comp/controls.out` | output of `python3 run.py controls` |
| `comp/natalg.py`, `bornnat.py`, `natcheck.py`, `first.out`, `cert-first.json`, `check.out` | the first run, unchanged |

## 1. Control lines and verdict

Every control except one reads green (`comp/controls.out`):
- K-reach: the square's label, exponent sets and head; the native monomial instance.
- K-red: N1 and N2, on $C_4$ and $K_{1,3}$.
- K-hand (i)–(iv): routes; the rebit fragment, plain and scrambled; the square; the calibration fragments $r=2,3,4$.
- The A2.3 routine controls: K5-int, K5-facet and K5-sharp.
- K-generic: non-vacuous.
- The LP's negative control (hexagon).

The failing line, and the line before it, verbatim:

```
LP control square (G5 applies): nonclassical (independent check True); expected simplex-embeddable -> FAILED
LP control hexagon (Mazurek et al. 2016 fragment): nonclassical (independent check True); expected nonclassical -> green
K-generic: non-vacuous
failed controls: ['LP square (G5 applies)']
controls green: False
```

The K-reach square line still reads `simplex-embeddable (G5)` and `green`. That sub-label comes from G5, which the plan prescribes wherever $\dim M=\dim Q$ ("G5 gives the `simplex-embeddable` sub-label without a linear program wherever $N=0$, and serves as that program's positive control", plan §4). The LP control runs the plan's linear program on the same fragment, and the two disagree. §2 shows that the LP is right.

**Verdict: void.** The controls are not green, so no unit verdict, no instance label, no K-reach record and no exponent head is asserted.

**Count.** `python3 run.py count` prints 13136: the A6 selection, with coinciding preparation sets run once. This is below the $2\times10^4$ stop and within the amendment's bound of 16920.

**Grid run started, then stopped; output not used.** A grid run was started while the controls read green, before the LP control existed.
- The executor stopped it after 1089 of 13136 instances, at about 1600 s CPU, to reduce its cost: 24 instances had hit the 60 s limit, most of them in the embedding LP.
- While that cost was being reduced, the LP control above was added and failed.
- The grid was not rerun. No label from the partial run is asserted, and its output is not retained.

## 2. The failed control

**The fragment.** The fragment is K-reach's square, in the coordinates the code uses:
- Rays $\rho_0,\dots,\rho_3$: $(\tfrac12,\tfrac12,0)$, $(0,\tfrac12,\tfrac12)$, $(0,0,\tfrac12)$, $(\tfrac12,0,0)$.
- Effects: the four time-0 readouts $\delta_y$ and their $A$-images, $(1,0,0)$, $(1,-1,1)$, $(0,0,1)$, $(0,1,0)$, and the unit $(2,0,2)$.

**The linear program.** As in plan §6 (Schmid et al. 2021; Selby et al. 2024), the fragment is simplex-embeddable iff $\mathrm{Id}_Q=\sum s_{ab}\,x_aw_b^{\mathsf T}$ with $s\ge0$. Here the $x_a$ generate the effect-dual cone $\{x:e\cdot x\ge0\ \forall e\}$, and the $w_b$ generate the state-dual cone $\{w:w\cdot\rho\ge0\ \forall\rho\}$.
- Effect-dual generators: $(0,0,1),(0,1,1),(1,0,0),(1,1,0)$.
- State-dual generators: $(0,0,1),(0,1,0),(1,-1,1),(1,0,0)$.

**Farkas certificate.** The LP returns $Y=\begin{pmatrix}0&1&1\\0&-1&0\\1&1&0\end{pmatrix}$, with $\operatorname{tr}Y=-1<0$.
- $Yw$ for the four $w$ is $(1,0,0)$, $(1,-1,1)$, $(0,1,0)$, $(0,0,1)$.
- Every $x_a\cdot Yw_b$ lies in $\{0,1\}$, so $x^{\mathsf T}Yw\ge0$ on both cones while $\langle Y,\mathrm{Id}\rangle<0$.
- Both generator lists are complete: four facets of a four-ray cone, and four generators of the cone cut out by four effects. The checker re-enumerates both lists by brute force.

The square fragment is therefore not simplex-embeddable. Structurally, its effects generate the whole dual of the state cone. The square is the square-bit fragment, and with its full effect cone it is classical only if its state cone is simplicial.

**Why G5 does not give the sub-label.** `g5` (kernel-checked) states the following. If $V\cap N_X=0$, the inclusion descends to $Q$, maps each state to itself, and reproduces every readout as the pairing with the $\{0,1\}$-valued response function of $\{x:\rho_tx=y\}$. That theorem stands as stated.
- What it supplies is a preparation-side embedding.
- A simplex embedding also needs the response functions to depend linearly on the effect as an element of $Q^*$.
- On the square, $\delta_0+\delta_2=\delta_1+\delta_3$ on $Q$, since both equal half the unit on every state. On $k^X$ the indicators $1_{\{0\}}+1_{\{2\}}$ and $1_{\{1\}}+1_{\{3\}}$ differ, so the classical model on $X$ is measurement-contextual.
- The step "G5 ⟹ `simplex-embeddable`" in plan §4, in A2.1's expected reading, and in the first run's paper link and §4 ELABORATING item is false.

**Proposed repair (paper, not checked).** If, in addition, restriction to $V$ is injective on the span of the readout functionals on $k^X$, the inclusion and the indicator response functions form a simplex embedding. On the square this fails: that span is 4-dimensional on $k^X$ and 3-dimensional on $Q$.

**Scope of the defect.** Every `simplex-embeddable` sub-label obtained from G5 ($\dim M=\dim Q$) is unsupported. This includes the readings in the stopped partial grid, which are not asserted. The exponent analysis, the labels `monomial`, `classical-noisy`, `mixing` and `stochastic`, G1 and K-G do not use G5's sub-label and are unaffected.

**Negative control of the LP.** The hexagon fragment is Mazurek et al. (2016)'s six-state, three-measurement fragment, in rational affine coordinates.
- Rays: $(1,v_k)$ with $v_k\in\{(1,0),(1,1),(0,1),(-1,0),(-1,-1),(0,-1)\}$.
- Effects: the six affine functionals with values $1,\tfrac34,\tfrac14,0,\tfrac14,\tfrac34$ around the hexagon, and the unit.
- It violates the noncontextual bound $5/6$, with success probability 1. It was expected `nonclassical` before the run and reads `nonclassical`, with a verified Farkas certificate.

## 3. Theorems

**Layer.** Kernel-checked formal proof (`lean/BornNat.lean`). The file compiles with exit status 0. Its only output is the 15 `#print axioms` lines, each reading `[propext, Classical.choice, Quot.sound]`. It contains no `sorry`, `admit`, `native_decide` or added axiom, and has 645 lines against the 900-line limit.

**Existing results** (lines 1–431, unchanged). These are stated in the wording of AMEND-1 A8.
- **G1** (`g1`). Closure under record conditioning implies a record-monomial action, over any field, for any readout family, with no dynamics.
- **G2** (`g2_of_indep`, `exists_counter_of_not_indep`, `g2_iff`).
  - For arbitrary subspaces $V$, the converse of G1 holds for every $V$ iff the realized histories have linearly independent signatures (`g2_iff`).
  - `g2_of_indep` and `g2_iff` assume `Fintype R`.
  - `g2_iff` and `exists_counter_of_not_indep` assume `Nonempty τ`.
  - The kernel counterexample is a line inside $N_X$, so its $Q$ is zero and it is not a preparation span.
  - G2 also fails with probability preparations and an $f_\#$-invariant span, for a non-bijective map on paper (first run), and for a bijection in the kernel (`g2_bij_counter`, below).
- **G3** (`g3`, `g3_points`). One direction: a span closed under every restriction $1_{E_l}$ satisfies `Cond`. In particular the span of the point laws on any $S\subseteq X$ does.
- **G4** (`g4_pow`, `g4_quot`, `g4_gen`, `NX_inv`).
  - `g4_quot`: the induced map on a quotient by an invariant subspace has order dividing $n$ whenever $g^n=1$. This holds for every $n$, vacuously at $n=0$.
  - `g4_pow` gives $n=$ `orderOf e` $>0$.
  - With $V$ and $V\cap N_X$ invariant (`NX_inv`), $A$ on $Q$ has finite order and is invertible. That assembly, including the restriction to $V$, is a paper step.
- **G5** (`g5`, `g5_iff`).
  - `g5`: if $V\cap N_X=0$, the inclusion descends to $Q$, maps each state to itself, and reproduces every readout as the pairing with its $\{0,1\}$-valued response function.
  - `g5_iff`: the inclusion descends exactly when $V\cap N_X=0$.
  - Neither gives simplex-embeddability of the fragment with its effects (§2).
- **L-eff core** (`psd_eq_zero_of_span`). Over $\mathbb R$ or $\mathbb C$, a positive semidefinite matrix whose quadratic form vanishes on a spanning family is zero.

**Additions** (lines 432–645, AMEND-1 A9, in A9's order).

| Target | Kernel witness | Statement | Axioms |
|-|-|-|-|
| A9.1 | `recMono_iff` | for any field, finite $X$ and $R$, any readout family $\rho$ and any $V$: `RecMono ρ V` iff for every $v\in V$ there are coefficients $c_l$ with $\mathrm{rd}_t(v)(y)=\sum c_l$ over the realized histories $l$ with $l_t=y$ and $V\cap\mathrm{Conc}(l)$ containing a vector of mass 1 | `propext`, `Classical.choice`, `Quot.sound` |
| A9.2 | `g2_bij_counter` | $X=$ `Fin 4`, $e$ the swap of 2 and 3, readout $(1,0,0,1)$ at times $t\in\mathbb N$, $V=\mathrm{span}(\delta_0,\tfrac12(\delta_2+\delta_3))$: `V.map (push e) ≤ V`, `V ⊓ NX = ⊥`, `RecMono`, and `¬ Cond` | `propext`, `Classical.choice`, `Quot.sound` |

`recMono_iff` is the kernel form of the first run's "label reduction" paper link, in its realized-history form. The paper's further step to $\Phi$-space, $Q\cong\Phi(M)$, is not kernel-checked. `g2_bij_counter` kernel-checks A9.2's example. Its record-monomial decomposition uses the signed class $-\tfrac12\delta_0+\tfrac12(\delta_2+\delta_3)$, which lies outside the preparation cone (A9's assumption-watch item).

**Paper links carried from the first run** (used by `frag.py`; not kernel-checked except where named).
- *L-ind.* For $n\le p+1$ pairwise non-proportional vectors, the $p$-th powers are independent. In the Hermitian form, the same holds with $n\le k+1$ for $p=2k$.
- *L-d3.* At $\dim Q=3$ with at least 4 rays, a $p=2$ representation has a 2-dimensional amplitude space. $p\ge3$ over $\mathbb R$ and $p=4$ over $\mathbb C$ are excluded.
- *L-eff.* For even $p$, a nonzero effect vanishing on rays whose amplitudes span the amplitude space excludes $p$. At $p=2$ this rests on `psd_eq_zero_of_span`.

The first run's text of these links is at `43452c9b`, §2.

## 4. Classification of findings (§A.31)

- **NEW.** G5 does not give simplex-embeddability. The square fragment, whose $V\cap N_X=0$ and $\dim M=\dim Q$, is `nonclassical` by the exact LP, with a verified Farkas certificate. G5's inclusion is preparation-noncontextual, and on this fragment it is measurement-contextual. The plan's G5 shortcut and the square's preregistered sub-label are both affected. This is an assumption-watch item for every use of G5 as an embedding.
- **NEW.** G2 fails for a bijection with probability preparations and an invariant span, in the kernel (`g2_bij_counter`). The decomposition uses a signed record-concentrated class.
- **ELABORATING.** `recMono_iff` makes the realized-history form of record-monomiality a kernel result.
- **POSITIVE.** All of the following read as expected:
  - the exponent-analysis controls of the amendment: the rebit fragment in both coordinate systems, the three calibration fragments, and the three routine controls;
  - K-generic's non-vacuity checks;
  - K-red;
  - the LP's negative control.

## 5. Open items

- **Owner decision on the sub-label rule.** Two options are available, and either changes a frozen expectation (§A.50 item 5):
  - decide `simplex-embeddable`/`nonclassical` by the LP alone, which makes the square's expected sub-label `nonclassical` (A2.1, plan §6 K-reach);
  - or keep a G5 shortcut only together with the measurement-side condition of §2.

  With the first option, the square becomes K-reach's non-native `mixing`/`nonclassical` witness, and the plan's precedence puts native `mixing`/`nonclassical` first.
- **Cost of the LP.** The LP needs complete generator lists of one of the two dual cones; a Farkas certificate needs both. Some instances that read `mixing` with $\dim M>\dim Q$ have state cones with many facets. One R1 instance has 60 rays and 61 effects in dimension 14, and neither the exact enumeration nor a floating-point hull finished within 100 s. Under the 60 s per-instance limit such instances read `undecided`.
- Everything after the controls: the full grid, the K-reach records per family, K-G over the grid, the unit verdict and the exponent heads.
- G2 under a positivity-restricted notion of record-monomiality (A9's assumption-watch item, put to the owner).

## 6. Discrepancies with the plan and interpretation choices

1. **Halt.** A failed control (§2). The grid was not completed.
2. **Grid started and stopped before the failure was found.** See §1. Its partial output is void and not retained. Its CPU counts toward the limit.
3. **LP implementation changed during the run, with no change to its decision.**
   - The double description is now exact integer arithmetic with the combinatorial adjacency test.
   - The LP is decided by exact column generation over the exact phase-I simplex.
   - An optional floating-point solution (scipy HiGHS) only chooses the starting columns and never decides.
   - The checker verifies a feasible decomposition by membership of each generator in its cone, which suffices for an embedding. It still re-enumerates both generator lists by brute force for a Farkas certificate.
   - The previous implementation returns the same decision on the square (`nonclassical`), the hexagon (`nonclassical`) and a grid instance (`simplex-embeddable`).
4. **LP controls added.** Two controls were added:
   - the square through the LP, expecting `simplex-embeddable`, which is the plan's statement that G5 serves as the program's positive control;
   - the hexagon, expecting `nonclassical`, from Mazurek et al. (2016).

   The plan names no LP control explicitly.
5. **K-generic** (A2.5).
   - The seed 1059 is fixed by the executor, since the amendment states none.
   - The draws use a string-seeded generator per fragment.
   - The rational bases are RREF bases.
   - The "number of effects" counts the unit and every $e\circ A^t$.
   - Kept zero incidences are matched by effect words.
6. **Resource guards.** Orbit enumeration and effect closure stop at 20000 vectors, and the instance then reads `undecided`.
7. **K-red.** The site-0 readout on BORN-PHYS's dynamics, with $V$ the point laws on the orbit of the supports. The span of the fixed-rest laws is reported as an instance.
8. **K-hand (iii), the $(3,2)$ Weil model.** Its record-level reading is reported. $Q$ is the span of the record signatures, and all 729 histories are taken as labels, since a quantum model has no realized-label notion. `record-monomial=True` in that reading carries no weight.
9. **K5** (reported fragment). Its effects are the unit and $\{P_{(1,1)}/\sqrt2,\,P_{(1,-1)}/\sqrt2\}$ in rational form.
10. **Literature.** No new search beyond the plan's list and Mazurek et al. (2016) for the hexagon control.
11. **Review.** No independent result review has been made.

No other stop was reached:
- the Lean file has 645 lines;
- the axioms are the three allowed;
- no hypothesis outside §3 was used;
- nothing touches the posit ledger;
- free disk stayed at 1.9 GB.

## 7. Resources

| Item | CPU |
|-|-|
| First control run | 100 s |
| Control run with the LP controls | 113 s |
| Stopped grid run | about 1600 s |
| Diagnostic runs on single instances | about 10 min |
| Lean compiles | not separately measured |

The total is below 1.5 h, against the 6 h limit. The 60 s per-instance limit was applied as the plan states.

## 8. Support off `main` (§A.42 item 8)

| Reference | Used for | Classification |
|-|-|-|
| BORN-NAT record at `4ddfe80f`/`43452c9b` (first-run `RESULT.md`, `lean/BornNat.lean` lines 1–431) | G1–G5 theorems; L-ind, L-d3, L-eff | support off `main`: in this record's history, lands with it |
| BORN-PHYS `644b914f` and its ancestors | K-red dynamics and the $(3,2)$ model (imported by `run.py` from BORN-PHYS's `classify.py`); branch base | support off `main`: this record lands only with or after it |
| BORN-MIX `RESULT.md` §4 | K-hand (iii) B-b1 | as in the plan |
| Main §3.1 and the posit ledger on `main` (`3bc7a926`) | A3, A5 | support on `main` |
| Mazurek et al., Nat. Commun. 7, 11780 (2016) | the hexagon control's expected outcome | external literature |
| #914 comments 7484828933, 7484392683; #1059 comments 7484319986, 7483721994 | authorization, amendment decisions, first stop report, plan text | provenance |

## 9. Recipe and digests

From the repository root at this record's commit, with:
- the toolchain `leanprover/lean4:v4.33.0` and a built Mathlib (as in `verification/lean-mathlib`);
- Python 3 (run with 3.13), with numpy and scipy optional.

```sh
cd verification/lean-mathlib
LP=$(ls -d "$PWD"/.lake/packages/*/.lake/build/lib/lean | paste -sd: -)
cd ../programmes/oi-qm/born/born-nat-1059-20261207/lean
LEAN_PATH="$LP" lean BornNat.lean | cmp - BornNat.out
cd ../comp
python3 run.py controls | cmp - controls.out
python3 run.py count
```

Expected: each `cmp` prints nothing, and `count` prints 13136. The control run needs the BORN-PHYS directory of this branch, and takes about 2 minutes. The first run's recipe (`bornnat.py`, `natcheck.py`) is unchanged and is in its report at `43452c9b`.

SHA-256 (of the files at this record's commit; listed by `sha256sum`):

- `PLAN.md` `b9b0d49237bad9d5c28d47ad4816d85b38aa87059eba983562f66c271fa3440b`
- `amendments/AMEND-1.md` `4a2145dedfdb34cb52b3f718676815438037052b12f1aa5ba390e786d09e36aa`
- `lean/BornNat.lean` `32288b9651a1de87dec4c8fce046623749f3eb8dac9c490868625259d439a2f7`
- `lean/BornNat.out` `6ac757c72f8c3279ee35910e585a143c3e36334b0f4c76e27467b13d6aca1f2e`
- `comp/natcore.py` `ca65641f87e80fe5a0f60f1a418441d00b69c14bf880d8691d1a9804048f76db`
- `comp/frag.py` `29f0c72f1b72fa042ab06c54ae2840ba7205a1fcd177b652275894b45718c755`
- `comp/rules.py` `1e4f027f95d91717f7ae858c5c64803bcccfabfc24de53d36e7b128a2c85469d`
- `comp/run.py` `efb2e1a05520d9775f10f06cd012b5fc3884e591307ea0024ba365d68b6fc48b`
- `comp/check2.py` `ed5a4308907d1fa654aeae509d67b3e1ac9649d9200270d9b446f5cd9d61435a`
- `comp/controls.out` `dc9a61294618a70e73ebe2be3c86ec74f710436db77013bb8f508b74cb3cc428`
- `comp/natalg.py` `7c232752947086ead687597eb76b4d1f351e94b7f651d903f5623e66f8f35895`
- `comp/bornnat.py` `b6fd3003606bce52302aa4a94b7fa4f06c21a3f00665024d7b0e9579694f9795`
- `comp/natcheck.py` `71530882b402745da0a9dd14525b1baafc79f1394c809e5e6faba06bb8c3a609`
- `comp/first.out` `3069be1099929c467cac0a5e08894a39b3420a5773e0c4c5021fc49ff275ffc3`
- `comp/cert-first.json` `32a6e36435dac4b2244943e6c312f8337bfdc183d8ed997e8135c194a014ea09`
- `comp/check.out` `1aa1b50b83d2f0df21c887144741cd1a64771a2685d7b230fba4bcda854caab2`
