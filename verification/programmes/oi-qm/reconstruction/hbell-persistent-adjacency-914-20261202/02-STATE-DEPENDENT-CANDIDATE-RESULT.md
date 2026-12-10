# A state-dependent coupling candidate under a fixed reversible update: direct-route result

**Result.** For the named conditional hypothesis H-SDC, the pair preparation P\*, the schedule and the window \(k=1\) of the accepted plan, the chain class is **INCONCLUSIVE**. Two causes are recorded: the control K10 fails, and the Q0 clause C14 (b) fails. Each question on its own criterion gives:

- F (formation by local interaction) PASS;
- P (persistence) PASS;
- D (remote causal response) FAIL in both directions;
- NS (operational no-signalling) holds as measured.

The first gate that does not pass on its own criterion is D. §5 of this note proves D's failure on paper for this construction. Through a formed link, a unit setting changes the sum entering the endpoint's update by 1. At every pre-setting state of P\* that sum is exactly \(6\cdot2^{15}\), and \(\lfloor(\Sigma+1)/3\rfloor\) absorbs the change. K10 needs D in the removal sham, so it fails for the same reason. N is therefore void. Its measured values are reported, but they are not a verdict.

The postdictions:

- IP-1 is NOT EVALUATED, since its prerequisite D does not pass.
- IP-2 DISAGREES.
- IP-3 DISAGREES, as recorded at plan time.
- IP-4 AGREES (\(S_{AB}=S_{AC}=2\)). The agreement is vacuous: neither pair violates CHSH, so the monogamy trade-off is never exercised.

The plan's score fixes \(\lvert S\rvert\le2\) for every pre-setting law at this window (§6). IP-2's DISAGREES, IP-4's AGREES and IP-1's measured \(S=2\) are therefore forced by that choice and carry no information about H-SDC. Gate B on the full route would have been refuted for the same reason.

The first unsupported physical link is the production of free registers (L-prod); the input is designed. H-SDC is investigated provisionally and is not adopted. Physical measurement sourcing remains **NOT PASSED**.

- **Plan.** [02-STATE-DEPENDENT-CANDIDATE-PLAN.md](02-STATE-DEPENDENT-CANDIDATE-PLAN.md), accepted at commit `5334b7ca5dfd20312746e859efeef6212d933247`, SHA-256 `4c7cc2d687bfeeab6714ad16484b3ddb3f1d02751e4844b5d49575b92ff7c9f1`. The SHA-256 was verified at the execution base `31c607a6`, and the acceptance is recorded in [PLAN-REVIEWS.md](PLAN-REVIEWS.md). The accepted `PLAN.md`, `RESULT.md` and `hbell_pair_checks.py` are inputs and are unchanged.
- **Authority.** Owner instruction (`amaybaum`, 2026-12-03, recorded at #914 comment 7366688339): "Execute #1734 using the direct route. Q-2: IP-3 remains a test recorded as DISAGREES." and "Retain independent result reviews while minimizing verification and procedural complexity. No new premises, manuscript changes, scope expansions or merges are authorized."
- **Route (plan §12, Q-3).** The direct route consists of:
  - L-MON on paper, with C14;
  - Q0, F, P, D, N, G and E;
  - IP-1, IP-2 and IP-4, with IP-3 as recorded;
  - the controls K1, K4, K5, K6–K10 and K7b.

  B, QB, the BHK comparison of plan §7, K2 and K3 are not evaluated.
- **Goal link (§A.47), as in the plan.** H-Bell (#1060, sub-question 1), under #914 decision 4. For H-SDC, P\*, this schedule and this window, the plan decides formation, persistence, remote response and removal; no-signalling; geometry; and four postdictions.
- **Evidence layers.**
  - [EC]: an exact finite computation in `hsdc_direct_checks.py`, using integers mod \(2^{16}\), integer offsets and Fractions.
  - [W]: a paper step in this note.
  - [C]: a reused result whose hypotheses carry a recorded check.

  Nothing here is kernel-checked. The independent result review is pending.

## Reproduction

From the repository root:

```
python3 verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/hsdc_direct_checks.py
```

- Script SHA-256: `84a923133f7cac429d45a62f29edb4646df8505e3fcb8a0115b4d88927911ea0`.
- Running time: about 26 seconds.
- Standard output is deterministic, with SHA-256 `0b7d768f1c53aeba486b0f7c0c7ecb1d4ec9372a5132585540eed2373abd24bd`, reproduced in three runs.
- Exit status: 1. The script exits 0 only when every control and checkpoint holds, and K10 fails. Every checkpoint (C1–C5, C11, C13, C14 (d), the O-inv hypothesis check) passes.
- Each verdict line prints only when every control protecting it (plan §8) is green. A void line prints `VOID (failed control: …)` and then its measured values, labelled as not a verdict.
- The chain class comes from one function, `chain_class`, following plan §10.
- Commits:
  - `6b4655ca` fixes the implementation and the implementation readings listed below before any joint-record computation (C7).
  - `a9325c4a` changes reporting only, after the first run. It names the failing control and Q0 clause on the class line, shows measured values on void lines, prints the first unsupported link, computes the candidate-cone comparisons of E, shows IP-1's measured \(S\), and reports the packet-free line over every tick in G. No parameter, criterion or control changed.

## Construction as executed

| Object | As executed | Source |
| --- | --- | --- |
| Update | \(U=T\circ X\circ W\) of plan §3.1. W uses \(n_d(i)=i+o\) for a link with \(o\neq0\) in slot \((i,d)\), and \(i+d\) otherwise. X applies the pairwise involution \(\sigma\) at every site and axis, with pointer rewrite by the induced slot permutation. T moves the content of \((i,d)\) to \((i+d,d)\), with \(o\mapsto o+d'-d\) | Plan §3.1 |
| Box | \(128\times16\times16\), periodic; rerun on \(160\times18\times18\) | Plan §3.4 |
| Background, P\* | \(2^{15}\) on both slices. Free registers in \((39,0,0),+\hat x\) and \((41,0,0),-\hat x\). A fair bit \(\sigma\in\{0,1\}\) is added to \(\phi(0)\) at \(c_X=(40,0,0)\) | Plan §3.4 |
| Formation | One FF→MM at \((40,0,0)\) along \(\hat x\) at tick 1 [EC] | Rule text |
| Wings, \(t_s\) | A is the register moving \(-\hat x\), at \(c_X+1-t\); B is the register moving \(+\hat x\), at \(c_X-1+t\). \(t_s=3\): endpoints \((38,0,0)\) and \((42,0,0)\), \(G_\varphi^{\rm ref}\) distance 4. Setting-to-readout distance 3 > \(k=1\) | Plan §3.4 rule |
| Settings, readout, score | Setting 1 adds 1 to \(\phi(t_s)\) at the endpoint site. The raw record is both field slices at the endpoint site of \(t_s\) and its six neighbours, read at \(t_s+1\). The score is \((-1)^{\phi(t_s+1)\bmod2}\) at the endpoint site | Plan §3.4; reading I-1 |
| Law | \(\sigma\) fair; settings independent, each pair with probability \(1/4\) | Plan §3.4 |
| Removal arm and sham | A free register in slot \(+\hat x\) at \(t_s+2=5\), at distance 2 (arm) or 3 (sham) ahead of A. The transfer is at tick 6, and \(t_s'=7\) | Plan §3.4 |
| K6 | The \(-\hat x\) register is launched from \(c_X+2\); the registers cross without forming a link | Plan §3.4 |
| K8 | P\*'s \(t=2\) link, \((39,0,0),-\hat x\leftrightarrow(41,0,0),+\hat x\), supplied at \(t_p\) | Reading I-6 |
| IP-2 | Launches at \(c_X\) and \(c_X+24\). The inner endpoints meet at \((52,0,0)\) at \(t=13\), where X acts as the identity [EC]. The outer endpoints are set at \(t=14\) and are outside each other's \(G_\varphi^{\rm ref}\) cone [EC] | Plan §3.4 |
| IP-4 | A second P\* along \(\hat y\), centred at \((38,2,0)\). Its \(-\hat y\) endpoint is on the A site at \(t_s\), so the A site holds links in slots \(-\hat x\) and \(-\hat y\) [EC]. C is at \((38,4,0)\) | Plan §3.4 |
| G media | Free registers in all six slots at \(m\mathbb Z^3\cap V\), \(m\in\{4,8,16\}\), added to P\* (\(\sigma=0\)); counted through \(t_s+k\) | Plan §3.4 |

## Paper steps [W]

### 1. O-rev

**W.** W changes no slot, and \(n_d\) reads slots only. Hence
\[\phi_i(t-1)=\Big\lfloor\big(\textstyle\sum_d\phi_{n_d(i)}(t)+1\big)/3\Big\rfloor-\phi_i(t+1)\bmod2^{16}\]
inverts W ([SM L106], R14), and W preserves link symmetry trivially.

**X.** Fix a site and an axis. The case of the pair \((+d,-d)\) is fixed by the pair's two contents alone: FF; MM; LF or FL with the link's partner outside the pair; otherwise the identity. Each test reads an offset and a direction only.

Let \(\pi\) be the product of the transfer transpositions over all pairs. \(\pi\) maps each pair to itself, so \(\pi^2=\mathrm{id}\), and a pointer into a given pair stays in that pair after rewriting by \(\pi\). Apply all of X jointly; each case set is then mapped onto its partner case:

- FF ↔ MM;
- LF ↔ FL, with the moved link's partner still outside the pair;
- the identity cases are kept. Rewriting by \(\pi\) keeps L, F and ⊥ as they are, and keeps a pointer inside or outside its own pair, so an identity pair of two links cannot become MM.

Hence X applied twice performs the same transpositions and the same FF↔MM exchanges. Since \(\sigma^2=\mathrm{id}\) on each pair and \(\pi^2=\mathrm{id}\), \(X\circ X=\mathrm{id}\).

Link symmetry is preserved. If \((i,d)\) holds \(\mathsf L(o,d')\) and \((i+o,d')\) holds \(\mathsf L(-o,d)\), then after X, \(\pi(i,d)\) holds \(\mathsf L(o,\pi(d'))\) and \(\pi(i+o,d')\) holds \(\mathsf L(-o,\pi(d))\). Offsets are unchanged, because \(\pi\) acts within sites. FF→MM creates a mutual pair, and MM→FF removes one.

**T.** \((i,d)\mapsto(i+d,d)\) is a bijection of slots. The new offset \(o+d'-d\) is fixed by the moved content, and the inverse is \(o-d'+d\). An endpoint moves to \(i+d\) and its partner to \(i+o+d'\), so the new offset is the difference of the new positions, and symmetry is kept.

Hence \(U^{-1}=W^{-1}\circ X\circ T^{-1}\).

**Checks [EC].**

- On the \(1^3\) box with field \(\mathbb Z/2\): all 499 link-symmetric slot states × 4 field states = 1,996 states give 1,996 distinct images in the domain, and \(U^{-1}\circ U=\mathrm{id}\).
- K9's \(\sigma'\) gives 1,536 distinct images, and the check reports it non-injective.
- On \(2^{14}\) random link-symmetric states of \(4\times2\times2\) over \(\mathbb Z/2^{16}\), drawn from `random.Random(20261202)`: \(U^{-1}\circ U=\mathrm{id}\), with symmetry after W, X and T. These states contain 747,058 slots holding a reassigning link.
- On every state used in the execution (17,304): \(U^{-1}\circ U=\mathrm{id}\), and symmetry holds after each factor (C1, C13).

### 2. O-red and O-cov

**O-red.** On \(K_0\) every slot is ⊥, so \(n_d(i)=i+d\) and W is rule Q, X acts as the identity on ⊥⊥ pairs, and T maps the empty configuration to itself. \(K_0\) is invariant.

[EC] The accepted script was rerun in a fresh module with `step` replaced by \(U\) on \(K_0\) (H2). The run asserts that the slots stay empty. Its standard output is byte-identical to the accepted execution's (SHA-256 `b8f61df2…`, the value in [PLAN-REVIEWS.md](PLAN-REVIEWS.md)). The W2 pair orbits (four species pairs, 30 ticks), the comparison (1) ledger and the K1 ledger are byte-identical to those of the unmodified accepted script. That output includes the accepted exhaustive lemma C1b. Since \(U=Q\) on \(K_0\), C1b gives \(G_\varphi^{K_0}=G_\varphi^{\rm ref}\), the simple-cubic graph.

**O-cov.** Each factor of \(U\) is defined by translation-invariant rules, with offsets stored relative to the endpoint, so \(U\) commutes with translations. [EC] This holds on the first 64 random states for the three unit translations.

No \(\phi_i(t+1)\) contains a copy of \(\phi_i(t)\): \(n_d(i)=i+o\) with \(o\neq0\) in box arithmetic, or \(i+d\), and neither equals \(i\).

### 3. Reading-set lemma

At a state \(s\), let
\[R_i(s)=\{i\}\cup\{n_d(i)\}_d\cup\{i-d\}_d\cup\{\text{partner site of the content landing in }(i-d,d)\}_d .\]
The outputs at \(i\) are:

- \(\phi_i(t)\), copied;
- \(\phi_i(t+1)\), which reads \(\phi_i(t-1)\), the slots at \(i\) (giving \(n_d\)) and \(\phi_{n_d(i)}(t)\);
- the slot \((i,d)\), which is the X-image at \((i-d,d)\), transported.

The pair at \(i-d\) alone fixes which content lands in \((i-d,d)\). A landed link's pointer rewrite reads the pair at its partner's site.

Changing one component at a site \(j\notin R_i(s)\) leaves the slots at \(i\) and \(i-d\) unchanged, and with them \(R_i\). The same rule then applies to the same inputs, so no output at \(i\) changes. Hence every edge of \(G_\varphi^K\) at \(s\) joins \(i\) to a site of \(R_i(s)\).

The execution uses this lemma for absence, and confirms the presence of a field edge by a single-component change of \(\phi_j(t)\) by ±3.

### 4. O-inv, restricted form (proved)

*Statement.* Let classes \(K_t\) satisfy \(U(K_t)\subseteq K_{t+1}\), each invariant under the setting operations admitted at tick \(t\). Suppose that on \(K_t\) every output component at \(i\) is a fixed function \(f_{i,t}\) of the components at a fixed finite site set \(N_i(t)\). Then two states of \(K_{t_0}\) that agree on \(N^{(n)}(R)\) have \(n\)-step images that agree on \(R\). Here \(N^{(0)}(R)=R\) and \(N^{(m+1)}=\bigcup_{x\in N^{(m)}}N_x(t_0+n-m-1)\), taken backwards in time.

*Proof.* The proof is the induction of Main L370 with time-indexed reading sets. Both orbits stay in the same \(K_t\) at each tick, so the same \(f_{i,t}\) applies to both. If the inputs at \(N_i(t)\) agree, so does the output at \(i\). \(\square\)

*Application to H-SDC.* X and T read no field component, and W and the settings write no slot. The slot configuration therefore evolves autonomously: the class \(K_t\) of states carrying the orbit's slot configuration at tick \(t\) satisfies the hypotheses, with \(N_i(t)=R_i(s)\) for \(s\in K_t\). [EC] On every configuration, the slot configuration at each tick is the same for every \(\lambda\) and every setting.

*O-inv-dependent consequences (plan §10).* In the window, the reading sets of the A region are disjoint from the B region and conversely [EC]. This holds on the K6 class at \(t_s\) and on the removal-arm class at \(t_s'\). By the restricted cone, a B setting cannot change any A record on these classes, for any field state. R2 ([Main L374–L399]; hypotheses: a finite box, a deterministic \(U\), one-step settings on disjoint regions, a dependency distance greater than the window, one common pre-setting law) then gives \(\lvert S\rvert\le2\) for every pre-setting law on these classes. This is H3's theorem form. E(b) for these classes is the reading-set graph above.

### 5. Lemma L-MON, C14, and why D fails here

**L-MON** is as stated in plan §5, and its proof is the one written there. The proof uses:

- clause (a), \(\phi_b(t_s)\le2^{16}-2\), so that setting 1 replaces \(\Sigma\) by \(\Sigma+1\);
- clause (c), that \(\lfloor(\Sigma+1)/3\rfloor-\phi_a(t_s-1)\) and \(\lfloor(\Sigma+2)/3\rfloor-\phi_a(t_s-1)\) lie in \([0,2^{16})\), so that the raw values are the integers \(v\) and \(v+\delta\);
- one link at \(a\), and settings independent of \(\lambda\) (C2).

The hypothesis (b), \(\Sigma+2<3\cdot2^{16}\), is not used in the proof.

**C14 [EC].** At every setting round where L-MON is applied — P\*'s first round in both directions, and the second rounds of the removal sham and of IP-1:

- clause (a) holds;
- clause (c) holds;
- \(\delta\) is recorded, with \(\delta=0\) at every \(\lambda\);
- clause (b) fails: \(\Sigma=196{,}608=3\cdot2^{16}\) exactly, so \(\Sigma+2\) exceeds \(3\cdot2^{16}\).

Plan §5's parenthetical, that on the background \(2^{15}\) with small perturbations the no-wrap hypotheses hold, is therefore not met for clause (b). Q0 lists C14 among its clauses, so by plan §6 and §10, Q0 is INCONCLUSIVE. The plan is unchanged. Whether clause (b) belongs among L-MON's hypotheses is a question for the owner.

**D fails at this construction (proved).** Write \(\epsilon_j=\phi_j-2^{15}\). The claim is that through \(t_s+1\), on both slices, every site \(j\neq c_X\) has \(\epsilon_j=0\) and \(\epsilon_{c_X}\in\{-1,0,1\}\). The proof is by induction on \(t\).

- A link exists only from \(t=2\). Its endpoints are at \(c_X\pm(t-1)\). Their link slots read each other, never \(c_X\). Their other slots read reference neighbours, including \(c_X\) at \(t=2\). So each site reads \(c_X\) at most once, which is the bound the induction needs.
- Hence every \(j\neq c_X\) has \(\Sigma_j\in6\cdot2^{15}+\{-1,0,1\}\). Since \(6\cdot2^{15}\equiv0\pmod3\), \(\lfloor(\Sigma_j+1)/3\rfloor=2^{16}\), so \(\phi_j(t+1)=2^{15}\).
- At \(c_X\), \(\Sigma=6\cdot2^{15}\), and \(\phi(t+1)=2^{16}-\phi(t-1)\) keeps \(\epsilon_{c_X}\in\{-1,0,1\}\).

So at \(t_s\), \(\Sigma_a=\Sigma_b=6\cdot2^{15}\) at both \(\lambda\), and \(\delta=\lfloor(6\cdot2^{15}+2)/3\rfloor-\lfloor(6\cdot2^{15}+1)/3\rfloor=0\). By L-MON's own computation, which uses clauses (a) and (c) only, the only site of \(R_A\) that reads \(b\) is \(a\), and its value shifts by \(\delta=0\). Every other entry is equal under both remote settings. D therefore fails in both directions at every \(\lambda\), and the computation [EC] agrees.

In the second rounds the first-round settings add further oscillations of amplitude 1. [EC] They leave \(\Sigma=3\cdot2^{16}\) and \(\delta=0\) at every \(\lambda'\) at the sham endpoints and on the IP-1 orbit.

Absorption therefore leaves K10 with no dependence to detect. Its failure reflects the construction, not a defect in the check.

### 6. The plan's score bounds CHSH at this window

At \(k=1\), each wing's setting site and score site are the same: the endpoint site \(a\) at \(t_s\). The score is the parity of \(\phi_a(t_s+1)=\lfloor(\Sigma_a+1)/3\rfloor-\phi_a(t_s-1)\).

- \(\Sigma_a\) contains no copy of \(\phi_a(t_s)\) (ledger item (xi), clause 2; O-cov, §2).
- A's setting changes only \(\phi_a(t_s)\) (C3).

So A's score is a function \(f_\lambda(y)\) of the pre-setting state and the remote setting alone, and B's score is \(g_\lambda(x)\). At each \(\lambda\),
\[S(\lambda)=g_0(f_0+f_1)+g_1(f_0-f_1)\in\{-2,+2\}.\]
The settings are independent of \(\lambda\) (C2), so \(\lvert S\rvert\le2\) for every pre-setting law. This holds whether or not the link transmits. Where the remote setting is absorbed, as here, \(f\) and \(g\) are constant in their arguments, and \(E_{xy}\) does not depend on the settings.

The same argument covers the other CHSH values computed here:

- IP-1's second round;
- IP-2's outer endpoints within each middle-record class;
- IP-4's \(S_{AB}\) at each value of C's setting, and \(S_{AC}\) at each value of B's setting.

Each wing's own setting is applied at its score site, so the pointwise bound holds and survives averaging over the third party's independent setting. A CHSH value above 2 is therefore unreachable with the plan's score at \(k=1\), for any update of this form. Gate B on the full route would have been refuted by this bound.

## Controls (recorded before any verdict, C9)

| Control | Required result | Measured | Status |
| --- | --- | --- | --- |
| K1 | The accepted K1 under \(U\) on \(K_0\): records byte-identical, \(S=2\), NS holds, D equality | Byte-identical; \(S=2\); NS holds; D equality | green |
| K4 | The accepted pointwise-dependence countercontrol, unchanged | Per-configuration marginal test fails at each \(h\); NS passes; D detects | green |
| K5 | The accepted matched-law countercontrol, unchanged | Balanced frequencies; mismatch detected | green |
| K6 | Formation sham: no edge outside \(G_\varphi^{\rm ref}\), D equality, \(\lvert S\rvert\le2\) | No link forms; every reading set lies within distance 1; D equality; \(S=2\) | green |
| K7 | \(a=y\), \(b=\sigma\): NS fails on A; D detects | As required | green |
| K7b | \(a=\sigma\oplus y\), \(b=\sigma\): D detects at fixed \(\sigma\); NS holds | As required | green |
| K8 | F does not credit a supplied separated link | The link is present at \(t_p\) and no formation event occurs; F does not pass | green |
| K9 | \(\sigma'\) reported non-injective | 1,536 images of 1,996 | green |
| K10 | Removal sham: the A–B edge and D present at the second round | The edge is present and confirmed; D is absent (\(\delta=0\) at every \(\lambda'\), §5) | **failed** |

K10 protects N only (plan §8). Under plan §10, a failed control makes the chain class INCONCLUSIVE. K10's failure follows from the absorption of §5, not from a defect of the check: the matched removal comparison has no dependence to remove.

## Checkpoints (§A.41)

| Checkpoint | Measured | Status |
| --- | --- | --- |
| C1 | The implementation follows plan §3.1 clause by clause (the functions `W`, `X`, `T`); \(U^{-1}\circ U=\mathrm{id}\) on all 17,304 states used; K9 | pass |
| C2 | The law of the complete pre-setting state, slots included, is equal across setting pairs in every round; K5 | pass |
| C3 | A setting changes one field component at its own site and no slot; readouts are pure reads | pass |
| C4 | \(G_\varphi^{\rm ref}\) distances at \(t_s\): 3 and 3 > 1 | pass |
| C5 | 2 runs per setting pair in round 1 and 8 in round 2; every raw record kept | pass |
| C6 | Every cohort member is eligible: the designed ideal cohort, with no eligibility function needed | pass, by construction |
| C7 | Commit `6b4655ca` precedes every joint-record computation; `a9325c4a` changes reporting only | pass |
| C8 | R1, R2, R5, R14, R15 and R16 checked where cited (§4 of this note; the R16 counts under G) | pass |
| C10 | D, per-configuration marginals and NS are separate functions and fields; K4, K7b | pass |
| C11 | Integer arrays mod \(2^{16}\), integer offsets, Fractions | pass |
| C12 | No link at \(t_p\) on the P\* arm | pass |
| C13 | Link symmetry after W, X and T at every tick used (51,912 slot checks) | pass |
| C14 | (a) and (c) pass; \(\delta\in\{0,1\}\) is recorded; (b) fails | **(b) failed** |

## Questions, one line each

- **Q0 — INCONCLUSIVE** (failing clause C14 (b)). Every other clause passes:
  - O-rev, O-red/H2, O-cov;
  - box faithfulness: every raw record identical on \(160\times18\times18\);
  - P\* meets on one site and K6 does not;
  - \(t_s=3\) exists;
  - C14 (a) and (c).

  O-inv is proved in its restricted form (§4). The Main §3.2/§3.4 continuous path for H-SDC is OPEN.
- **F — PASS** [EC] on its own criterion, conditional on the designed input:
  - no link at \(t_p\);
  - formation by X from free registers at tick 1;
  - a long edge between the wing regions, confirmed by a single-component change;
  - no edge in K6;
  - not credited on K8.
- **P — PASS** [EC]. The edge is present and confirmed in both directions at ticks 2, 3 and 4, and the separation at \(t_s\) is 3 > 1.
- **D — FAIL** [EC, W]. No \(\lambda\) and local setting give different remote records, in either direction (§5).
- **NS — holds** [EC] on both wings. The L-MON cross-check (D in a direction implies NS fails on that wing) is consistent, holding vacuously.
- **N — VOID** (K10 failed). Measured, not a verdict:
  - arm: no reading-set edge joins the matched A region and the B region, and the A region shows no D from B;
  - transfer: the supplied register holds the link to B, and its region shows no D from B;
  - the transfer leaves the link count at 1;
  - sham: the edge is present but D is absent.
- **G — reported**, with requirement (iii) OPEN.
  - P\* alone: one long edge from \(t=2\), maximum added degree 1. \(2L_Nm_N/N=63/16384\) (\(r_N=1\), \(m_N=63\)) and \(377/16384\) (\(r_N=2\), \(m_N=377\)), \(N=32768\).
  - Medium \(m=4\): \(L_N=1537\), maximum added degree up to 6, \(2L_Nm_N/N=96831/16384\) and \(579449/16384\).
  - Medium \(m=8\): \(L_N=193\), \(12159/16384\) and \(72761/16384\).
  - Medium \(m=16\): \(L_N=25\), \(1575/16384\) and \(9425/16384\).
  - W2 packet crossing the B endpoint (at tick 8): the packet's defect differs from the \(K_0\) reference from tick 9. At tick 30 it occupies 3 sites at offsets 14–16, against 2 at 15–16 in \(K_0\). The packet-free line with the link equals the \(K_0\) line within offset 32 at every tick through 30.
  - Registers move one edge per tick, the graph-cone speed along the axes. If the physical \(c\) is the wave speed \(1/\sqrt3\), they move faster than \(c\). Which speed is physical is not derived.
  - Endpoint curvature and the continuum step are open.
- **E — reported.**
  - At \(t_s\) the endpoints are at \(G_\varphi^{\rm ref}\) distance 4, and the setting-to-readout distance is 3 > \(k\). The wave-cone reach \(k/\sqrt3\) and the packet-cone reach \(k/3\) both lie below 3 (candidate metrics).
  - The endpoints are at \(G_\varphi^K\) distance 1, through the link edge.
  - NS is as on its own line. None of the three is inferred from another.

**Chain class (plan §10, one function): INCONCLUSIVE** (failed control K10; failed Q0 clause C14 (b)). F, P, D and NS are NOT EVALUATED as chain gates. The first gate that does not pass on its own criterion is D, and the first unsupported physical link is L-prod.

## Postdictions

| Item | Verdict | Basis |
| --- | --- | --- |
| IP-1 disentanglement by measurement | NOT EVALUATED | The prerequisite D does not pass. Measured, not a verdict: the link survives the readout (link count 1, fixed by the rule text), and the second-round \(S=2\) is forced by the score (§6) and carries no information about H-SDC |
| IP-2 entanglement swapping | DISAGREES | At the meeting X acts as the identity, so no partner swap occurs. The middle record has one class, because absorption keeps both fair bits from ever reaching the meeting site (§5). In that class \(S_{a'b'}=2\), and each outer marginal is independent of the other's setting. The value \(S\le2\) is forced by the score (§6), so this DISAGREES carries no information about H-SDC |
| IP-3 stationary endpoints | DISAGREES | Recorded at plan time from the rule text, as the owner kept it (Q-2) |
| IP-4 monogamy | AGREES (vacuous) | \(S_{AB}=2\) and \(S_{AC}=2\). Neither pair violates CHSH, so the monogamy trade-off is never exercised, and the values are forced by the score (§6). Reported field: A's record shows D from B and from C, but only when both remote settings are 1. The two unit settings together shift \(\Sigma_a\) by 2, which \(\lfloor\cdot/3\rfloor\) does not absorb. This is one joint effect, not two separate violations |

A DISAGREES is a scoped negative for H-SDC as a physical hypothesis.

## Implementation readings (fixed in `6b4655ca`, before any joint record)

- **I-1.** A wing's raw record is both field slices at its readout region, read at \(t_s+1\); no slot is read.
- **I-2.** Wings are tracked along their registers' trajectories.
- **I-3.** In the second rounds (N, K10, IP-1), the first-round and second-round setting pairs are each uniform and independent. The second-round pre-setting variable is the complete state at \(t_s'\).
- **I-4.** IP-2's middle record is both slices at the meeting site and its six neighbours at the meeting time. Its classes are the distinct raw records.
- **I-5.** IP-4's three settings are independent. \(S_{AB}\) averages over C's setting, and D is evaluated at fixed C setting (and symmetrically).
- **I-6.** K8 supplies P\*'s \(t=2\) link at \(t_p\).
- **I-7.** G reports the R16 diagnostic at \(r_N\in\{1,2\}\), since the plan does not fix \(r_N\). The packet test superposes P\*'s registers (\(\sigma=0\)) on the accepted W2 line with the species \(+1\) packet at offset 5, for 30 ticks.
- **I-8.** A field edge is confirmed by a ±3 change of \(\phi_j(t)\). Absence of an edge is decided by the reading-set lemma (§3).

## Deviations and discrepancies

- **C14 (b).** The plan asserts that the no-wrap hypotheses hold on the background. Clause (b) does not hold at any setting round (§5), and Q0 is INCONCLUSIVE as plan §6 prescribes. The plan was executed as written and is not amended here.
- **K10.** K10 fails for the reason given in §5, which makes N void and the chain class INCONCLUSIVE.
- **Exit status 1.** The status follows from K10. Every checkpoint holds.
- **Reporting commit.** One reporting-only commit follows the first full run (see Reproduction).

## Scope

The results are stated for H-SDC, P\*, this schedule, this window, the settings that add 1, the plan's score and the uniform \(2^{15}\) background. They are not a no-go for state-dependent coupling in general, nor for an observer-level extension. H-SDC is not adopted, and no posit, manuscript, Lean module or registry changes. QX-6 (#1210) is not run, and O-K2 (#868) applies as stated in the plan. The source obligations of plan §11 remain:

- L-prod;
- a physical setting operation and its loader;
- persistent local detection;
- the physical selection of the pre-setting law;
- O-K2(P).

Physical measurement sourcing is **NOT PASSED**.

[SM L106]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L106
[Main L374–L399]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L374-L399
