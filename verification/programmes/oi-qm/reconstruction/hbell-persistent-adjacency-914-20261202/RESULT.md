# Persistent adjacency and stochastic causal locality: result

**Result.** For rule Q, the designed W2 pair of this record, the separation schedule and the window \(k=6\): comparison (2) is **REFUTED-AT-formation**. Every dependency graph \(G_\varphi^K\) of Q is the nearest-neighbour graph, so no preparation creates an edge. No physical link is reached. Comparison (1) is **SCREENED**, conditional on the designed preparation. Its first unsupported physical link is the production of the pair precursor (R13). On comparison (1)'s observer-level law, BHK H1, H3, H4 and H5 are verified on the supplied law. H2 holds conditional on the preparation record \(c_1(\Psi)\) and fails at the unconditioned post-preparation cut. Step 5.4 is VERIFIED by an explicit factorized representation, checked exactly. The law is a deterministic local table with \(S=-2\) at each admitted configuration. All controls K1–K5 are green. Physical measurement sourcing is **NOT PASSED**.

- **Plan.** [PLAN.md](PLAN.md), accepted at SHA-256 `413a7d46c75ec08ac74378e784717c7ecd8744a54c022d64fa8f1fb8b0b6557f` (commit `741597bf`), verified before execution; acceptance in [PLAN-REVIEWS.md](PLAN-REVIEWS.md).
- **Authority.** Owner decision at #914 comment 7359862656, decision 3: "The accepted plan in #1734 (file at 741597bf) is executed within its gates: the screened pair's observer-level law and the Barandes–Hasan–Kagan comparison. The nearest-neighbour obstruction is cited, not re-proved. Causal independence, factorized setting operations, unistochasticity, Bell violation and Tsirelson selection are kept separate." Decision 4 (a state-dependent coupling candidate) is a separate later planning unit, and no update other than Q is introduced here.
- **Goal link (§A.47), as in the plan.** H-Bell (#1060, sub-question 1): whether this preparation gives an operative dependency that survives separation, and whether the resulting observer-level process satisfies the hypotheses of the BHK CHSH bound.
- **Evidence layers.** [EC] is an exact finite computation in `hbell_pair_checks.py`, using integers mod \(2^{16}\), Fractions and exact \(\mathbb Q(\sqrt2)\). [C] marks a citation of a reused result whose hypotheses carry a recorded check. [W] marks a paper step in this record. Nothing here is kernel-checked or independently reviewed.

## Reproduction

From the repository root:

```
python3 verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/hbell_pair_checks.py
```

- The script runs in about two seconds and exits with status 0.
- Its standard output is deterministic, with SHA-256 `b8f61df27f70724c3a3603d3fdeb95828e5ac79a270f3982705ef8d8aa92ea30`.
- Every `CHECK` line reads `PASS`, the line `CONTROLS K1-K5: all green` is printed, and the `VERDICT` lines are those quoted below.
- Verdict lines are generated from the measured booleans, and are printed only when all of the following hold:
  - K1–K5 are green; otherwise the script prints `VERDICTS VOID (failed control)`.
  - Every Q0 check (Q0a–Q0f) passes, and \(t_s\) exists; otherwise it prints `VERDICT unit INCONCLUSIVE at Q0`.
  - Every checkpoint C1–C6, C10 and C11, and the two joint-record checks, pass; otherwise it prints `VERDICTS VOID (failed checkpoint: …)`.
- The `VERDICT Q0` line is generated from the Q0a–Q0f results.

## Construction as executed

| Object | As executed | Source of the choice |
| --- | --- | --- |
| \(U\) | Rule Q, run in Q on representatives \(0..2^{16}-1\) of the periodic box \(128\times16\times16\); the inverse is the same formula backwards | R12; C1 |
| Line background | W2 pattern \(P[(u+1)\bmod4]\) at offset \(u\ge0\) from the centre \(c_X=40\), and its reflection about \(c_X\) for \(u<0\). The right half moves \(+x\), its mirror moves \(-x\); the background phase is fixed | Plan §3, "W2 packet and its mirror image on one line" |
| Pair \(P\), species \(\sigma\) | \(\sigma=+1\) flips the \((+1,+1)\) pair at offsets \((o,o+1)\); \(\sigma=-1\) flips the \((-1,-1)\) pair at \((o+2,o+3)\); mirrored on the left. \(\sigma\) is written into both packets and kept in the preparation record | Plan §3, "as in R5"; encoding by defect sign is a reading (R-4 below) |
| Launch offset | \(o=5\), the first of \(o\in\{1,5,9,13\}\) for which every Q0 clause holds on the reference orbits; launch region \([c_X-8,c_X+8]\) | Reading R-1 |
| \(\mu\) | \(\sigma\) fair; the settings are supplied independently, each pair with probability \(1/4\) | R5; plan §3 |
| Windows | Wing window at tick \(t\): the union of both species' defect supports, padded by one site. Wing A is the left packet, wing B the right | Fixed rule |
| \(k\), \(t_s\) | \(k=6\), one glider period of the W2 defect (UNIV-2 K0b). \(t_s=1\), the first tick after \(t_p=0\) with both screening distances greater than \(k\) | Readings R-6 and R-7 |
| Settings | On each wing, setting 0 is the identity and setting 1 exchanges the two species' window contents at \(t_s\) (identity on any other content). Each reads and writes only its own window | Plan §3, "supplied"; reading R-5 |
| Scoring | R5 map: the \(\sigma=+1\) reference pattern gives port 0 (\(+1\)), the \(\sigma=-1\) pattern gives port 1 (\(-1\)), any other content is invalid and scored \(+1\) with the flag kept | R5 |
| Observer cut | Each wing's setting record and scored readout window; all else hidden: the line, the preparation record and the loaders | Plan §5 step 1 |
| Candidate division cuts | \(t_p=0\) and \(t_s=1\) | Plan §5 step 2 |

In outline, with exact values in the script output:

- The setting windows are at offsets \([-10,-4]\) (A) and \([4,10]\) (B).
- The readout windows at \(t_s+k=7\) are at \([-12,-6]\) (A) and \([6,12]\) (B).
- Each screening distance is 10 in \(G_\varphi\).

**Faithfulness of the finite box [EC, C].**
- The box is a finite site set (Main L370, the finite-\(V\) form).
- Through \(t_s+k\), the windows' radius-\((t_s+k)\) graph balls lift injectively to \(\mathbb Z^3\): \(M=16>2(t_s+k)\), and the window offsets plus \(t_s+k\) stay below \(L_X/2-1\). They meet only initial data equal to the infinite designed line. The infinite line has no junction; the box's junction lies outside every window's cone.
- By R1 the window records are therefore those of Q on \(\mathbb Z^3\).
- A rerun on a \(160\times18\times18\) box gives byte-identical raw records (Q0f).

## Reused results: hypothesis checks before citation (C8)

| Row | Hypotheses and their check | Status |
| --- | --- | --- |
| R1 | Site factorization: each site holds \((x_{t-1},x_t)\in(\mathbb Z/2^{16})^2\). Each \(F_i\) reads the six nearest neighbours (C1b, C1d) | checked |
| R2 | (i) Q is a function of the state. (ii) Disjoint one-step window operations, each reading and writing only its own window (C3). (iii) Distances 10 and 10 exceed \(k=6\) in \(G_\varphi\), the nearest-neighbour graph of the box (C4, C1d). (iv) The pre-setting law is equal across setting pairs (C2). A \(\pm1\) outcome is recorded in every run (R5 map; every record valid) | checked |
| R3 | Nearest-neighbour reading set at every state (C1b exhaustive; C1d on every state used). Finite regions (seven-site windows). Condition (iv) for the response table follows from C2, since the table is a function of \(\lambda\) | checked |
| R4 | \(\lambda\) is the complete pre-setting state of the box, hence response-complete | checked |
| R5 | Common pre-setting cut, local records only, fixed local scoring, eligibility fixed before settings (C6) | checked |
| R6 | Marginals and correlators of \(a=h\oplus xy\), \(b=h\) computed in K4 | checked |
| R7 | Finite configuration space; used only for the remark that each separate table has a lift | checked |
| R8 | Finite configurations; first-order conditional family; no uniqueness of a lift, phase or Hamiltonian is claimed | checked |
| R9 | H1–H5 as stated in PLAN §2; evaluated in §5 below. The BHK source was not re-read at execution; the plan reviewer checked the paraphrase against v1 | as stated |
| R10 | Used as K2 and K3 | countercontrol |
| R11 | Common state \(\mathcal C_\Psi\lvert00\rangle\); local observables \(U_x^\dagger ZU_x\otimes I\) and \(I\otimes V_y^\dagger ZV_y\), \(\pm1\)-valued, commuting across the split (witness W2) | checked on W2 |
| R12 | Q run in Q (C1c agrees with UNIV-2's integer rule on the pinned blob); designed inputs only | checked |
| R13 | The pair precursor is designed; physical production remains unsourced | cited stop |

## Controls (C9: recorded before any verdict)

| Control | Required result | Measured | Status |
| --- | --- | --- | --- |
| K1 screened CHSH control: R5's law run in Q. Wing B's setting operation is the identity for both \(y\); wing A's is the species exchange for \(x=1\). It uses the same windows, `score()` and analysis functions | \(S=2\), NS holds, D equality | \(S=2\) on scored Q records; NS holds on both wings; no pointwise dependence; matched law; every record valid; each post-setting state equals the designed state of the delivered species pair | pass |
| K2 PR countercontrol | NS passes; step 5.4 EXCLUDED | NS holds; EXCLUDED by \(\lvert S\rvert=4>2\sqrt2\) | pass |
| K3 lift countercontrol | Product lift accepted; a non-factorized lift alone decides nothing | Identity table with \(I\otimes I\): VERIFIED. With \(\mathrm{diag}(1,1,1,-1)\) alone (operator Schmidt rank 2): OPEN, not EXCLUDED | pass |
| K4 pointwise-dependence countercontrol | Step 5.3 fails at each fixed \(h\); NS passes; D detects | 5.3 fails at \(h=0\) and \(h=1\); NS holds; D detects A on \(y\) | pass |
| K5 matched-law countercontrol | Mismatch detected at balanced setting frequencies | Balanced frequencies hold; \(\lambda=x\oplus y\) mismatch detected | pass |
| K6 preparation sham | Not evaluated under Q (§4) | — | not evaluated |

## Invariant checkpoints (§A.41)

| Checkpoint | Measured | Status |
| --- | --- | --- |
| C1 | (a) The R12 sources and `papers/Main.md` have identical blobs at the pin `0907679d` and at HEAD. (b) For every sum \(\Sigma\in[0,6(2^{16}-1)]\), changing one neighbour representative by \(\pm3\) changes \(\lfloor(\Sigma+1)/3\rfloor\) by 1 mod \(2^{16}\) (exhaustive), so every nearest-neighbour dependence occurs at every state and \(G_\varphi=G_\varphi^{\rm ref}\). (c) This Q agrees with UNIV-2's integer rule on the pair state for 12 ticks. (d) Every edge dependence is present on every state used (computed). That the rule text reads no other site is by inspection of the formula | pass |
| C2 | Law of the complete pre-setting state equal across the four setting pairs; K5 | pass |
| C3 | Writes lie in the wing's own window on every pre-setting state; the read set is the window by construction; the windows are disjoint | pass |
| C4 | \(d_{G_\varphi}(\text{setting A},R_B)=d_{G_\varphi}(\text{setting B},R_A)=10>6\) | pass |
| C5 | Two eligible attempts per setting pair, every record kept with its raw fields; no invalid, missing-setting or lost record occurs | pass, by construction (designed ideal cohort) |
| C6 | The eligibility function takes only the pre-\(t_s\) fields as its argument | pass, by construction |
| C7 | Plan-level objects (\(U\), the form of \(P\), \(\mu\) as R5's fair bit, the observer cut, the candidate cuts) are fixed in `741597bf`, which precedes this execution. The implementation parameters (offset rule, species encoding, setting operations, \(k\), windows, box) are fixed in the script's parameter block, which no joint record reads. No separate commit preceding the joint-record computation was made. The coordinating session's execution brief, which is not an owner decision, specified a single commit | not met in its stated form |
| C10 | D, step 5.3 and NS are separate functions and result fields; measured by K4 (printed check) | pass |
| C11 | Integers mod \(2^{16}\), Fractions and \(\mathbb Q(\sqrt2)\) only; ranks by exact elimination. The printed check covers integer state arrays and Fraction weights and laws | pass |

C7 protects against a fitted table, gate, law or cut. The independent result review judged C7 not met but harmless and not voiding: no verdict class depends on parameters chosen late.
- Comparison (2) uses only \(U\).
- SCREENED holds for any choice that passes C2–C4.
- H1–H5 hold for any deterministic, screened, local supplied law.
- Only the sign of \(S\) (\(-2\) against \(+2\)) depends on reading R-5.

## §4 questions, one line each

- **Q0** — PASS [EC]. At \(o=5\) both species on both wings are defects of at most three sites on the line, with speed \(1/3\) and restored background through 30 ticks. The four species pairs superpose exactly (no interaction). \(t_s\) and \(k\) exist, and the settings satisfy R2 (ii). At \(o=1\) the script prints: `wing A species +1 at t=2: defect support 4 sites (> 3); wing B species +1 at t=2: defect support 4 sites (> 3); species pair (+1,+1) not superposable at t=2`.
- **E** — reported, not a gate:
  - (a) Graph distances 10 and 10. The wave-cone reach \(k/\sqrt3\) and the packet-cone reach \(k/3\) are both below 10, so the wings are screened in all three candidate metrics; the physical cone is not derived.
  - (b) \(G_\varphi^K=G_\varphi^{\rm ref}\), the nearest-neighbour graph, for \(K=\operatorname{supp}\mu\) [EC].
  - (c) NS holds on the complete local records of both wings [EC].
- **F** — FAIL [C, EC]. Each \(F_i\) of Q reads the nearest neighbours at every state (C1b, C1d), so no \(G_\varphi^K\) has an edge outside \(G_\varphi^{\rm ref}\) (R1, R3, R12). INTERVENE-1 L462–L466 is a necessary condition only; Q is non-additive.
- **P, N, G** — NOT EVALUATED (formation citation).
- **D** — FAIL [EC]. At every \(\lambda\in\operatorname{supp}\mu\) and local setting, the raw remote record is identical under both settings of the other wing, in both directions. This is the equality that R2's proof gives.
- **NS** — NOT EVALUATED as a gate (downstream of D). The measured value is reported under E(c) and §5.3.
- **B** — NOT EVALUATED as a gate. The correlators appear only as the measurement step 5.4 uses.
- **QB** — NOT EVALUATED as a gate. §5.5 records what R11 gives on the verified representation; BELL-QSET stays open.

Response table [EC], with \(\Omega=(q_0,q_1,r_0,r_1)\) as a function of \(\lambda\): \(\sigma=+1\) gives \((+1,-1,+1,-1)\), and \(\sigma=-1\) gives \((-1,+1,-1,+1)\).

## §5 stochastic analysis of comparison (1), conditional on the supplied law

1. **Rooted law.** A wing's configuration is its scored window, in \(\{+1,-1\}\); the setting is the index. From Q and \(\mu\), \(\Gamma(q,r\mid a_0,b_0,x,y)=\mathbf 1[q=(-1)^xa_0]\,\mathbf 1[r=(-1)^yb_0]\) on the admitted configurations \((a_0,b_0)\in\{(+1,+1),(-1,-1)\}\), at both \(t_p\) and \(t_s\) [EC].
2. **Division cuts.**
   - At \(t_p\) and at \(t_s\) the rooted family is the product of wing kernels, each blind to the remote setting (Eqs. 11, 21), on the admitted configurations [EC]. Both cuts are justified by the plan's criterion.
   - The background phase is fixed by the design and is a constant.
   - \(\sigma\) is kept in the preparation record and so counts as part of \(\Psi\), by the criterion step 2 states for the background phase (reading R-12).
   - At \(t_s\), unconditioned: the wing configurations are correlated with the preparation record; the joint law of \((a_0,b_0)\) and the record is not a product [EC]. The hidden line state outside the windows is the same for both \(\sigma\) [EC].
   - At \(t_s\), conditioned on \(c_1(\Psi)\): the configuration is a point mass [EC].
3. **Conditional marginal equations.**
   - CHSH-round H3 (Eqs. 26–27) holds at each admitted configuration and at each \(\Psi\) [EC].
   - The general form (Eqs. 22–24) is vacuous on the admitted configurations, since each \(a_0\) admits one \(b_0\). On a supplementary family built from all four species pairs, which is not \(\operatorname{supp}\mu\) and is used in no verdict, the wing marginal does not depend on \(b_0\) [EC].
   - Averaged NS holds on both wings [EC].
4. **Compatible unistochastic representation — VERIFIED, with witness [EC].**
   - W1, family rooted at the admitted \((a_0,b_0)\) at \(t_s\): \(\mathcal C=I\) on \(\lvert a_0b_0\rangle\), \(U_x=X^x\), \(V_y=X^y\).
   - W2, family conditioned on \(c_1(\Psi)\): fixed initial configuration \(\lvert{+}{+}\rangle\), \(\mathcal C_{\Psi_{+}}=I\), \(\mathcal C_{\Psi_{-}}=X\otimes X\), the same factors.
   - Each reproduces the whole family exactly through Eq. 28 for all four setting pairs; unitarity is checked exactly.
   - Supplementary: the law averaged over \(\sigma\) is reproduced by one preparation \(\mathrm{CNOT}_{a\to B}\,\mathrm{CNOT}_{a\to A}(H\otimes I\otimes I)\), with ancilla \(a\) in wing A, and factors \(I\otimes X^x\), \(X^y\), checked in \(\mathbb Q(\sqrt2)\).
   - Each witness shows existence only. It is not derived from Q's microdynamics, and by R8 it is not unique.
   - The correlators are \((E_{00},E_{01},E_{10},E_{11})=(1,-1,-1,1)\), so \(S=-2\) at each admitted configuration. No exclusion criterion applies.
5. **Hypotheses.**

| Hypothesis | Status | Basis |
| --- | --- | --- |
| H1 finite configuration sets, Cartesian composite | VERIFIED | \(\{\pm1\}\times\{\pm1\}\); the box is finite |
| H2 conditioning time without outside correlations | VERIFIED conditional on \(c_1(\Psi)\); FAILED at the unconditioned \(t_s\) cut | Steps 2 and 5.2 output |
| H3 causal independence (CHSH-round form) | VERIFIED | Step 3 |
| H4 unistochastic evolution, one \(\mathcal C_\Psi\), configuration-basis readout | VERIFIED | W2, the fixed-initial-configuration form (permutation unitaries); W1 is the rooted-family form |
| H5 factorized setting operation | VERIFIED (exists with witness) | \(U_x\otimes V_y=X^x\otimes X^y\) |

   R8 and R11 are cited on these verified hypotheses. On W2, R11 gives \(\lvert S\rvert\le2\sqrt2\) for this representation, and the measured value is \(\lvert S\rvert=2\).
6. **Further obligations.** A CHSH violation (B) and the size of the quantum correlation set remain separate. This law has \(\lvert S\rvert=2\). Nothing in steps 1–5 bears on Tsirelson selection.

## Outcome classes

| Comparison | Class | Statement |
| --- | --- | --- |
| (2) operative dependence | **REFUTED-AT-formation** | F = FAIL by the fixed nearest-neighbour reading set of Q; no physical link reached; P, N, G, K6 NOT EVALUATED |
| (1) retained shared history | **SCREENED** | \(\lvert S\rvert\le2\) by R2 and R3 with every hypothesis checked. Conditional on the designed preparation; the first unsupported physical link is pair-precursor production (R13). NS, B, QB NOT EVALUATED as gates |
| Stochastic comparison | H1, H3, H4, H5 VERIFIED; H2 VERIFIED conditional on \(c_1(\Psi)\), FAILED unconditioned; step 5.4 VERIFIED | Supplied law; a deterministic local table |

These outcomes are stated for Q, this pair, this schedule and this window. They are not a no-go for state-dependent dynamics in general, nor for an observer-level extension.

## Readings taken where the plan leaves a choice

The plan text does not fix the items below; each records the reading taken.

- **R-1 Launch offset.** The plan fixes "a common region of fixed width" without its value. The list \(\{1,5,9,13\}\) and the rule "first offset passing every Q0 clause" are the executor's. Q0 was decided on single-packet and unscored pair orbits, before any scored joint record. The most compact launch, \(o=1\), fails Q0.
- **R-2 Mirror image.** Reflection about a parity-preserving centre \(c_X\equiv0\pmod4\). The reflected background is the left-moving W2 pattern, so one line carries both patterns, and the box has a converging junction at its far side, outside every window's cone (Q0c).
- **R-3 Representative.** A finite periodic box, faithful for the windows by the cone condition and the rerun.
- **R-4 Encoding of \(\sigma\).** The sign of the defect (two species).
- **R-5 Settings.** Setting 1 exchanges species on each wing. R5's own control keeps wing B's outcome fixed. The executed law therefore has correlators \((1,-1,-1,1)\) and \(S=-2\). K1 runs R5's law in Q, with wing B's operation the identity for both settings: correlators \((1,1,-1,-1)\), \(S=2\).
- **R-6 Window.** \(k=6\), one glider period.
- **R-7 Setting tick.** The schedule is read as starting at \(t_p+1\), so that a cut strictly after preparation precedes the settings. Read from \(t_p\), the same rule gives \(t_s=0\), since the distances are already 10 at launch.
- **R-8 D criterion.** D passes when either direction shows dependence; each direction is reported. K4 requires one-direction detection.
- **R-9 Gate order in comparison (1).** D = FAIL gives class SCREENED, and NS, B and QB are not evaluated as gates. The NS value is still reported under E(c) and §5.3, as the plan requires those fields in every case.
- **R-10 Configuration.** A wing configuration is its scored window; the setting is an index, not a configuration.
- **R-11 Exclusion threshold.** EXCLUDED uses \(\lvert S\rvert>2\sqrt2\), independent of the sign convention.
- **R-12 \(\sigma\) in \(\Psi\).** \(\sigma\) is taken as part of \(\Psi\) because the preparation records it, applying step 2's criterion for the background phase.
- **R-13 C7.** C7 is not met in its stated form (above). The single commit followed the coordinating session's execution brief, not an owner decision.

## Scope

No update other than Q, no new premise, no manuscript, Lean or registry change. Physical production of the pair precursor, a physical setting operation and its loader, persistent local detection, the physical selection of the pre-setting law, O-K2 and QX-6 remain as listed in PLAN §9. Physical measurement sourcing is **NOT PASSED**.
