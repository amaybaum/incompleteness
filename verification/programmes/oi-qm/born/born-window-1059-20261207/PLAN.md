# L2 unit plan BORN-WINDOW: which readout windows force commuting readouts (#1059)

Planning only. Successor to BORN-GRAPH (branch `research/born-graph-1059-20261206` at `13ded97afcac8b45fafd26020fa81aadd1ee14b0`; results #1059 comment 7465370902; branch base for this unit, which carries BORN-PARITY-LEAN at 2df2c34aee6e1f04f545ae79ccdafebe348515dd and BORN-W6-SYMP at 270b4d8d0eb0456ba77f4c7b29231fa663e7ae28 as ancestors). No posit, manuscript, registry, census or `main` Lean module changes. Execution needs a new owner authorization.

## 1. Goal link (§A.47)

Serves #1059 (Foundational) and #914 comment 7463668990's Q2 and Q3. Lane criterion (owner, quoted): "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule." The unit decides how many single-time reads an embedded observer needs before the counting laws force commuting readouts on $S$, that is, whether BORN-GRAPH's elimination needs DQ+ (DQ (i) at every time) or only a short window. It does not decide H0 or W6.

## 2. Question and why it is the most valuable next one

Notation as in BORN-GRAPH `RESULT.md`: $C_sx=U_{s+1}c-U_sp$, $D_i$ the configurations supported at $i$, $\mathrm{Im}_i^{(s)}=C_sD_i$. For a window $T$ define the **pinned module** $N_i^T=\{d: C_sd\in\mathrm{Im}_i^{(s)}\ \forall s\in T\}\supseteq D_i$ (the configuration differences that no event at a time in $T$, constant on fibres free at $i$, separates) and $\ell^T_t=\bigcap_iC_tN_i^T$. With $T=\{0,P-1\}$, $N_i^T=D_i$ and $\ell^T_t=\ell_t$.

**Question.** In the `T3.Model` class (`hm`, `det` on $T\cup\{t\}$), (Q-suff) does $\ell^T_t=0$ make $Q_t$ diagonal on $S$ in every model with a $T$-diagonal decomposition, (Q-nec) does $\ell^T_t\neq0$ admit a model in the class with $Q_t$ not diagonal on $S$, and which short windows $T$ make $\ell^T_t=\ell_t$ on even tori?

**Why this one.** BORN-GRAPH's plan named DQ+ as the assumption most likely wrong, and its own NEW marker locates the gap: coordinate events at $\{0,1\}$ pin too little. Removing DQ+ on $S$ is the owner's "removal of unnecessary hypotheses", and an exact criterion with a countermodel is a "necessary and sufficient condition". The alternative, characterizing $\ell_t=0$ on non-bipartite graphs, concerns odd-sided tori, which matter only under a modelling choice (HG); the data show $q$- and side-dependence with no uniform statement, and it does not touch DQ+. B on C4 is a corner case and stays open. BORN-W6-SYMP's open item, a readout tied to the dynamics, is closer to a constructive mechanism but adds a named hypothesis; this unit comes first because that item's elimination side would rest on the window theorem settled here.

**Exploratory probe (stated as such; scratchpad `cyc33/l2d/probe.py`, `probe2.py`, 6 s; not a record).** Exact mod-$q$ linear algebra:
- It reproduces BORN-GRAPH's coordinate $\ell'_t$ exactly (4×4 at $q=5$: $t=10,20,40,50$; 4×6 at $q=5$: $t=15$; 6×6: none).
- $\dim N_i^{\{0,1\}}=3$ everywhere; $C_tN_i^{\{0,1\}}=\mathrm{span}\{U_{t-1},U_t,U_{t+1}\}e_i$ (checked on 4×4, 4×6). Full events at $\{0,1\}$ beat coordinate events (4×6 at $q=5$, $t=15$: $\ell^{01}_t=0$, $\ell'_t\neq0$) but not on 4×4 ($\ell^{01}_{10}$ has dimension 2).
- $\dim N_i^{\{0,1,2\}}=2$, so $\ell^{012}_t=\ell_t=0$, on 4×4, 4×6, 6×6, 4×4×4, C4, C6, Q3 and $K_{3,3}$ at $q=5,7$. At $q=3$, $K_{3,3}$ has dimension 3 (every distance-2 pair has 3 common neighbours), yet $\ell^{012}_t=0$.
- $\ell^{01}_2=0$ on the tori with a side 4 or 6 in two and three dimensions; $\ell^{01}_2\neq0$ on C4 and $K_{3,3}$ ($q=5$).

This suggests a **bootstrap route**: B gives $S=\bigoplus_xS_x$ from $\{0,1\}$; $\ell^{01}_2=0$ makes $Q_2$ diagonal; then $\ell^{012}_t=\ell_t=0$ makes $Q_t$ diagonal. Hence DQ (i) at $\{0,1,2,s,t\}$ would force $[Q_s,Q_t]=0$ on $S$ on every even torus with sides at least 4.

## 3. Lean targets

All in one standalone file importing Mathlib, `Parity.lean` and `GraphParity.lean`, namespace `BornWindow`.

- **G1 (pinned-window theorem, general).** In `T3.Model`: for submodules $S_x\le S$ with $S\le\bigvee_xS_x$, if the readouts at every $s\in T$ act on $S_x$ as $[f_sx=\cdot]$, `det` holds on $T\cup\{t\}$, and $\ell^T_t=0$, then $Q_t(y)$ acts on $S_x$ as $[f_tx=y]$. Proof sketch: the event "$C_tx\in a$ mod $C_tN_i^T$" is constant on fibres free at $i$ and on each block $v+N_i^T$, so it acts on $S_x$ as a scalar; the product over $i$ is injective because $\ell^T_t=0$. Specialization control: G1 at $T=\{0,P-1\}$ gives `P_on_Spt`.
- **L1.** $C_tN_i^{\{0,1\}}=\mathrm{span}\{U_{t-1}e_i,U_te_i,U_{t+1}e_i\}$; hence $\ell^{01}_2=\bigcap_i\mathrm{span}\{e_i,Ae_i,A^2e_i\}=0$ when every site has eccentricity at least 3.
- **L2 (iff, over a field).** $N_i^{\{0,1,2\}}=D_i$ iff $A^2e_i\notin\mathrm{span}\{e_i,Ae_i\}$ or $\deg i=1$ in the field (an isolated site satisfies it trivially); then $\ell^{012}_t=\ell_t$. Directions: L2-if and L2-only-if, separate kernel lemmas. On a bipartite graph the first alternative says some distance-2 site has a common-neighbour count nonzero mod $q$.
- **W (corollary).** For a stated class containing every 2- and 3-dimensional torus with all sides even and at least 4: under `hm` and `det` at $\{0,1,2,s,t\}$, $Q_s$ and $Q_t$ commute on $S$. The inputs are `coord_comm01`, `S_le_iSup_Spt01`, G1 three times (at $t=2$, $s$, $t$), L1, L2 and `common_image_zero`; the class is stated as graph hypotheses (proper 2-colouring without singleton classes, B's window condition, eccentricity at least 3, L2's condition at every site), with the tori as an instance.
- **N (necessity, stretch).** If $\ell^T_t\neq0$, there is a model meeting `hm`, `det` on $T\cup\{t\}$ and the $T$-diagonality hypothesis of G1 with $Q_t$ not diagonal on $S$. Its supports are rotated within $N_i^T$-blocks, and its readout is a Fourier block along $\delta\in\ell^T_t$, the T4 construction with $N_i^T$ in place of $D_i$. The class is `T3.Model` (`hm`); whether the instance also meets full HM is checked and reported separately. First an exact instance on C4 at $q=3$, $T=\{0,1\}$, $t=2$ (6561 configurations), then on C6 at $q=3$, $T=\{0,1\}$, $t=3$ (531,441 configurations, inside B's class), then the kernel statement.

## 4. Preserved results (controls)

Every BORN-GRAPH, BORN-PARITY-LEAN and BORN-W6-SYMP theorem and exact output; T1, T2, T4, T5; S-L7; Main §3.4. A contradiction stops the unit.

## 5. Hypotheses (no posit-ledger change)

HM (weakest instance, `hm`), DQ (i) on a stated window (`det`), HP and HG as in BORN-GRAPH §5, with the same support levels. Nothing is added; §A.50 items 2 and 6 do not apply. The two paper links from HM and DQ (i) to `hm` and `det` stay paper.

## 6. Decision rule (preregistered)

Verdicts come from build exit status, `#print axioms` (only `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit` or `native_decide`) and exact scans, and are printed only over green controls.

**Controls, first.**
- K-coord: independent code reproduces BORN-GRAPH's $\ell'_t$ table.
- K-spec: G1 at $\{0,P-1\}$ yields `P_on_Spt`.
- K-formula: L1 against the scan on 4×4, 4×6 and C6.
- K-33: L2 predicts $\dim N^{\{0,1,2\}}=3$ on $K_{3,3}$ at $q=3$ and 2 at $q=5,7$.
- K-deg1: L2 predicts $\dim N^{\{0,1,2\}}=2$ on $K_{5,5}$ minus a perfect matching at $q=3$ and on $K_2$, where $A^2e_i\in\mathrm{span}\{e_i,Ae_i\}$.
- K-C4: W's hypotheses exclude C4, the star and $K_{3,3}$ (kernel lemmas); $\ell^{01}_2\neq0$ on C4 and the star, and on $K_{3,3}$ at $q=5,7$.
- Countercontrol K-diag: N's construction with $\delta\notin\ell^T_t$, or with $\delta\in\ell^T_t\setminus\ell_t$ and supports not rotated, must fail DQ (i) at $t$.

**Labels.**
- Q1: `window-forces` (W kernel-checked on the stated class); `pinned-only` (G1 kernel-checked, W not reached, stalled lemma named); `undecided`.
- Q2 (Q-nec, in `T3.Model`): `pinned-sharp` (an exact model as in N at C4/$q=3$ or C6/$q=3$/$t=3$; `pinned-iff` if N is kernel-checked in general, with G1 as the other direction); `pinned-not-sharp` (a kernel proof that $Q_t$ is diagonal at a case with $\ell^T_t\neq0$, so the criterion is too weak); `undecided`.

**Verdict templates.**
- "On [class], under `hm` and `det` at $\{0,1,2,s,t\}$, readouts at $s$ and $t$ commute on $S$ (`[names]`); DQ+ is not needed on $S$. It is still needed on $\bigvee_mU^mS$ (T5)."
- "In `T3.Model`, $\ell^T_t=0$ is sufficient for diagonal $Q_t$ on $S$ given a $T$-diagonal decomposition (G1); [`pinned-iff`: and necessary (N)] [`pinned-sharp`: and at [instance] $\ell^T_t\neq0$ admits a model with $Q_t$ not diagonal (witness)]. Full HM: [reported separately]."

**Reach.** `window-forces` replaces DQ+ by five reads for commutation on $S$ on even tori. It shows that readouts at $s$ and $t$ are jointly diagonal on $S$ there in the `T3.Model` class, conditional on the two paper links; it says nothing about $\bigvee_mU^mS$ (T5), H0, W6 or the Born rule.

## 7. Method, first cheap check, stops

Lean-first (§A.47 item 5). Lean is used to discover the hypotheses G1 actually needs.
- **First cheap check (2 CPU-minutes).** Rerun the probe in the unit's own code over $\mathbb Z/q$ and $\mathbb Z/9$ (a non-field check for L1 and L2), and build N's candidate at C4/$q=3$ with an exact DQ check. The check selects whether N or W is formalized first.
- **Stops.** A failed control or specialization; a contradiction with §4; a hypothesis outside §5; G1 beyond about 800 lines or W beyond two sessions (then the result stays at G1 with the gap named); any step outside authorization.

## 8. Scope, dependencies, resources

**Scope.** Finite graphs, the additive odd-prime fragment, the model class of §5, and commutation on $S$ only.

**Support off `main` (§A.42 item 8).**
- BORN-GRAPH (`13ded97a`): imports `GraphParity.lean` (`coord_comm01`, `S_le_iSup_Spt01`, `common_image_zero`).
- BORN-PARITY-LEAN (`2df2c34ae`): imports `Parity.lean` (`T3.Model`, `P_on_Spt`).
- BORN-W6-SYMP (`270b4d8d0`): definitions of HM, DQ, T3–T5.

All three are support off `main`, so this record lands only with or after them. The scratchpad probes are provenance; the unit regenerates every number.

**Resources.** One writer, one independent non-author reviewer, one to two sessions, one Lean file of about 600–1200 lines, ordinary CI, no dispatch.

**Literature.**
- Chebyshev recurrences of second-order additive automata on grids over $\mathbb F_p$: Sutner (2000); Hunziker, Machiavelo and Park, Theoret. Comput. Sci. 320 (2004) 465–483. They concern periods and reversibility, not common images.
- $N_i^T$ is the unobservable subspace of the linear system $(M,\text{quotient at }i)$ over a window: Kalman observability, over rings Sontag (1976), and structural observability on networks (Liu, Slotine and Barabási, PNAS 110 (2013) 2460).

No source on windowed pinned modules of this kind was found. Corpus search (§A.19, papers, book and verification): "Chebyshev" occurs only in book ch18 (Chebyshev's function); "observability" occurs in Main and other records in unrelated senses. Mathlib's `Polynomial.Chebyshev.U` uses $2X$ and needs rescaling, or the recursion is kept directly as in `GraphParity.lean`.

## 9. Assumption most likely wrong

That N holds: that $\ell^T_t\neq0$ always admits a countermodel. The rotated supports have to satisfy full HM (each $\rho_c$ an average of single-site states), not only `hm`'s span condition, and that averaging may force diagonal supports and make the criterion not sharp. The next most likely: that the Lean statement of G1 needs hypotheses beyond `det` on $T\cup\{t\}$ and $S_x\le S$; a paper check uses no commutation between $Q_2$ and $Q_0,Q_1$, since each pinning event fixes $S_x$ separately and joint diagonality gives commutation. If more is needed, W reverts to the coordinate route, which 4×4 fails ($|B_1|+|B_2|=|V|$). A `window-forces` verdict is pressure-tested against K-C4 and K-33 (§A.31).
