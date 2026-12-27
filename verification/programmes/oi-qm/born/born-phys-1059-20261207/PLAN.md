# L2 unit plan BORN-PHYS: which physical property of the observer interface, if any, fixes the record-weight exponent (#1059)

Planning only, under the owner direction (`amaybaum`, 2026-12-07, #914 comment 7479733543): "The strongest candidates are … physical Born-rule derivation …. Continue using Lean-driven discovery as the default." Per #914 comment 7479834483, QM is not presupposed. Successor to BORN-HM (branch `research/born-hm-1059-20261207` at `4cffd46a374d39f917ac0ee2865ab4ecf0e97944`). Branch `research/born-phys-1059-20261207` from that head. Record: `verification/programmes/oi-qm/born/born-phys-1059-20261207/` (layout as BORN-HM). No posit, manuscript, registry or `main` Lean change; execution needs owner authorization.

## 1. Goal link (§A.47)

Serves #1059 (Foundational) and #914 comment 7463668990's Q3. Lane criterion (owner, quoted): "Establish H0 or W6 through physical counting and dynamics, without presupposing the Born rule." The unit decides whether the native interface supplies a non-monomial action on records, where every route to an exponent meets. It bears on H0 or W6 only if D4 returns `nonmonomial-native`, and only conditionally (§6 Reach).

## 2. The missing step

Proved results fix weights only on native preparations. In Main §3.4, $p=|U|^2$ is part of the definition of $Q_{\rm fb}$. §3.1 excludes every even $p\ge4$ under its five conditions, all open: power readout, amplitude linearity, phase-free encoding, grid normalization with $N\ge4$, and non-monomial action (H0–H3 and P6 in BORN-EXP's labels). By §3.1 (iii), $p=2$ and $p=1$ both admit mixing maps. BORN-W6-SYMP to BORN-HM: DQ (i) with HM forces diagonal readouts on $S$ wherever $\ell^K_t=0$; the non-diagonal models (T4, $K_{1,3}$) have states chosen to reproduce counting.

**Missing step:** a physical interface property that extends weights to all states (P7) and fixes the exponent; a model built to match statistics represents them (§A.29).

**Kinematic separation.** DQ (i) is stated with the trace rule $\operatorname{tr}(\rho_cU^{-t}P_yU^t)$, quadratic in amplitudes by definition, so every BORN-W6-SYMP to BORN-HM model has $p=2$ built in. Exponent questions are posed only in the H0 class (amplitude vectors, power readout $|\cdot|^p$, linear action); a DQ result enters it only through a stated translation flagged as carrying $p=2$.

**Question.**
(a) Does a §3 candidate force an exponent beyond native preparations; (b) is it carried by the property or by assumed kinematics; (c) does the native dynamics supply what it needs; (d) does the native interface instead supply a non-quantum effective rule (non-negative mixing with $p=1$, or no selection), recorded as a finding on the same footing?

**Why this node (§A.12, §A.31).** Fine-graining and covariance fix the exponent only through the norm the reversible action preserves; permutations preserve every $\ell^p$ norm. For $p\ne2$, linear maps preserving $\sum_x|\psi_x|^p$ on all complex vectors are monomial (Banach–Lamperti; BORN-MIX B-b2, conditional on P7's all-state form). On phase-free inputs alone, $p=1$ admits stochastic mixing (Main §3.1 (iii)). The decisive node is D4: does the native interface supply a non-monomial action on records, and of which kind?

## 3. Candidate properties (introduce, then challenge)

Support: mathematical / physical / empirical; none adopted.

- **RS, record stability.** *Physical:* re-reading a record gives the same value. *Support:* consistent / motivated by MEAS-REC / observed.
- **TY, typicality.** *Physical:* weights are counting fractions of microstates (W4). *Support:* consistent / motivated, not derived / none distinctive.
- **NC, interface noncontextuality.** *Physical:* a record's weight does not depend on co-written records. *Support:* consistent / partial / probabilistic form compatible with observation, deterministic form refuted (Kochen–Specker).
- **EN, envariance.** *Physical:* operations outside the causal cone leave weights unchanged (finite coupling range). *Support:* consistent / invariance only, fine-graining FG unsupported (W6 at its core) / no-signalling observed.

**Cited, not re-proved.**
- RS and TY on native states select no exponent (BORN-MIX B-a).
- Fine-graining fixes the exponent only through the embedding norm: for $e_k\mapsto n_k^{-1/r}\sum_{j\in B_k}f_j$, consistency holds iff $n_k^{1-p/r}$ is constant in $k$ (iff $p=r$ with two distinct block sizes; every $p$ with equal sizes). This is B-b1's hidden assumption and the Barnum and Schlosshauer–Fine critique of Zurek.
- Stabilizer families at odd $q$ admit non-Born deterministic noncontextual frame functions (Gross 2006; Howard et al. 2014). For any finite family with two non-commuting rank-one projectors, $FF(\mathcal R)$ is a polytope and the Born image is not (paper lemma, in `RESULT.md`). NC fixes $p=2$ only on the full projection lattice (Gleason, $\dim\ge3$; Busch), through the inner product defining the contexts.

## 4. Lean target

One standalone file, `BornPhys.lean` (Mathlib; BORN-HM modules only where named).

**L4 `blockMonomial_of_diag` (the D4 link).**
- *Setting.* Let $K=\bigvee_mU^mS$, with $K=\bigoplus_xK_x$ the joint eigenspaces of $\{Q_t\}_{t\in\mathbb Z/P}$. Assume injective labels $x\mapsto(C_tx)_t$ and $C_{t+1}=C_tM$.
- *Statement.* If every $Q_t$ is diagonal on $K$, then $UK_x\subseteq K_{Mx}$: monomial at the record level, arbitrary inside blocks.
- *Reuse.* `reversibleExtension_conj_monomial` (`OIBridge/LiftSource.lean`), or state the difference.
- *Non-vacuity (K-nonvac).* A native model meeting the hypotheses, some $\dim K_x\ge1$, $S\ne K$.

## 5. Exact finite computation (where Lean is not apt)

**C-P6.**
- *Instances.* C4, C5, C6, $K_{1,3}$, $K_{3,3}$ and the cube, at $q=3,5$.
- *Times.* List every $t<P$ with $\ell^K_t\ne0$.
- *Result.* An exact DQ (i)+HM model with $U$ non-monomial on $K$, classified `native` or `fitted` (§6) and non-negative or not on records; or the time is marked open.

## 6. Decision rule (preregistered)

Verdicts come from build exit status, `#print axioms` (within `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `native_decide`) and exact outputs, over green controls; otherwise void.

**Native and fitted (defined in advance).** `native`: a rule stated before the counting laws are evaluated (e.g. Weil covariance from the symplectic update) fixes the preparation-to-state map, and no state is solved for. Otherwise `fitted`.

**Controls.**
- **K-hand (detects the exponent inserted by hand or by kinematics).**
  - (i) Replace 2 by $r\in\{1,3,4\}$ wherever it appears explicitly (encoding, embedding norm, readout); a route yielding $|\cdot|^r$ for each $r$ is `represents`.
  - (ii) Replace the kinematics: unitaries by $\ell^r$-isometries, orthonormal by disjoint-support contexts, the trace rule by the H0 power readout; a route whose conclusion fails is `kinematic-2`.
  - (iii) Positive control: B-b1 must read `kinematic-2` and the §3 fine-graining embedding `represents`, else K-hand is void. A DQ model is `kinematic-2` by construction.
- **K-pos.** The $(3,2)$ Weil model must be classified non-monomial, `native` and `kinematic-2`.
- **K-mono.**
  - A permutation model must be classified monomial.
  - A Fourier-block model must be classified non-monomial.
  - A column-stochastic, non-permutation record action must be classified `nonmonomial-stochastic`.
- **K-prior.** BORN-HM's $K_{1,3}$ model must be classified `nonmonomial`, `fitted`.

**D4 labels.**
- `monomial-forced`: L4 with FH and C-P6 on the listed instances.
- `nonmonomial-stochastic`: a native non-monomial action, entrywise non-negative on records, consistent with $p=1$ (Main §3.1 (iii)); a non-quantum outcome.
- `nonmonomial-fitted-only`.
- `nonmonomial-native`, carrying a `kinematic-2` flag from K-hand (ii).
- `exponent-other`: a native action whose preserved functional forces some $p\ne2$ (a finding).
- `non-Born-rule`: the interface fixes a rule outside the power class, of Galley–Masanes kind (a finding).
- `undecided`.

**Verdict template.** "On [class], the native interface supplies [no non-monomial action / only a non-negative ($p=1$-compatible) one / only fitted ones / a native one at instance, kinematic-2: yes/no / a functional forcing $p=$ · / a non-power rule] (`[names]`); [RS/TY/NC/EN] select the exponent only through [the cited kinematic assumption]."

**Reach.**
- Only `nonmonomial-native` without the `kinematic-2` flag bears on H0 or W6, and then only conditionally on Main §3.1's open conditions.
- `nonmonomial-stochastic`, `exponent-other`, `non-Born-rule`: findings about OI's effective rule.
- Negative labels close routes only for the stated class.

## 7. Method, first check, stops

Lean-first (§A.47 item 5).
- **First check (minutes).** C-P6 on C5 and $K_{1,3}$ at $q=3$, with K-mono and K-hand (iii). It selects L4 or the C-P6 search first.
- **Literature (Step 4).** Gleason (the dimension condition), Busch, Lamperti, Zurek, Barnum 2003, Schlosshauer–Fine 2005, Gross 2006, Howard–Wallman–Veitch–Emerson 2014, Spekkens, Galley–Masanes 2017, Aaronson 2004.
- **Hard stops.**
  - A failed control.
  - A contradiction with §8.
  - A hypothesis outside §3.
  - Lean beyond about 800 lines (gap named).
  - An outcome altering the posit ledger: put to the owner (§A.50 item 2).
  - Any step outside authorization.

## 8. Preserved results (controls)

Main §3.1, §3.4; every BORN-EXP to BORN-HM theorem and exact output.

## 9. Scope, §A.42 item 8, resources

**Scope.** Finite dimensions, the additive odd-prime fragment, the listed graphs; a D4 negative does not transfer to the rounded update.

| Reference | Used for | Classification |
|-|-|-|
| BORN-HM `4cffd46a` | FH, `twin-iff`, $K_{1,3}$ model | support off `main`: lands with or after it |
| BORN-WINDOW `0ac00a90`, BORN-GRAPH `13ded97a`, BORN-PARITY-LEAN `2df2c34a`, BORN-W6-SYMP `270b4d8d` | imported modules; $(3,2)$ model; T4 | support off `main`: same |
| BORN-MIX `RESULT.md` §4 (B-a, B-b1, B-b2) | cited routes, K-hand (iii) control | support on `main`; model-reviewed, not established; never a premise (§A.46 item 7) |
| born-exp-lean on `main`; `dedf1e52` | even-exponent exclusion | support on `main`; the branch is provenance |
| `OIBridge/LiftSource.lean` on `main` | `reversibleExtension_conj_monomial` | support on `main` |
| #914 c.7479733543, 7479834483, 7463668990 | direction, goal | provenance |

**Resources.** One writer, one independent non-author result review, two sessions at most, ordinary CI, no dispatch, no merge, no premise adoption.

**Assumption most likely wrong.** That native readouts are of stabilizer type; a non-additive update could differ. A favourable D4 label is pressure-tested against K-hand first (§A.31).
