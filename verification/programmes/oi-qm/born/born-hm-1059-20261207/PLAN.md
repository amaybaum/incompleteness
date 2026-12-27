# L2 unit plan BORN-HM: what full mixture consistency adds to the pinned-window criterion (#1059)

Planning only, under the owner's planning-only authorization (#914 comment 7461487579) and the Lean-first directions (#914 comments 7465078572, 7465392532). Successor to BORN-WINDOW (branch `research/born-window-1059-20261207` at `0ac00a90a719a254a0ec6932afbcee266c0f3850`; results #1059 comment 7474041285). Branch: `research/born-hm-1059-20261207`, cut from that head. Record: `verification/programmes/oi-qm/born/born-hm-1059-20261207/`. No posit, manuscript, registry, census or `main` Lean change. Execution needs a new owner authorization.

## 1. Goal link (§A.47)

Serves #1059 (Foundational) and #914 comment 7463668990's Q2 and Q3. Lane criterion (owner, quoted): "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule." The unit decides whether BORN-WINDOW's sharpness survives full HM, and on which graphs full HM forces diagonal readouts. It does not decide H0 or W6.

## 2. Question and why

Notation as in BORN-WINDOW `RESULT.md`. Full HM is BORN-W6-SYMP's DQ (ii): whenever a preparation's fibre is a disjoint union of preparations' fibres, its state is their counting-weighted average; T3 (e)'s per-site instance is a special case. Its support form, **`hm2`**: for $i\neq j$ and every $x$, $\mathrm{Supp}_i(x)\le\bigvee_{x'\in\mathrm{fib}_{ij}(x)}\mathrm{Supp}_j(x')$. Define $K_i=N_i^T\cap\bigcap_{j\neq i}(D_i+N_j^T)$ and $\ell^K_t=\bigcap_iC_tK_i$.

**Question.** Given a $T$-diagonal decomposition with injective labels, `hm`, `hm2` and `det` on $T\cup\{t\}$: (Q-suff) does $\ell^K_t=0$ force $Q_t$ diagonal on $S$; (Q-class) for which graphs is $K_i=D_i$, so that $\ell^K_t=\ell_t$; (Q-sharp) does $\ell^K_t\neq0$ admit a model meeting full HM with $Q_t$ not diagonal?

**Why this one.** BORN-WINDOW's countermodel meets `hm` but not full HM, and its open items (N on C6; C4, stars, $K_{3,3}$) turn on that gap. The probe and TW say full HM collapses the pinned module to $D_i$ except where every other site is a twin of $i$ or its only neighbour; FH then eliminates with fewer reads, and NS is sharp elsewhere. N on C6 under `hm` decides only the weaker class.

**Exploratory probe (session-local `born-hm-probe/`; exact mod-$q$ algebra; float operator check; not a record).**
- `hmprobe.py`: with $T=\{0,1\}$, $K_i=D_i$ at every site of C4, C5, C6, C8, $K_{3,3}$, the cube, $K_{5,5}$ minus a matching and the 4×4 torus at $q=3,5,7$, so $\ell^K_t=\ell_t$ at every $t$ of a period, although $\ell^{01}_t\neq0$ at up to 30 times per period (none on the last four at $q=3$). At star leaves, at both sites of $K_2$ and at the ends of $P_3$, $K_i\neq D_i$.
- `twin.py`: $K_i=D_i$ exactly when $i$ is isolated or some $j\neq i$ has $N(i)\not\subseteq\{j\}$ and $N(i)\setminus\{j\}\neq N(j)\setminus\{i\}$ (418 site checks).
- `starprobe.py`: on the star $K_{1,3}$, $q=3$, $t=5$ and $t=11$, $\ell_t=0\neq\ell^{01}_t$. With $w=(e_{\rm centre},0)$, centre classical and leaves rotated, `det` and Born-equals-counting at $\{0,1,t\}$ hold and $\langle0|Q_t(C_t0)|0\rangle=1/3$. Float checks of the per-site instance pass (at most 20 fibres per site set); one leaf classical fails.

## 3. Lean targets

One standalone file importing Mathlib, `Parity.lean`, `GraphParity.lean` and `Window.lean`; namespace `BornHM`.

- **R (refinement, general).** In `T3.Model` with a decomposition $S\le\bigvee_\lambda S_\lambda$ on which the window readouts act as $[\lambda_s=\cdot]$, the $S_\lambda$ are independent, and $\mathrm{Supp}_i(F)\le\bigvee_{x\in F+N_i^T}S_x$ (from `det` on $T$). Under `hm2`, $\mathcal K\mapsto\mathcal K_i\cap(D_i+\mathcal K_j)$ preserves "every $\mathrm{Supp}_i(F)$ lies in the block of $F+\mathcal K_i$".
- **FH (sufficiency).** With $S=\bigoplus_xS_x$, $S_x\le S$: if every $\mathrm{Supp}_i(F)$ lies in the block of $F+\mathcal K_i$ with $D_i\le\mathcal K_i$, `hm` holds, `det` holds at $t$, and $\bigcap_iC_t\mathcal K_i=0$, then $Q_t(y)$ acts on $S_x$ as $[y=C_tx]$. Proof: `hm` and independence sum the supports over each $\mathcal K_i$-class to its block, `det` at $t$ fixes it, and the events intersect to $C_tx+\bigcap_iC_t\mathcal K_i$. Specialization control: $\mathcal K_i=N_i^T$ gives G1 on decomposed $S$.
- **TW (iff, over any nontrivial commutative ring; $\mathbb Z/9$ is a control).** One-round $K_i=D_i$ at $T=\{0,1\}$ iff the twin predicate of §2 holds. `K_eq_D_of` (if); `K_eq_D_only_if` (only if), via the witness $(Ae_i,0)\in K_i\setminus D_i$.
- **FW (corollary).** On graphs meeting BORN-GRAPH's window condition and the twin predicate at every site, over a finite field, under `hm`, `hm2` and `det` at $\{0,1,s,t\}$ with $\ell_s=\ell_t=0$: $Q_s$ and $Q_t$ commute on $S$. Instances: even tori (via `common_image_trivial`); $K_{3,3}$ and the cube at $q=5$, $\ell_s=\ell_t=0$ by `decide` or exact computation.
- **NS (sharpness).** Paper, general: $\bigcap_iK_i=\bigcap_iN_i^T$, and if $C_t\bigcap_iN_i^T\ni C_tw\neq0$, the model with every state Fourier-rotated on the lines $z+\mathbb Zw$, classical readouts at $T$ and $Q_t=WQ^{\rm cl}_tW^\dagger$ meets full HM, DQ (i) on $T\cup\{t\}$ and the decomposition, with $Q_t$ not diagonal on $S$. The star instance as an exact model (K-star). Whether $\ell^K_t\neq0$ with $C_t\bigcap_iK_i=0$ admits a model is open; a kernel theorem for it, in the `hm2` class only, is a stretch.
- **PL (stretch).** The paper links over finite-dimensional complex spaces: full HM gives `hm2` (ranges of positive sums), DQ (i) gives `det`.

## 4. Preserved results (controls)

Every BORN-WINDOW, BORN-GRAPH, BORN-PARITY-LEAN and BORN-W6-SYMP theorem and exact output; T4's ring countermodels (paper), which meet HM where $\ell_t\neq0$. A contradiction stops the unit.

## 5. Hypotheses (no posit-ledger change)

Full HM (BORN-W6-SYMP), through `hm` and `hm2`; DQ (i) on a stated window (`det`); a $T$-diagonal decomposition with injective labels, supplied by BORN-GRAPH on window-condition graphs and assumed on C4 and the star. Nothing new is posited (§A.50 items 2 and 6 do not apply); no physical or empirical support is supplied here.

## 6. Decision rule (preregistered)

Verdicts come only from build exit status, `#print axioms` (within `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `native_decide`) and exact scans, printed over green controls.

**Controls.**
- K-spec: FH at $\mathcal K_i=N_i^T$ restates `pinned_window_graph` on decomposed $S$.
- K-nonvac: the classical model meets `hm`, `hm2`, `det` and the decomposition, so FH is not vacuous.
- K-prior: the BORN-WINDOW C4 model violates `hm2` (exact), and C4 has $\ell^{01}_2\neq0$ and $\ell^K_2=0$.
- K-twin: TW against scans of $K$ on every §2 graph, $K_4$, $K_n$, stars and $P_4$ at $q=3,5,7$, plus a $\mathbb Z/9$ enumeration.
- K-star: the star model in exact cyclotomic arithmetic. Full HM is decided by the identity $\rho_c=|F_c|^{-1}\sum_{z\in F_c}W|z\rangle\langle z|W^\dagger$ for every preparation, $W$ the Fourier transform on each line $z+\mathbb Zw$, which gives every DQ (ii) relation by linearity. Checked exactly: $W$ unitary and line-block-diagonal, every centre fibre a union of lines, the identity on every single-site fibre, `det` and Born-equals-counting at $\{0,1,t\}$, and the diagonal entry $1/3$.
- Countercontrols: one leaf classical must fail full HM, and $w\notin\bigcap_{\text{leaves}}K_i$ must fail `det` on $\{0,1\}$ (e.g. $w=(0,e_{\rm centre})$ at time 0).

**Labels.**
- Q-suff: `fh-forces` (FH, R and FW kernel-checked with one instance); `fh-only` (FH and R only, stalled lemma named); `undecided`.
- Q-class: `twin-iff` (both directions kernel-checked); `twin-if`; `undecided`.
- Q-sharp: `fh-sharp` (the exact star model with K-star green); `fh-iff` (a model in the `hm`, `hm2`, `det` class whenever $\ell^K_t\neq0$, kernel-checked, FH being the other direction; it does not reach full HM); `fh-not-sharp` (a kernel proof of diagonality at the star instance); `undecided`.

**Verdict templates.**
- "Under `hm`, `hm2`, `det` on $T\cup\{t\}$ and a $T$-diagonal decomposition, $\ell^K_t=0$ suffices for diagonal $Q_t$ on $S$ (`[names]`); $K_i=D_i$ exactly under the twin predicate (`[if]`, `[only if]`)."
- "On [class], readouts at $s$ and $t$ commute on $S$ with `det` at $\{0,1,s,t\}$ (`[names]`), conditional on full HM through [kernel or paper] links."
- "At $K_{1,3}$, $q=3$, $t=5$, where $\ell_5=0$, a model meeting full HM, DQ (i) at $\{0,1,5\}$ and the decomposition has $Q_5$ not diagonal on $S$ (exact)."

**Reach.** `fh-forces` moves the second read of BORN-PARITY-LEAN's `readouts_commute` (window $\{0,P-1,s,t\}$, weakest HM, $\ell_s=\ell_t=0$) from $P-1$ to $1$, at the price of full HM; against W it drops the read at 2. It reaches $K_{3,3}$ and the cube, and C4 given the decomposition, but not $\bigvee_mU^mS$, H0, W6 or the Born rule; on twin-free graphs its criterion is BORN-GRAPH's $\ell_t$. `fh-sharp` shows that even under full HM the window $\{0,1\}$ does not do the work of $\{0,P-1\}$ (at the star, $\ell_5=0$).

## 7. Method, first cheap check, stops

Lean-first (§A.47 item 5).
- **First cheap check (about 3 CPU-minutes).** Rerun the probes in the unit's own code, K-star in exact cyclotomic arithmetic; it selects whether FH or NS is formalized first.
- **Stops.** A failed control; a contradiction with §4; a hypothesis outside §5; FH beyond about 800 lines, or FW beyond two sessions (the result then stays at FH with the gap named); any step outside authorization.

## 8. Scope, §A.42 item 8 trace, resources

**Scope.** Finite graphs, the additive odd-prime fragment, the §5 class, $S$ only.

| Reference | Used for | Classification |
|-|-|-|
| BORN-WINDOW `0ac00a90` | `Window.lean` imported (`Pin`, `EllPin`, `pinned_window_graph`); C4 model for K-prior | support off `main`: lands only with or after it |
| BORN-GRAPH `13ded97a` | `GraphParity.lean` (`S_le_iSup_Spt01`, `common_image_trivial`, window condition) | support off `main`: same |
| BORN-PARITY-LEAN `2df2c34a` | `Parity.lean` (`T3.Model`, `PVM`); `readouts_commute` as the Reach comparator | support off `main`: same |
| BORN-W6-SYMP `270b4d8d` | definition of full HM, T3 (e), T4 | support off `main`: same |
| #1059 c.7474041285; #914 c.7461487579, 7465078572, 7465392532, 7463668990 | results, authorization, method, goal link | provenance |
| session-local `born-hm-probe/` | discovery | provenance; every number is regenerated |

**Resources.** One writer, one independent non-author reviewer, one or two sessions, one Lean file (about 500–1000 lines), ordinary CI, no dispatch.

**§A.19 and literature.** No hits on `main` for "mixture consistency" or twin vertices; prior art: ranges of positive sums, twin vertices, Kalman observability; none on mixture-refined pinned modules.

## 9. Assumption most likely wrong

That the probe's star model meets full HM: the float check covered at most 20 fibres per set and only the per-site instance; K-star's identity decides every DQ (ii) relation exactly. Second: that FH needs only independence of the $S_\lambda$. A favourable `fh-forces` is pressure-tested against K-prior and the star (§A.31).
