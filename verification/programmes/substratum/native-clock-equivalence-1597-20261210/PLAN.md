# #1597 paper plan: Can native clocks on the factorized observer branch detect uniform motion relative to the lattice update frame?

Draft plan, Revision 1. Nothing here is authorized for execution. Base: `origin/main` at `38e846035` (2026-12-10). All paths are at that commit unless marked off-`main`.

## 1. Goal link and accountable Issue

**Accountable Issue.** #1597 (OI-MM). Its tier is Supporting, by the owner's ranking (#914 c.7446188258, recorded at #1597 c.7446225067). Related: #1782 (closed; its result is on `main`) and #1461 (shared structure catalogue).

**Goal link (§A.47).** This serves #1597's primary question: whether observational incompleteness can make absolute motion operationally indistinguishable. It applies the owner's framing: "investigate what conditions make two physical descriptions related by uniform motion observationally equivalent. The microscopic clock then becomes one possible test of the general result, rather than a prerequisite for deriving it" (owner `amaybaum`, 2026-12-05, quoted at #1597 c.7446225067).

The plan decides the following. On the conditional observer-level branch of SM Theorem 4, does a clock-and-signal sector built only from the branch's own free excitations satisfy observational equivalence under uniform motion? If not, at which order in velocity, and in which sector (boost or rotation), do native readings first depend on the lattice update frame? It does not decide:
- a Michelson–Morley fringe;
- rod behaviour;
- interacting corrections;
- the branch's descent from $\varphi$;
- physical measurement sourcing.

**Owner reason (§A.47 item 2).** The tier is Supporting and higher-tier items exist. Execution therefore needs a recorded owner reason in the owner's execution decision. Supplying it is left to the coordinator.

**Writer.** The track's recorded writer (Claude, #1597 c.7441457766), subject to a new owner execution decision.

## 2. Question

**Q-NC.** The setting is the normalized matrix branch of SM Theorem 4 (`papers/SM.md:354`). It is conditional on P1 and P2 (§4); its closure from $\varphi$ and the descent of observer-level CI are open.
- A massive block $\mu_a=\cos m_a$, $0<m_a<\pi/2$, gives the clock: a free localized packet whose carrier phase is read ideally (H-READ).
- A massless block ($\mu=1$) gives the signal pulses.

Under H-PK, each clock defines a rate function $R_a(\mathbf v)$, its carrier cycles per update along a group trajectory of lattice velocity $\mathbf v$. Q-NC has two parts.

**(a) Characterization, collinear and per direction.** Take configurations whose clocks and pulses lie on one line of direction $\hat e$. Prove each direction separately:
- (→) If $R_a(v\hat e)=m_a\sqrt{1-K(\hat e)v^2}$ with $K(\hat e)=1/c(\hat e)^2$ for every block used, then O1–O3 (§5) are independent of the apparatus's lattice velocity $u$, exactly.
- (←) Prove from O3 (and, if needed, O1 and O2) that $u$-independence forces this form along $\hat e$, using no hypothesis outside §4.

Here $c(\hat e)$ is the signal speed defined in step 1. Non-collinear configurations are outside (a) unless closed within budget; a closed case is reported with its own hypotheses.

**(b) Application.**
- Compute $R_a$ for the branch's blocks through $O(v^4)$, including the cubic $O(k^4)$ term.
- Decide the lowest order at which some O1–O3 reading depends on $u$ (boost sector), or on $\hat e$ with $u=0$ (rotation sector).

**Why this is the next question.**
- The rule's native structures K1 and K2 exist only at rest. Fed formation fails (`verification/programmes/substratum/localized-standard-launch-1597-20261205/RESULT.md`), and the fixed structure lists give no moving composite (`verification/programmes/substratum/structures-1597-1461-20261205/S1S2-RESULT.md`, `S3-RESULT.md`). A substratum-level moving clock is therefore blocked at preparation.
- Both moving-laboratory papers stop at the missing matched preparation of rods and clocks (off-`main` provenance, §3).
- On the conditional branch of SM Theorem 4 (P1, P2), and only under H-PK and H-READ, a free packet supplies the same idealized standard at rest and moving. No native phase readback is supplied (#1782 RESULT).
- No corpus result states whether such standards read the lattice frame.

## 3. Prior results and what is ruled out

| Source | Establishes | Here |
|---|---|---|
| SM §3.1 scope, `papers/SM.md:130` | Leading relativistic dispersion. Boost and rotation violations are $O(k^4)$ at tree level. Radiative stability is open. | Signal input |
| SM Cor. 1b, Thm 1, `:270,:278` | Conditional normalized scalar branch | Massless block |
| SM Thm 4, Lemma 4a, remark, `:354,:364,:368` | $\cos\omega_a=\mu_a f(\mathbf k)$. Gives $c_a^2=(a^2/d)m_a\cot m_a$ and $1-c_a/c\simeq m_a^2/6$, so species-dependent limiting speeds. | Through $O(k^2)$ each massive block is a hyperboloid with its own cone. The $O(v^2)$ boost verdicts for O2 and O3, and the $O(k^2)$ kernel lemma (that $\alpha$ cancels in $c_\mu^2/c_1^2=m\cot m$), are **corollaries of Lemma 4a plus step 2**, not findings. |
| Main §3.5, `papers/Main.md:690-696` | Rest-frame lemma (horizon hypothesis); boost/rotation inequivalence | Context only. Not a premise (P5 below). |
| `localized-standard-launch-1597-20261205/RESULT.md` (on `main`, `c48e6c0d`) | Formation fails at ticks 2–3. Launch and identity are unreached. | **Ruled out:** further feed or launch designs for RZ structures |
| `structures-1597-1461-20261205/S1S2-RESULT.md`, `S3-RESULT.md` | 23 contact representatives. The I1 bound case is K2. | **Ruled out:** contact enumeration and collision routing |
| #1772 RESULT, off-`main` `research/moving-laboratory-1597-20261205` at `04de036d` | Conditional fringe controls. First unsupported step: matched preparation. | Provenance only. Not repeated. |
| #1776 RESULT, off-`main` `research/moving-clock-calibration-1597-20261205` at `dd89d65d` | Stored-ion product identifiability | Provenance only. Not repeated. |
| `gravity/lat-exp-873-20261130/CHECKPOINT-S4.md:158` | "Lattice-frame clocks built from the fixed rule tick one update per update everywhere (C-LOC)" | Context |

**Duplication search.** "Time dilation", "twin", "Bondi", "clock comparison", "Kennedy–Thorndike", "Hughes–Drever" and "proper time" were searched over `papers`, `book` and `verification/programmes`. No clock-rate law on any branch was found. The executor repeats the search under §A.19 before writing any negative statement.

**Discovery-bearing content:**
1. H-PK as a stated and proved clock law.
2. Characterization (a), both directions, from native readings.
3. The rotation-sector order, set by the massive block's $O(k^4)$ cubic term.
4. Optionally, the kernel dependence at $O(k^4)$.

## 4. Inputs and premises (no new premise adopted)

| ID | Premise | Status | Source |
|---|---|---|---|
| P1 | Normalized matrix branch: $D=-I$, real-diagonalizable $M$, factorized "one kernel times $M$" | Conditional; closure from $\varphi$ open | SM `:354-368` |
| P2 | Observer-level CI giving $f(\mathbf k)=\frac13\sum_j\cos k_j$ | Conditional; descent open | SM `:270-278` |
| P3 | Free blocks only | Scope restriction | — |
| P4 | Cubic lattice, $d=3$ | Spatial constitution, as in the posit ledger | Main `:750` |
| P5 | Frame $n$ = the update frame of P1's rule (simultaneous updates) | Property of P1 | SM `:354` |
| H-PK | A packet of width $\gg a$, over legs shorter than its spreading time, carries its carrier phase along its group trajectory | Derivation hypothesis. Proved in step 2 or reported as a gap. | — |
| H-SIG | A signal pulse of carrier $|\mathbf k_s|a\ll1$ and width $\gg a$ moves at its group velocity, with an error stated at each order (step 1) | Derivation hypothesis. If it fails, the result is UNDECIDED. | — |
| H-TURN | Launch and turnaround are supplied, have negligible duration and add bounded phase | Supplied apparatus (#1597 c.7441143266: supplied excitations and launch infrastructure are inputs) | — |
| H-READ | Cycle counts and pulse arrivals are read ideally | Supplied idealization. Native readback is open (#1782 RESULT). | — |
| Comparators | C1–C4 and C7 (§7) | Not adopted as OI dynamics | — |

**No new physical premise is adopted.** Main §3.5's horizon hypothesis is not used.

**Results not used.** The following decide nothing here, because the observables are classical counts at local events:
- Barandes indivisibility;
- P-indivisibility;
- hidden-memory and readback results;
- Wolpert-type limits.

**Recursion.** Embedded recursion fixes $\mathcal O$: an observer built from the same blocks has no external standard. $\mathcal O$ therefore consists only of native count ratios and native Doppler factors, and never lattice velocities.

## 5. Method (paper derivation, in order)

**0. Literature (≤10 min).**
- Bondi k-calculus.
- Mansouri–Sexl and SME clock-comparison parametrizations.
- Coleman–Glashow.
- Ignatowsky, cited as context only and not used in any proof.

Record what was read. Make no novelty claim.

**1. Definitions, fixed before step 2.**
- **Signal speed.** $c$ is the $k\to0$ cone of the massless block (Lemma 4a, isotropic). $c(\hat e)$ is the group speed of the H-SIG pulse class along $\hat e$: carrier $\mathbf k_s$ along $\hat e$, width $\ell_s$. Its departure from $c$ is $O((k_sa)^2)$. State the condition on $k_sa$ under which this departure stays below each order decided, or list it as an UNDECIDED trigger.
- **Clock packet.** Carrier $\mathbf k$ with $\nabla\omega_a(\mathbf k)=\mathbf v$; its size is $|\mathbf k|a\sim m_a v/c_a^2$ in lattice units. "Order $O((ak)^2v^2)$" refers to this clock-carrier momentum, never to the pulse momentum.
- **O1 (native twin).** A home clock moves at lattice velocity $u\hat e$. The traveller is the same block and starts at the home clock.
  - Outbound leg: prepared so that the home clock measures the Bondi factor $k$ for pulses the traveller emits. That factor is the home-clock count per received pulse interval over the traveller-clock count per emitted interval. The traveller turns after a fixed count $N_1$ on its own clock.
  - Inbound leg: prepared so that the home clock measures the factor $k^{-1}$ (the receding-to-approaching swap), and run until reunion. Reunion is a native event.
  - Reading: $\rho_1(u;k,N_1,\hat e)=N_{\rm trav}/N_{\rm home}$ at reunion. Every input is a native count, so neither a composition law nor a lattice velocity enters.
- **O2.** Two co-located, co-moving packets of blocks $a$ and $b$. Reading: $\rho_2(u)$, their cycle-count ratio.
- **O3 (Bondi reciprocity).** Two inertial packets $A$ and $B$ of one block on the line $\hat e$ exchange pulses. Reading: $k_{AB}$ and $k_{BA}$. The criterion is $k_{AB}=k_{BA}$ for every pair, and is internal.
- **Sector criteria.** Boost-sector equivalence through order $N$: $\rho_1$ and $\rho_2$ are independent of $u$, and $k_{AB}=k_{BA}$. Rotation-sector equivalence: at $u=0$, the readings are independent of $\hat e$.

**C-pre. Control expectations.** Before step 2, complete the §7 control table entries marked "C-pre". Use standard continuum kinematics only (exact rate functions, lattice-frame pulse speeds), not steps 2–6. Record the digest of the table in RESULT.

**2. Clock law.**
- Derive $R_a(\mathbf v)=\omega_a(\mathbf k)-\mathbf k\cdot\mathbf v$ at $\mathbf v=\nabla\omega_a(\mathbf k)$, by stationary phase on the branch's exact plane waves.
- Bound the error terms: spreading and envelope phase.
- State the relation between width, leg duration and $N$ under which they stay below $O(v^N)$.
- At a saddle (C3), $R$ is defined only on the sector where the derivation holds. Otherwise report the Hessian signature.
- If $O(v^2)$ cannot be closed, the whole unit is UNDECIDED.

**3. Characterization (a).**
- (→): exact 1+1 kinematics with a common $K(\hat e)=1/c(\hat e)^2$.
- (←): from O3 alone, collinear. Write $k_{AB}$ and $k_{BA}$ in terms of $R$ and $c(\hat e)$, and decide whether reciprocity for all pairs forces $R(v\hat e)^2\propto1-v^2/c(\hat e)^2$. Then decide whether O1 and O2 add anything. O2 is insufficient alone for any model with $R_a=m_a g(\mathbf v)$, $g$ universal; see C2.
- Any group, isotropy or other hypothesis used is labelled and carried into every conclusion of (a).
- Where only one direction closes, state that direction only.
- If budget runs out, (←) is reported "open"; it is not compressed.

**4. Branch computation.**
- Expand $\cos\omega=\cos m\,f(\mathbf k)$, with $f=1-k^2/6+\sum_jk_j^4/72+O(k^6)$, about $\omega=m$ through $O(k^4)$.
- Legendre-transform to $R_a(\mathbf v)$ through $O(v^4)$. Keep the isotropic part separate from the part $\propto\sum_jv_j^4-\frac35v^4$.
- Mark the $O(v^2)$ term as Lemma 4a restated (check C5).

**5. Kernel dependence (optional).** At $O(k^2)$ the result is Lemma 4a's own proof and is recorded as such. At $O(k^4)$, decide whether the clock-cone mismatch depends on the kernel's quartic terms.

**6. Evaluate O1–O3 on the branch through $O(v^4)$, per sector.**
- The $O(v^2)$ boost entries are recorded as Lemma 4a corollaries.
- New entries are the rotation sector and any $O(v^4)$ boost entry, each as an exact expression in $m_a$, or shown to vanish.

**7. Magnitude.** Give lattice units with $\tau$ symbolic. No bound comparison is made beyond citing SM `:368`.

## 6. Preregistered decision rule

Every verdict line in RESULT begins: "On the conditional branch of SM Theorem 4 (P1, P2), under H-PK, H-SIG, H-TURN, H-READ, for free blocks (P3): …". Sectors: B (dependence on $u$) and R (dependence on $\hat e$ at $u=0$). Orders: $O(v^2)$, $O(v^4)$, $O((ak)^2v^2)$, where $k$ is the clock carrier.

- **EQUIV(S, N):** every O1–O3 reading in sector S is independent through order $N$, by exact algebra.
- **READS(S, N):** a named reading has an order-$N$ term whose closed-form coefficient in $m_a$ (and $m_b$) is proved nonzero on a stated range. The verdict names the reading, the minimal apparatus and every hypothesis used.
- **Characterization:** "(→) proved / open", and "(←) proved / open, from {O3 | O3+O1 | …}, with labelled added hypotheses {…}", per direction $\hat e$ class (axis, face diagonal, body diagonal, general).
- **UNDECIDED(order):**
  - the H-PK or H-SIG error reaches that order;
  - a coefficient's vanishing is unsettled within budget;
  - computation is needed (the computation gate);
  - a C-pre entry is not reproduced.
- **Output class (§A.31):**
  - $O(v^2)$ boost entries and the $O(k^2)$ lemma: CONFIRMING (Lemma 4a).
  - Items 1–4 of §3: NEW, POSITIVE or ELABORATING, as found.

Verdict text is generated from derived expressions. No branch value is expected here.

## 7. Controls

Expected verdicts are fixed in advance. Entries marked "derived" were derived in writing this revision by continuum kinematics: with lattice-frame pulses of speed $c_s$, $k_{AB}/k_{BA}=(R_B/R_A)^2(c_s^2-v_A^2)/(c_s^2-v_B^2)$. The method must reproduce each entry; "not all EQUIV" is not a pass.

| Control | Model | O1 | O2 | O3 |
|---|---|---|---|---|
| C1, positive | $\omega^2=m^2+c^2k^2$ for two masses; pulses at $c$ | EQUIV(B, R) at all orders (derived: Lorentz invariance) | EQUIV at all orders (derived) | EQUIV at all orders (derived) |
| C2, Galilean countercontrol | $\omega=m+k^2/(2m)$ in rest-energy units $c_0$, so $R_a=m_a(1-v^2/2c_0^2)$; pulses at fixed lattice speed $c_s\neq c_0$, untuned | $O(v^2)$: EQUIV(B) (derived); $O(v^4)$: C-pre | EQUIV at all orders (derived: universal $g$). Decides "O2 alone insufficient". | READS(B, $v^2$), coefficient $\propto c_0^{-2}-c_s^{-2}$ (derived). Tuned sub-case $c_s=c_0$: READS(B, $v^4$) (derived). |
| C7, distinct cones | Hyperboloids with $c_a\neq c_b\neq c$; pulses at $c$ | $O(v^2)$: C-pre; $O(v^4)$: C-pre | READS(B, $v^2$), $\propto c_a^{-2}-c_b^{-2}$ (derived) | READS(B, $v^2$), $\propto c_a^{-2}-c^{-2}$ (derived) |
| C3, saddle modes of the scalar branch at $\mathbf k^*\in\{0,\pi\}^3$ with mixed entries | Indefinite Hessian; pulses from the $k\to0$ cone | READS(R, $v^2$) (derived: sign-indefinite rate change) | n/a (one species) | READS(B, $v^2$) along the direction where $R$ increases (derived). Cutoff-scale, so not a low-energy result. |
| C4, H-ADD comparator | $\cos\omega=f(\mathbf k)-\epsilon$; clock cone $c^2/c_1^2=m/\sin m>1$ (superluminal; a comparator property, not the branch's) | C-pre | READS(B, $v^2$) between distinct $\epsilon$ (derived) | READS(B, $v^2$) (derived) |
| C5, symmetry and exactness (§A.21) | Every derived $R_a$ | Checks: $R_a(\mathbf v)=R_a(-\mathbf v)$; $O_h$ invariance; the $O(v^2)$ term reproduces Lemma 4a's $c_a$; $m\to0$ recovers the massless cone. A failure voids the affected verdicts. | | |
| C6, exact diagonal check | Along $\mathbf k\parallel(1,1,1)$, $\frac13\sum_j\cos k_j=\cos(k/\sqrt3)$ exactly. The closed form for $\cos\omega=\mu\cos k$ (SM `:126` setting), with $k\to k/\sqrt3$, must match step 4 on the body diagonal. Also derive the axis closed form from $\cos\omega=\mu(2+\cos k)/3$; the axis and diagonal together bracket the cubic harmonic. | | | |

**Invariant→checkpoint table (§A.41).**

| Invariant | Checkpoint |
|---|---|
| Observables and decision rule fixed before computation | Step 1 text and §7 table digested in RESULT before step 2 |
| O1 is native: no lattice velocity or tested composition law | Step 1 definition audited against $\mathcal O$ (§4) before C-pre |
| Controls evaluated against their preregistered entries before any branch verdict | C1–C7 results tabulated beside the expected entries; every mismatch is reported |
| Clock law valid at each order decided | Step 2 error condition, checked per verdict order |
| Signal-pulse correction below each order decided | Step 1 H-SIG condition, checked per verdict order |
| (←) uses no hypothesis outside §4 | Step 3 hypothesis list compared with §4; any extra is labelled and appears in every (a) conclusion |
| Each equivalence direction separately witnessed | Step 3 reports (→) and (←) separately |
| Conditional status carried | Every RESULT verdict line starts with the §6 prefix; checked line by line |
| Lemma 4a restatements labelled | Every $O(v^2)$ boost entry and the $O(k^2)$ lemma carry the CONFIRMING label |
| Lemma 4a reproduced | C5 at $O(v^2)$, before any $O(v^4)$ verdict |
| Exact, not floating-point | Closed forms only. An optional script is exact symbolic and separately authorized. |
| No new premise | RESULT premise table equals §4 plus labelled step-3 hypotheses |
| Off-`main` content used only as provenance | §A.42 item 8 trace table for the #1772 and #1776 citations |

## 8. Scope and stops

**EQUIV.** Holds only on the conditional branch (P1, P2), under H-PK, H-SIG, H-TURN and H-READ, for free blocks, for the stated readings and orders, and for collinear configurations unless stated. It establishes none of the following:
- a Michelson–Morley null;
- rod behaviour;
- interacting or composite equivalence;
- descent from $\varphi$;
- anything about K1 or K2;
- measurement sourcing.

**READS.** States detection of the update frame by native readings within this branch only. It does not establish:
- detectability in nature, since magnitudes scale with $\tau$ and interactions are unexamined;
- failure of other observer-level extensions.

**Manuscript.** No change is proposed. Any bearing on SM `:368` or Main §3.5 goes to the owner only.

**Stops:**
- the hand budget is exhausted;
- any step needs computation (gate, then owner);
- a premise outside §4 is needed and cannot be carried as a labelled hypothesis;
- C1 or C5 fails, or a C-pre entry is not reproduced;
- H-PK is not closed at $O(v^2)$.

## 9. Budget

- **Executor time.** 120 min of paper work:

  | Step | Time |
  |---|---|
  | 0 | ≤10 min |
  | 1 and C-pre | ≤25 min |
  | 2 | ≤20 min |
  | 3 | ≤30 min |
  | 4–6 | ≤30 min |
  | RESULT | ≤5 min |

  If step 3 overruns, (←) is reported open.
- **Compute.** None required. Optionally, one exact SymPy script under separate owner authorization (series and Legendre transform through $O(k^4)$, C6 closed forms, C-pre algebra; under 60 s).
- **Independence of $O(v^4)$ verdicts.** The second derivation is the result reviewer's own, or the authorized script. Otherwise $O(v^4)$ verdicts are labelled single-derivation.
- **Review.** One independent non-author result review.

## 10. Deliverables

`verification/programmes/substratum/native-clock-equivalence-1597-20261210/`:
- `PLAN.md`
- `RESULT.md`: verdict table with prefixes, C-pre table and digest, derivations, controls C1–C7, §A.42 item 8 trace.
- optional, if authorized: `clock_law_check.py` with its deterministic output.

Placement follows §A.36.

**Main risk.** The $O(v^2)$ boost sector is already fixed by Lemma 4a, so the yield rests on four things:
- proving H-PK;
- the (←) direction from native readings;
- the rotation-sector order;
- the $O(v^4)$ entries.

H-PK or H-SIG error terms may leave $O(v^4)$ UNDECIDED.

## Revision 1 (response to the independent plan review)

| Change | Finding |
|---|---|
| O1 redefined natively. Legs are fixed by the home clock's measured Bondi factors $k$ and $k^{-1}$, a traveller count $N_1$, and reunion. The composition-law and lattice-velocity parametrizations are removed (§5 step 1; invariant row). | B1 |
| (a) restated as collinear with direction-dependent $K(\hat e)$. (←) is to be proved from O3 (then O1, O2) without Ignatowsky. Ignatowsky is demoted to context. Any added hypothesis is labelled and carried. "Open" if budget runs out. New invariant row. | B2 |
| C6 moved to the body diagonal, where the d=1 form matches exactly after $k\to k/\sqrt3$. Axis closed form from $(2+\cos k)/3$ added. | B3 |
| C2 given lattice-frame pulses at an untuned $c_s\neq c_0$ (tuned sub-case listed). C7 added: distinct cones, failing at $O(v^2)$. Every control has per-observable, per-order expected verdicts fixed in advance (derived, or C-pre by continuum kinematics before step 2). The weak "not all EQUIV" criterion removed. Universal-$g$ insufficiency of O2 stated. | B4 |
| $O(v^2)$ boost verdicts and the $O(k^2)$ kernel lemma relabelled as Lemma 4a corollaries (CONFIRMING). "New here" and "Main risk" rewritten. Discovery-bearing items listed. | N1 |
| §6 verdict prefix carries P1, P2, H-PK, H-SIG, H-TURN, H-READ and P3. The §2 "why next" sentence made conditional. Invariant row added. | N2 |
| P5 sourced as the update frame of P1's rule. Main §3.5's horizon hypothesis is context only. | N3 |
| $c$ defined as the $k\to0$ cone. $c(\hat e)$ and the pulse class (carrier, width) defined, with H-SIG and an UNDECIDED trigger. $O((ak)^2v^2)$ tied to the clock carrier. | N4 |
| §1 states that execution needs the owner's §A.47 item 2 reason; supplying it is left to the coordinator. | N5 |
| Second $O(v^4)$ derivation = reviewer's or authorized script, else labelled single-derivation. Budget raised to 120 min, with (←) reported open on overrun. | N6 |
| Invariant table completed: controls before verdicts, native O1, (←) hypotheses, conditional status, restatement labels, H-SIG. | N7 |
| C3: $R$ defined on its valid sector or signature reported. C4: superluminal clock cone noted as a comparator property. | N8 |
