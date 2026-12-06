# BORN-GRAPH: result

**Standing.** Execution of the unit plan `PLAN.md` in this directory, the text posted at #1059 comment 7464482920 with its header and footer omitted (the one-sentence correction at #1059 comment 7464486121 concerns the header only). Branch `research/born-graph-1059-20261206`, from the BORN-PARITY-LEAN head `2df2c34aee6e1f04f545ae79ccdafebe348515dd`, whose directories are unchanged. Not merged. Kernel proofs in Lean 4 with Mathlib and exact finite scans. Model-written. The one independent non-author review the approval provides for is pending; until it is recorded, the results below are the writer's. Nothing here is established (§A.46 items 1 and 7). No premise is adopted, and no manuscript, posit-ledger entry, registry, `OIBridge` module or record outside this directory is changed.

**Authorization.** Owner decision recorded at #1059 comment 7464825332 and #914 comment 7464824990 (`amaybaum`, 2026-12-06): answer "Execute (Recommended)", option text "Run the plan as posted on a research branch, Lean-first, one independent result review, no merge, no posit change." Owner direction (#914 comment 7465078572, `amaybaum`, 2026-12-06), relayed during execution, makes Lean-driven discovery the default and prioritizes "General theorems over individual examples", "Necessary and sufficient conditions" and "Removal of unnecessary hypotheses"; §2 follows it without changing the plan's targets, controls or decision rules.

**Support off `main` (§A.42 item 8).**
- BORN-PARITY-LEAN (`born-parity-lean-1059-20261206/`, at `2df2c34ae`): `lean/Parity.lean` is imported. Used: `stepR`, `Img`, `single`, `δ`, `par`, `two_ne_zero_of_three_le`, `ones_mem_Img_of_odd`, and the model class `T3.Model` with `PVM`, `heis`, `coordEv`, `comm_S`, `mapsTo_S`, `readouts_commute` and `commute_on_orbit`. Support off `main`: this record lands only with or after it (plan §9).
- BORN-W6-SYMP (`born-w6-symp-1059-20261206/`, at `270b4d8d0`): the definitions of HM, DQ (i), DQ+, T3 (a)–(e) and T4, and the paper links from HM and DQ (i) to the fields `hm` and `det` of `T3.Model` (as stated in BORN-PARITY-LEAN §2). Support off `main`: same landing condition.
- #1059 comments 7464482920, 7464486121, 7464825332 and #914 comments 7464824990, 7465078572 are provenance for the plan text and the authorization.

**Goal link (§A.47).** As in the plan: #1059 (Foundational), #914 comment 7463668990's Q2 and Q3. The unit decides for which coupling graphs, the nearest-neighbour cubic lattice with periodic even sides among them, the counting laws of the additive odd-prime fragment force commuting readouts under HM and DQ+, and whether that needs a recurrence-time read. Lane criterion (owner, quoted): "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule." It is not met (§6).

**Notation.** A finite simple graph $G$ with adjacency matrix $A$, coefficients in a commutative ring $R$. The update is $(p,c)\mapsto(c,Ac-p)$ (`step`). It is `OIBridge.SecondOrderCircuit.leap` with drive $F(c)=Ac$, the form of `ruleDynamics`; `lean/Match.lean` checks this by `rfl`. The time-$t$ slice of the configuration supported at $v$ with rest values $(a,b)$ is $bU_{t+1}e_v-aU_te_v$, with $U_0=0$, $U_1=1$, $U_{n+2}=AU_{n+1}-U_n$ (`cur_single`). $\mathrm{Im}_v^{(t)}$ is the set of these slices (`Img G v t`) and $\ell_t=\bigcap_v\mathrm{Im}_v^{(t)}$. A site is *universal* if it is adjacent to every other site.

## Files

| Path | Content |
|-|-|
| `PLAN.md` | the plan text |
| `lean/GraphParity.lean` | 848 lines; imports Mathlib and `Parity` |
| `lean/GraphParity.out` | its output: 20 `#print axioms` lines |
| `lean/Match.lean`, `lean/Match.out` | `BornGraph.step_eq_leap` (`rfl`), importing `OIBridge.SecondOrderCircuit` |
| `comp/scan.py`, `comp/scan.out` | first cheap check, scan-level controls, pressure test, window data |

SHA-256:
- `lean/GraphParity.lean` `a591d798667dc985fedca6ac93fafbff4a77459cb1c678f60f4db023d4468abb`
- `lean/GraphParity.out` `6dfa6f52a135f8ae615a8fbbc25378c66b5d4a78253f2ae5bf63dc582faa6ac3`
- `lean/Match.lean` `6ed34579bb35d6beef2faeae588eb0c915d4e41a0df5b00c2a9bcbcffdd4d3fc`
- `lean/Match.out` `75751616d2084fa6948e526076d9cc6ef8156076c462e3e22081cb1e470e39eb`
- `comp/scan.py` `08d2651bbbdc348d7257448d5f221549142a392395f9d5012b9fb472f877d726`
- `comp/scan.out` `b8f42b06a069c3c3f1d2c59440041d9eb07fd361d54617f5ef868ecd6bde269d`

***

## 1. Verdicts

Every file compiles with no errors, warnings or output beyond the `#print axioms` lines, each `[propext, Classical.choice, Quot.sound]`. No `sorry`, `admit`, `native_decide` or added axiom. All preregistered controls are green (§3).

- **A: `bipartite-forced`.** Stated class: finite graphs with a proper 2-colouring and no universal site. On it $\ell_t=0$ at every $t$ over every nontrivial commutative ring (`ell_trivial_iff`; over the zero ring it holds trivially). It contains every torus $(\mathbb Z/L_1)\times(\mathbb Z/L_2)$ and $(\mathbb Z/L_1)\times(\mathbb Z/L_2)\times(\mathbb Z/L_3)$ with all sides even (`torus2_common_image_trivial`, `torus3_common_image_trivial`). The `Model` instance gives commuting readouts on $S$ and on $\bigvee_mU^mS$ (`graph_readouts_commute`, `graph_readouts_commute_K`) for every graph with a proper 2-colouring whose classes have no singleton, at least three sites and a finite coefficient ring, which covers every even torus (its hypotheses follow from `box_colouring`, `box_partner` and `box_neighbour`; the torus instantiation is not stated as a separate kernel theorem).
- **A, converse (data, not a label).** Non-bipartite graphs with $\ell_t\neq0$ at some $t$ (`scan.out`): torus 3×3 at $q=5,7$; 3×4 at $q=5$; 5×5 at $q=7$; Petersen at $q=3,7$. With $\ell_t=0$ at every $t$: 3×3 at $q=3$; 3×4 at $q=3,7$; 5×5 at $q=3,5$; Petersen at $q=5$; the 7-cycle with chord $\{0,3\}$ at $q=3,5,7$.
- **B: `short-window`, for T3 (c).** On every graph in which each pair $k,l$ has a site $i\notin N[l]\cup\{k\}$, the coordinate readouts $c_k$ at $t=0$ and $(Ac-p)_l$ at $t=1$ commute on $S$, and $S$ is spanned by their joint eigenspaces, with `det` at $\{0,1\}$ only, that is DQ (i) at those times through the paper link (`coord_comm01`, `S_le_iSup_Spt01`). The condition holds on every even torus in the scan, and follows from $\deg l+2<|V|$ (`window_cond_of_card`), which every even torus other than 2×2 meets. It fails on C4, the 2×2 torus of A's class, where B is `undecided`: no C4 model was constructed, and the step that stalls is the commutation of $c_0$ at $t=0$ with $(Ac-p)_2$ at $t=1$, which have no common off-dependent site.

**Scope of `short-window`.** The label is T3 (c). The plan's reach sentence combines it with `bipartite-forced` to conclude commuting readouts from the window $\{0,1,s,t\}$. That needs T3 (d) from the same window, which this unit does not establish (§4, discrepancy 2). The kernel's commuting theorems read $p$ at $t=P-1$; under DQ+ that time is in the window.

## 2. Theorems

Layer: kernel-checked formal proof throughout (`lean/GraphParity.lean`, namespace `BornGraph`).

| Kernel name | Statement |
|-|-|
| `cassini` | $U_{n+1}^2-U_nU_{n+2}=1$ for every $n$, any graph, any commutative $R$. |
| `U_parity` | For a proper 2-colouring $\kappa$: $(U_n)_{jv}=0$ unless $\kappa_j=\kappa_v+n+1$. |
| `common_image_zero` | For a proper 2-colouring, every $g\in\ell_t$ vanishes at each site whose colour class contains a second site. Any commutative $R$, any $t$. |
| `common_image_trivial` | Hence $\ell_t=0$ at every $t$ when no colour class is a singleton. |
| `U_isolated` | The column of an isolated site is supported at that site. |
| `ell_trivial_iff` | For a graph with a proper 2-colouring and a nontrivial commutative $R$: $\ell_t=0$ for every $t$ iff no site is universal. Direction "no universal site ⇒ $\ell_t=0$": `common_image_zero` and `U_isolated`. Direction "universal site ⇒ $\ell_1\neq0$": `universal_mem_Img`. |
| `universal_mem_Img` | A universal site's point vector lies in $\mathrm{Im}_v^{(1)}$ for every $v$. |
| `box_common_image_trivial` | If $G$ and $H$ have proper 2-colourings and no isolated site, $\ell_t(G\,\square\,H)=0$ at every $t$. |
| `torus2_common_image_trivial`, `torus3_common_image_trivial` | Mathlib's `cycleGraph` box products with all sides even, $d=2,3$: $\ell_t=0$ at every $t$, any commutative $R$. |
| `img_cycle`, `cycle_even_from_graph`, `cycle_ones_mem_Img_of_odd` | K-ring (§3). |
| `star_ell_ne_zero`, `star_no_partner` | K-star (§3), for every $m$. |
| `graph_readouts_commute`, `graph_readouts_commute_K` | The `T3.Model` instance: for a graph with a proper 2-colouring without singleton classes, $|V|\ge3$, finite commutative $R$, the module over any commutative ring, the field `hm` and `det` at every time (the weakest HM instance and DQ (i) at every time through the two paper links): readouts at any two times commute on $S$; readouts $U^{-t}P_yU^t$ commute on $\bigvee_mU^mS$. |
| `window_cond_of_card`, `coord_comm01`, `S_le_iSup_Spt01` | B (§1). |
| `step_eq_leap` (`lean/Match.lean`) | `step G = leap (fun c => A *ᵥ c)`, by `rfl`. |

**Proof of A.** Let $g\in\ell_t$ and let $C$ be a colour class. For each $v$, exactly one of $U_{t+1}e_v$, $U_te_v$ is supported on $C$ (`U_parity`), so $g|_C=\lambda_vz_v$ with $z_v$ that column. Then $g_yz_v(x)=g_xz_v(y)$ for $x,y\in C$. Restricted to rows in $C$, Cassini reads $\sum_vz_v(x)c_v(x')=\delta_{xx'}$ for coefficients $c_v$ built from $U_{t+1}$ and $U_{t+2}$. Multiplying by $g_y$ gives $g_y\delta_{xx'}=g_x\delta_{yx'}$; at $x=x'\neq y$, $g_y=0$. No division, reducedness, field, odd $q$, side length, dimension or connectivity is used.

**Proof of B (c).** Each $c_k$ at $t=0$ is off-dependent at every $i\neq k$; $(Ac-p)_l$ at $t=1$ is off-dependent at every $i\notin N[l]$. So both map $S$ to $S$ and pairs commute on $S$ (`comm_S`). The decomposition expands $w\in S$ as $\sum_{y_0,y_1}P_0(y_0)P_1(y_1)w$. Each term lies in $S$ and in the joint eigenspace of the configuration with $c=y_0$, $p=Ay_0-y_1$. Unlike BORN-PARITY-LEAN's `S_le_iSup_Spt`, this does not expand $S$ over the single-site supports by `hm`; it uses `det` only through invariance (`mapsTo_S`) and commutation (`comm_S`).

**Where Lean is not used.** A characterization for non-bipartite graphs: in the scanned cases $\ell_t$ depends on $q$ and on side lengths (§1), with no uniform statement in the data to formalize.

## 3. Controls

All green; preregistered before the verdicts (plan §6).

| Control | Check | Result |
|-|-|-|
| K-ring | kernel: on `cycleGraph (n+3)` the update is `stepR` and the images are `BornParity.Img` (`img_cycle`); the graph theorem gives the even-ring theorem (`cycle_even_from_graph`). Scan: cycles $L=3..10$, $q=3,5,7$: $\ell_t=0$ for all $t$ iff $L$ even | green |
| K-odd | kernel: on the cycle $2m+3$ the all-ones vector lies in every graph image at $t=m+1$ (`cycle_ones_mem_Img_of_odd`). Scan: $L=3,5,7,9,11$, $q=3,5,7$ | green |
| K-pair | scan: on $C_4,C_6,C_8,C_{10}$, $q=3,5,7$, sites $0,2$ share a nonzero image at 8 to 24 times per period, sites $0,1$ at none | green |
| K-star | kernel: $\ell_1\ni e_{\rm centre}$ on $K_{1,m}$ for every $m$ (`star_ell_ne_zero`); the centre has no colour partner, so the hypotheses of `common_image_trivial` and `graph_readouts_commute` exclude every star (`star_no_partner`); `ell_trivial_iff` excludes graphs with a universal site, stars among them. Scan: $m\le5$, $q=3,5,7$ | green |
| Specialization (plan §4) | the graph theorems give the ring theorems on the cycle (K-ring, K-odd); no contradiction with BORN-W6-SYMP's exact outputs or BORN-PARITY-LEAN's theorems | green |

The scan code is new and shares no code with earlier records.

**Pressure test (§A.31).** `ell_trivial_iff` is stronger than the plan's conjecture, so it was tested exhaustively against exact computation: every labelled 2-colourable graph on 2 to 5 sites (426 graphs), isolated sites included, at $q=3,5$: 852 cases agree, none disagrees. K-pair stays green: the theorem needs the images of all sites; two sites of one colour class do not suffice.

## 4. First cheap check, data, and discrepancies

**First cheap check** (`scan.out`, 1 s). Bipartite tori 4×4, 4×6, 6×6, 4×4×4, the cube and $K_{3,3}$: $\ell_t=0$ at every $t$ of one period, $q=3,5,7$; periods 8 to 168. Non-bipartite cases as in §1; first nonzero times: 3×3 at $t=7$ ($q=5$) and $10$ ($q=7$), diameter 2; 3×4 at $t=14$, diameter 3; 5×5 at $t=74$, diameter 4; Petersen at $t=4$ ($q=3$), diameter 2. No period exceeded $10^5$. The pattern selected the bipartite direction for formalization first.

**Window data (not preregistered).** T3 (d) from readouts at $t=0,1$ alone would follow the BORN-PARITY-LEAN route only if $\ell'_t=\bigcap_i\mathrm{span}\{U_{t+1}e_i,U_te_i,U_te_k:k\sim i\}=0$: time-1 events off-dependent at $i$ fix $p_k$ only for $k\notin N[i]$. `scan.out` finds $\ell'_t\neq0$ on 4×4 at $q=5$ ($t=10,20,40,50$) and $q=7$, 4×6 at $q=5$, 4×4×4 at $q=7$, and on C6, the cube and $K_{3,3}$; and $\ell'_t=0$ at every $t$ on 6×6 at $q=3,5,7$.

**Discrepancies with the plan.**
1. Plan §10 names a control K-two, which §6 does not define. It was not run; K-pair is the nearest defined control and is green.
2. Plan §2 B calls B "a corollary of about 100 lines replacing `hn3`", and the reach sentence of §6 derives commuting readouts from `bipartite-forced` with `short-window`. In the kernel, T3 (c) from $\{0,1\}$ takes about 170 lines with a new decomposition proof, and T3 (d) does not follow from that window by the existing route (window data above).
3. Plan §2 A conjectures "bipartite and not a star". The kernel statement is stronger: any proper 2-colouring, connected or not, with "no universal site", exactly characterizing $\ell_t=0$ at all $t$; for connected bipartite graphs this is "not a star".
4. The 7-cycle's chord is not specified in the plan; $\{0,3\}$ was used.
5. `Cyc n` reads Mathlib's `cycleGraph (n+3)` on `ZMod (n+3)` (definitionally `Fin (n+3)`) so that `Parity.lean`'s ring operations apply.

## 5. Hidden assumption (§A.31)

- **NEW (assumption-watch marker).** A readout window suffices for T3 only if its single-time events, off-dependent at a site $i$, pin the whole fibre free at $i$. Readouts at $t=0,1$ pin $c$ off $i$ and $p$ off $N[i]$ only. So the coordinate part of T3 holds from that window (B), while the step from DQ (i) to the action of a readout at a later time does not by that route. "Short window" in the plan conflated the two parts of T3.
- **POSITIVE.** The even-ring result is a parity effect, not a one-dimensional one: a proper 2-colouring with no universal site suffices for $\ell_t=0$, and among 2-colourable graphs is necessary, through Cassini's identity, over any commutative ring and for any time, size, dimension or connectivity. The nearest-neighbour cubic lattice with periodic even sides is in the class; with an odd side it is not bipartite, and in the scanned cases (3×3, 3×4, 5×5) whether $\ell_t\neq0$ depends on $q$.

## 6. Lane criterion and open items

**Lane criterion: not met.** The results are eliminations and structure theorems for the class "quantum models of the counting laws under HM and DQ (i) at all times". None derives H0, W6 or the Born rule, or reaches even $q$, non-additive $F$ or OI's coherent theory. Kernel theorems certify the implications, not the physical standing of HM, DQ+ or HG (plan §5, §8).

Open:
- **B on C4.** `undecided`; `recurrence-needed` would need an exact C4 model meeting HM and DQ (i) at $\{0,1,s,t\}$, non-commuting on $S$. None was attempted.
- **T3 (d) from the window $\{0,1,s,t\}$.** Not established; the existing route needs $\ell'_s=\ell'_t=0$, which fails at the listed cases. Whether commutation still holds there is open.
- **Non-bipartite graphs.** No characterization; data only.
- **The two paper links** from HM and DQ (i) to `hm` and `det`, as in BORN-PARITY-LEAN.
- **The independent non-author review** (pending).

## 7. Recipe

From the repository root at this record's commit, with the toolchain `leanprover/lean4:v4.33.0` and the Mathlib packages of `verification/lean-mathlib` already built. No `lake` command is run. `OUT` is any empty directory, given as an absolute path; `lean` is the v4.33.0 binary itself (for example `$(elan which lean)` run in `verification/lean-mathlib`), since the later steps run outside that directory.

```sh
cd verification/lean-mathlib
LP=$(ls -d "$PWD"/.lake/packages/*/.lake/build/lib/lean | paste -sd: -)
B=../programmes/oi-qm/born
(cd $B/born-parity-lean-1059-20261206/lean && LEAN_PATH="$LP" lean -o "$OUT/Parity.olean" Parity.lean > /dev/null)
cd $B/born-graph-1059-20261206/lean
LEAN_PATH="$LP:$OUT" lean -o "$OUT/GraphParity.olean" GraphParity.lean | cmp - GraphParity.out
cd ../comp
python3 scan.py | cmp - scan.out
```

`Match.lean` also needs an `OIBridge` build: with `$OB` the `lib/lean` directory of a build of `verification/lean-mathlib` at `main` `4a2c1d9b` (whose `OIBridge/SecondOrderCircuit.lean` is identical to this branch's), `LEAN_PATH="$LP:$OUT:$OB" lean Match.lean | cmp - Match.out`.

Expected: each `cmp` prints nothing; `GraphParity.out` holds 20 lines and `Match.out` 1 line, each `'<name>' depends on axioms: [propext, Classical.choice, Quot.sound]`.
