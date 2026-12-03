# Record stability in a reversible substratum: native mechanisms, bounds and obstructions

**Standing.** A paper-only plan. It executes nothing, adopts no premise and changes no manuscript or
posit-ledger entry (§A.50 items 2 and 6). Authority: owner decision at #914 comment 7367335921 (owner
`amaybaum`, 2026-12-03T04:09Z), quoted: "#1736 — Arm B: Do not introduce a new premise to rescue this
candidate. Prepare a bounded research plan investigating record stability as a general physical
requirement of observation."; "Nonequilibrium structures: Consider dynamically maintained nonequilibrium
structures as candidate mechanisms for native preparation and record stability. Planning only; no
hypothesis is adopted."; "Native preparation and record stability have the highest scientific
priority." The plan also carries the owner's conceptual framing relayed by the coordinating session on
2026-12-03 (observers are ordinary subsystems; four claim strengths; robustness criterion); the GitHub
record of that framing is to be cited when it exists. Guiding draft PR: #1736. Accountable Issue: #1059
through #1736 (see open question Q-1). Writer: the designated writer of branch
`research/probability-selection-914-20261202`. Drafting snapshot `D`: `main` at
`0907679d79ab0dea95e8c17fb87e4632b206ce94`; this branch at `bf5eb453c525481928f877920f5b19360e12b2a0`.
Links marked [B] are pinned to `D`. The plan needs one independent non-author acceptance and then
separate owner approval before execution. Physical measurement sourcing is **NOT PASSED**.

[B]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94

## 0. Goal link (§A.47)

Item served: the #914 lanes "native preparation" and "record stability" (ranked highest by the owner in
the decision quoted above), and through them #1059 (BORN-SEL), whose repeated-capture unit
([RESULT.md](RESULT.md)) left Arm B void at its preservation control C-PRES. For the native update and a
configuration class fixed below, the unit decides which of five stated mechanism candidates makes a
record written by an ordinary reversible copying interaction remain readable, by the observer's native
bounded reads, over stated horizons and error rates, and at which of four claim strengths (§1.4). For
each candidate it reports one label (§6) and the first unsupported link. It names no expected outcome.
It does not decide the probability law, native preparation of ready stock, or any premise.

## 1. Question and definitions

### 1.1 Question

In OI's reversible substratum, what native mechanism, if any, keeps a record readable, stable against
reversal and overwriting for the durations observation needs, while the update stays bijective?

### 1.2 Observers are ordinary subsystems; the record-forming interaction

No candidate may use an observer-specific capability or dynamics. A record is a correlation that an
ordinary reversible interaction creates between a source bit \(s\) and a ready register \(o\), the
functional form being \((s,o)\mapsto(s,o\oplus s)\) with \(o=0\) beforehand, and that is then retained.

**The native update admits a functional equivalent.** The update displayed at
[Main l.298]([B]/papers/Main.md#L298) over \(\mathbb Z/2\), \(u'_x=\sum_{z\sim x}u_z+v_x\), \(v'_x=u_x\)
(\(u\) current, \(v\) previous slice), gives for a neighbour \(o\) of the site \(x_s\) holding \(s\):
\(u'_o=s\oplus v_o\oplus\sum_{z\sim o,\,z\ne x_s}u_z\). On a ready neighbourhood (every other term 0) this
is \(o\mapsto o\oplus s\) with \(s\) retained at \(x_s\) in the previous slice: one step writes \(s\) into
all \(2d\) neighbours and keeps it at \(x_s\) (exact algebra; cheap check in §8). On a non-ready
neighbourhood the copy is XORed with the other neighbours' values, so readiness is part of the
interaction, not of the observer. The rounded rule of [SM l.294]([B]/papers/SM.md#L294) copies by the
same contact, subject to the absorption condition of §5 (P-ABS).

### 1.3 Record, read and stability (operational)

The definitions reuse the corpus's notions: (C2-structural) persistence of a hidden record to the
readback that uses it ([Main l.76]([B]/papers/Main.md#L76)); the record registers and the update
invariance (P), contact isolation (I) and endpoint readback (E) of the detection–erasure unit (DEU,
cited as provenance, §2.3); the operational read bound \(|P_1(A)-P_0(A)|\le d_{\rm TV}(\mu_1,\mu_0)\) for
any fixed read kernel ([H-OBS synthesis l.15]([B]/verification/programmes/oi-qm/reconstruction/hobs-preservation-914-20261201/SYNTHESIS.md#L15));
and #1736's C-PRES, a later step must not change an already committed outcome.

- **Carrier.** A carrier \((X,\varphi)\) of §3.1, two-slice states, \(\varphi\) bijective.
- **Write.** At \(t_w=0\) the native copy contact of §1.2 writes \(s\in\{0,1\}\), drawn independently of
  everything else with weight 1/2, from a source site \(x_s\) into its ready neighbourhood. The two
  branches \(s=0,1\) share every other field.
- **Ready region** \(R_0(w)\): the ball of radius \(w\) around \(x_s\), set to the ready value. Outside it
  the initial law is the counting law (posit (iv) applied to the complement), quantified exhaustively
  or by exact subspace algebra, never sampled.
- **Native read class.** The observer reads finitely many sites ([Main §3.3]([B]/papers/Main.md#L366)):
  any function of both slices on a region \(M\) with \(M\subseteq B(x_s,r)\), \(r=1\), so \(|M|\le 2d+1\).
  The read is not chosen by hand: the success probability at time \(t\) is the Bayes value
  \(p_t=\tfrac12(1+d_{\rm TV}(\mu^{(0)}_{M,t},\mu^{(1)}_{M,t}))\), the best any read in the class achieves.
  A candidate that reads a moving region declares the region's path in advance, and the path counts as
  a supplied ingredient.
- **Grades.** Exact: \(\varepsilon=0\). Robust: \(\varepsilon_r=1/8\), with sensitivity runs at \(1/16\) and
  \(1/4\). A cell whose label changes across the three values is INCONCLUSIVE.
- **Persistence time** (as RECFORM-1's H, provenance): \(\tau_g=\max\{\tau: p_t\ge1-\varepsilon_g\ \forall
  t\in[1,\tau]\}\). Revivals after a failed tick do not raise \(\tau_g\); they are reported separately.
- **Horizons**, fixed now in update ticks: \(H_{\rm read}=2\) (the record outlives the copying step and
  reaches a readback); \(H_{\rm cross}=L\) (one crossing of the carrier); \(H_{\rm long}=4L\).
  \(T_{\rm rec}\), the exact order of \(\varphi\), is computed per carrier and reported. A record with
  \(\tau_g\ge T_{\rm rec}\) persists for all time (periodicity); this is a dynamical fact, not a horizon.
- **Stable to horizon \(H\) at grade \(g\)**: \(\tau_g\ge H\), and C-PRES-G (§5) passes for every admitted
  later operation in \([1,H]\).
- **Admitted later operations** \(\mathcal O\), fixed now: O1, re-firing of the same copy contact at
  \(x_s\) at time \(t'\) (the reopened-edge analogue of Arm B); O2, a write of an independent bit \(s'\) by
  the same contact from a site at graph distance 3 from \(x_s\) (neighbouring overwrite); O3, the read
  itself, as DEU (P)/(I); O4, no operation. An operation addressed to \(M\) itself can always overwrite
  it and is not admitted; stability is relative to \(\mathcal O\) and never absolute (NG-2, §1.5).

### 1.4 Four claim strengths

Every candidate and every label states which of these it establishes:

1. **Realizability:** a record-bearing configuration exists whose record persists for the horizon under
   the native dynamics.
2. **Formation:** it arises from other native configurations.
3. **Typicality:** it arises with a stated probability under a stated law.
4. **Necessity:** it, or a functional equivalent, must arise.

**Robustness criterion.** A realizability result counts only if the configuration class is specified
independently of the target and the result holds across that whole class. Here the class is every
source site, every outside configuration under the counting law, every \(M\) in the read class and every
carrier in the §3.1 grid. A supplied configuration must not encode the answer: the record is always
written by the copy contact from an independent \(s\), and any protecting structure is specified without
reference to \(s\), to \(p_t\), or to the horizons. This unit's exact computations can reach (1), and (2)
only for the copy step from a supplied ready region. (3) and (4) are out of scope (§7); §4 records which
downstream claims need them.

### 1.5 What reversibility forbids, permits, and what is still needed

**(a) Forbidden exactly.**
- *Global erasure.* For bijective \(\varphi\) the distance between the two branches' full-state laws is
  constant in \(t\) (#1732, "reversible microscopic evolution preserves distance between initial
  ensembles", [CAP l.63]([B]/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L63);
  no strict relaxation, [Main l.459]([B]/papers/Main.md#L459)). Loss is only loss of accessibility to
  bounded reads. In a bijective realization reversibility supplies (C2-structural) retention for every
  law, so the requirement bears on a coarse-grained description ([Main l.76]([B]/papers/Main.md#L76)).
- *NG-0, records from an invariant law.* If the write's input law is invariant under the write (for
  example the counting law on the full state), the two branch laws coincide and no record exists at any
  time. Every record therefore consumes a ready, non-invariant resource. This is the readiness capacity
  condition of [Lane A]([B]/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/A-THEOREM-RESULT.md)
  in its smallest form.
- *NG-2, absolute stability.* For any record there is a bijective operation that reverses it
  (\(\varphi^{t}\) composed with the branch flip composed with \(\varphi^{-t}\)). Stability can only hold
  relative to a class of operations of bounded support and duration.
- *No arrow.* The update is time-reversal symmetric, \(R\varphi R=\varphi^{-1}\) with \(R(u,v)=(v,u)\)
  (re-derived in §8; RECFORM-1 C5 is provenance). With an \(R\)-invariant ready law every forward
  persistence has an equal backward mirror ([Substratum l.407]([B]/papers/Substratum.md#L407)).
- *Recurrence.* On a finite representative, at \(t\equiv0 \bmod T_{\rm rec}\) the whole state returns
  ([Main l.123]([B]/papers/Main.md#L123)); for a write made by an autonomous contact inside the carrier
  the pre-write state recurs, so \(\tau_g<T_{\rm rec}\) for such records.

**(b) Permitted.**
- *Effective irreversibility for bounded reads and bounded operations:* information spread over more
  sites than an operation can touch cannot be undone by it. The visible factor of a finite bijection
  has zero asymptotic entropy rate ([Structure l.1214]([B]/papers/Structure.md#L1214)), so effective
  irreversibility is a statement about bounded windows, never about the full trajectory.
- *Recurrence times beyond the horizon:* the order of the exact linear rule depends on the arithmetic
  of \(L\) ([SM l.296]([B]/papers/SM.md#L296); §8 gives 8 against 2046 at \(d=2\)).
- *Redundancy:* the copy contact writes \(2d\) copies at once (§1.2), the substrate of a majority read.
  The corpus has no quantum-Darwinism result; redundancy is treated here only as a classical
  repetition structure.
- *Erosion with a slow coarse-grained bath:* (C2-slow) implies (C2-structural) under uniform erosion,
  and a fast uniformly erasing bath suppresses readback exponentially
  ([Main l.167]([B]/papers/Main.md#L167)); fast dynamics with conserved routing also retains records
  (the shift-register remark at [Main l.76]([B]/papers/Main.md#L76)).
- *Persistent coherent structures:* rule Q carries a W2 defect glider of period 6 and shift 2 on its
  line background ([UNIV-2 l.91]([B]/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L91)).

**(c) Still needed.** A native mechanism that keeps the record within the bounded read class for the
horizon against \(\mathcal O\), with its supplied ingredients counted; the native source of the ready
region (native preparation lane); and, for downstream use, formation, typicality and possibly
necessity (§4).

## 2. Corpus survey (§A.19)

### 2.1 Searched

`papers/*.md`, `book/ch*.md`, `verification/programmes/oi-qm/reconstruction/`, and
`verification/lean-mathlib/OIBridge/`, at `D`, for: record, readout, readback, persistence, retention,
erasure, Landauer, irreversib, recurrence, Poincaré, entropy rate, arrow of time, second law,
coarse-grain, redundan, Darwinism, nonequilibrium, dissipative structure, glider. Off-`main` branches
read: detection–erasure unification (`21506fa39ffd648e16a1e6d53307cc488c566f89`), H-Bell persistent
adjacency (`2ea14396f133be3941f1a6c203e5bb4aff1a246c`), RECFORM-1 (`9ee5726e9b95e5ba29d104c961fdc88d27c4a7ba`,
open PR #1662). No hit for "Landauer" or "Darwinism" in `papers/` or `book/`.

### 2.2 Reused, on `main` (support)

| Item | Content used | Layer |
| --- | --- | --- |
| Update display, [Main l.298]([B]/papers/Main.md#L298); posit (xiii), [Main l.740]([B]/papers/Main.md#L740) | The carrier N-LIN and the copy contact (§1.2) | paper; kernel `ruleDynamics` |
| Exact linear rule, invariants and order, [SM l.296]([B]/papers/SM.md#L296) | Conserved quadratic forms; order below the largest shell | paper |
| Rounded rule, [SM l.294]([B]/papers/SM.md#L294) | Carrier N-RND | paper |
| (C2) two forms; fast-bath lemma, [Main l.76]([B]/papers/Main.md#L76), [l.167]([B]/papers/Main.md#L167) | Retention is global; erosion bound for the coarse-grained channel | paper |
| Persistent record as observer-domain selection, [Main l.34]([B]/papers/Main.md#L34) | "a momentary registering with no persistent record [...] fails C2"; a structural commitment, not a theorem | paper |
| Recurrence step and kernel, [Main l.123]([B]/papers/Main.md#L123), `iterate_return_at_order` in `OIBridge/RootedRecurrenceBridge.lean` | Exact return on a finite representative | kernel + paper |
| Zero entropy rate of the visible factor, [Structure l.1214]([B]/papers/Structure.md#L1214) | Effective irreversibility is windowed | paper |
| No strict relaxation, [Main l.459]([B]/papers/Main.md#L459); distance preservation, #1732 | Forbidden list (a) | paper, reviewed |
| Arrow of time as a boundary-condition projection, [Substratum l.58]([B]/papers/Substratum.md#L58), [l.407]([B]/papers/Substratum.md#L407) | No substrate arrow; direction from boundary conditions | paper |
| Readiness capacity, [Lane A]([B]/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/A-THEOREM-RESULT.md); Lane C two-well balance | Ready resource accounting; NG-0 | paper, reviewed |
| Operational read bound, [H-OBS l.15]([B]/verification/programmes/oi-qm/reconstruction/hobs-preservation-914-20261201/SYNTHESIS.md#L15) | Bayes read value \(p_t\) | paper, reviewed |
| W2 glider, [UNIV-2 l.91]([B]/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L91) | Candidate K3-b | exact computation |
| #1736 Arm B witness, [RESULT.md](RESULT.md) (this branch) | Failing case for C-PRES-G | exact computation, reviewed |

### 2.3 Provenance only (off `main`)

Each is classified under §A.42 item 8 as provenance: no claim of this plan uses its content as support,
and what the plan uses is restated as a definition or re-derived.

- **DEU** (#1733): the (P)/(I)/(E) definitions and countercontrols CC1–CC3 are adopted as definitions.
  Its matched-setting amendment derives that no setting in its class leaves the marker reference
  unidentified: the final counters and the drive ledger's switching work record it. In a reversible
  model the which-reference information stays in some accessible register. That bears on (a) and is
  not used as a premise.
- **H-Bell H-SDC** (#1734): its persistence gate P passed for a designed edge; its D gate failed because
  the background sum \(6\cdot2^{15}\) is divisible by 3 and the floor absorbed unit changes. This is the
  absorption hazard for N-RND (P-ABS, §5).
- **RECFORM-1** (#1662): the persistence-time definition, two-tick retention of achieved writes, and the
  mirrored write C5. Definitions adopted; C5 re-derived in §8.

### 2.4 Not found

No record on `main` or on the read branches computes the persistence time of a natively copied record
under the native update at a bounded read region, with stability against later operations. No record
treats dynamically maintained nonequilibrium structures under the native update.

## 3. Construction and candidates

### 3.1 Carriers (fixed now)

- **N-LIN.** The exact linear rule of [Main l.298]([B]/papers/Main.md#L298) over \(\mathbb Z/2\) on tori
  \(d=2\), \(L\in\{8,11,12,16\}\) and \(d=3\), \(L\in\{4,5,6,8\}\), with an alphabet check over
  \(\mathbb Z/3\) at \(d=2\), \(L\in\{5,7\}\). The set mixes powers of two and other sizes so that no label
  rests on one arithmetic class. By linearity the branch difference at time \(t\) is \(\varphi^t(\Delta)\),
  independent of the background, and with a background uniform on an affine subspace the marginals on
  \(M\) are cosets of one subspace \(V_t\): \(p_t\in\{1/2,1\}\), with \(p_t=1\) iff
  \(\varphi^t(\Delta)|_M\notin V_t\). This is exact GF(2) rank algebra (to be written out as Lemma L-LIN at
  CK-0), with no floating point.
- **N-RND.** The rounded rule \(x(t+1)=\lfloor(\sum_{\rm nn}x(t)+1)/k\rfloor-x(t-1)\bmod q\) on the
  representatives \(0,\dots,q-1\) ([SM l.294]([B]/papers/SM.md#L294)), \(d=1\), \(k=2\), \(q=3\),
  \(L\in\{5,6,7\}\), enumerated exhaustively over the outside configurations (at most \(3^{14}\) states).
- **N-Q.** Rule Q (\(q=2^{16}\), \(d=3\), background \(c=2^{15}\)) with the W2 line background, reusing
  UNIV-2's carrier and checks script unchanged, for K3-b only.

The ready value is 0 for N-LIN. For N-RND and N-Q the ready value \(r\) and the copy amplitude \(a\) are
the lexicographically smallest pair for which the copy contact changes every neighbour's next value
(P-ABS). The pair is fixed by that rule before any persistence cell is computed (§8: at \(d=3\), \(k=3\)
the pair \((0,1)\) is absorbed and \((0,2)\) is the first admitted; at \(d=1\), \(k=2\), \(q=3\) the pair
\((0,1)\) is admitted).

### 3.2 Candidates (closed list)

Each is stated by its physical property first (§A.29, "Introduce, then challenge"). "Native" means the
update, the copy contact, the counting law outside \(R_0\), and the read class. "Supplied" means
anything else; the ready region \(R_0(w)\) at its minimal size \(w_0=1\) is the irreducible input
required by NG-0 and is carried as precondition R0, not counted as supplied.

**K1. Recurrence-time protection.**
- *Property.* A finite reversible carrier cannot return a lost record, nor undo a capture, before its
  recurrence; loss and reversal are confined to recurrence scales.
- *Native / supplied.* Native: bijectivity and finite order. Supplied: the finite representative (its
  results carry finite scope, [Main l.740]([B]/papers/Main.md#L740)). No premise added.
- *Controls preserved.* C-REV, C-DIST, C-ARROW, C-REC (§5).
- *Prediction beyond Arm B.* For N-LIN, \(T_{\rm rec}\) and the local revival times of a copied record
  follow the refocusing of the impulse response, set by the 2-adic structure of \(L\); for example the
  \(d=2\), \(L=32\) impulse response refocuses on the source site at \(t=30\), and the state returns at \(t=32\) (§8). Prediction: revival times of
  \(p_t\) at fixed \(M\) coincide with refocusing times of \(\varphi^t(\Delta)\), independently of \(w\).
- *Expected scope.* Recurrence bounds the duration of loss; it supplies no persistence. Strength: (1).

**K2. Redundancy and majority encoding.**
- *Property.* The copy contact fans \(s\) out into \(2d\) sites; a record held in many disjoint fragments
  survives operations of bounded support and disorder reaching some fragments.
- *Native / supplied.* Native: the fan-out of §1.2 and its continuation under the update. Supplied:
  none beyond R0; a read region larger than \(r=1\) would be supplied and is run only as an ablation.
- *Controls preserved.* C-REV, C-DIST, C-PRES-G (O1, O2), DEU (P)/(I) for O3.
- *Prediction beyond Arm B.* The number of disjoint fragments of size \(\le 2d+1\) from which \(s\) is
  recoverable, \(R_{\rm frag}(t)\), grows with the cone up to the invasion time of the counting-law region
  and is zero at refocusing gaps; a majority read over the fragments survives O1 re-firing exactly when
  \(R_{\rm frag}(t')>2|{\rm supp\,O1}|\).
- *Expected scope.* Strength (1) and, from R0, (2) for the copy step.

**K3. Dynamically maintained nonequilibrium structure.**
- *Property.* A region is kept quiet, away from the background law, by a sustained structure: a flux of
  ready material from a low-entropy stock through the region toward a sink (K3-a), or a coherent moving
  structure that carries the record through a quiet medium (K3-b, the W2 glider).
- *Native / supplied.* Native: the update, and the glider of N-Q. Supplied: the stock (K3-a, its size
  \(W_{\rm s}\) fixed now at \(4L\) sites upstream), or the W2 line background and the glider's read path
  (K3-b). Under the robustness criterion the background and path are specified by UNIV-2, not by this
  unit, and the record is copied into the glider by the contact, not placed.
- *New premise?* None is adopted. If maintenance needs an exchange with an external stock, as H-RENEW
  did, that exchange is a named hypothesis H-STOCK for the owner, not executed (§7).
- *Controls preserved.* C-REV and C-PERM on the global map including stock and sink, C-DIST,
  C-PRES-G, and #1736's C-PRES framing.
- *Prediction beyond Arm B.* A stock-lifetime law: \(\tau_g\) grows linearly with the stock length that
  feeds \(M\) and is independent of the background size, with a slope fixed by the cone speed; for
  K3-b, \(\tau_g\) equals the glider's quiet-path length.
- *Expected scope.* At best STABLE-WITH-SUPPLIED-INPUT, strength (1); formation of the stock is the
  native preparation lane's obligation.

**K4. Dilution with native coarse-graining.**
- *Property.* A capture's trace spreads into more degrees of freedom than any bounded later operation
  touches, so the capture cannot be reversed by that operation, while the record stays readable in a
  bounded region. The coarse-graining is the observer's native bounded read and operation support, not a
  partition chosen afterward.
- *Native / supplied.* Native throughout. No premise added.
- *Controls preserved.* C-PRES-G (O1), C-CONE, C-DIST.
- *Prediction beyond Arm B.* For N-LIN, exact reversal of the record at \(M\) by O1 fired at \(t'\) is
  possible iff \(\varphi^{t}(\Delta)+\varphi^{t-t'}(\Delta)\) restricted to \(M\) lies in \(V_t\); the set of
  such \(t'\) is predicted to be empty once \(|{\rm supp}\,\varphi^{t'}(\Delta)|>|\Delta|\), except at
  refocusing times. This states, as a dynamical criterion, the H-BACK failure: the reversal there used
  an undiluted local threshold.
- *Expected scope.* Strength (1).

**K5. No-go candidate (linear-rule obstruction).**
- *Property.* In a linear reversible medium an incoming difference propagates by superposition and
  leaves no imprint once it has passed; nothing localizes it.
- *Class.* N-LIN with \(R_0(w)\), any \(w\), the native read class.
- *Statement to test.* (NG-LIN) \(\tau_g=\min\{t:\varphi^t(\Delta)|_M\in V_t\}-1\), and \(\tau_g\le t^*(\Delta,M)\),
  the first time the free difference vanishes on both slices of every \(M\) in the class, for every
  \(w\), including the all-ready carrier. If \(t^*\) is finite on every carrier of the grid and the proof
  holds, the class is OBSTRUCTED at horizons beyond \(t^*\) (or BOUNDED, if \(t^*\ge2\)).
- *Controls preserved.* C-REV, C-DIST, C-CONE; L-LIN checked against exhaustive enumeration on the
  smallest carrier.
- *Prediction.* \(\tau_g\) at fixed \(M\) does not grow with \(w\) beyond \(t^*\).

## 4. Downstream use (pointer only, no claims)

- **Probability selection.** #1736's Arm B failed because H-BACK reverses a capture on a reopened edge.
  That is a property of H-BACK, not of reversibility as such (NG-2 says only that some operation can
  reverse any record). An exhibited persistent record configuration with its lifetime (strength (1))
  answers whether a capture outcome can stay fixed under native dynamics and the admitted later
  operations; that is what a preservation control such as C-PRES needs. It does not supply the event
  law. Selecting a law over repeated captures needs the capture to be written by a native contact
  (strength (2)) and the frequencies of ready configurations under a stated law (strength (3)); the
  #1736 result locates its first unsupported link at native preparation (L0).
- **C2 and observer selection.** Main treats a persistent record as part of the observer-admitting
  domain ([Main l.34]([B]/papers/Main.md#L34)), a commitment. A necessity claim (4) would be needed to
  derive it.
- **Detection–erasure and H-Bell.** A K2 or K4 positive would give the held latch and the persistent
  local detection those units list as source obligations a native realizability witness, not a source.

## 5. Decisive checks, cheapest first

Script `recstab.py` (standard library, integers and `fractions.Fraction` only), written at execution.
Each checkpoint commits its output before the next runs. Runtime cap per checkpoint: 10 minutes
locally; beyond that the unit stops and publishes a CI plan (§A.40).

### 5.1 Controls (CK-1, before any candidate cell)

| ID | Required behaviour | Fails on |
| --- | --- | --- |
| C-REV | Every step bijective on the full two-slice state (with stock and sink in K3-a), exhaustive on the smallest carrier of each family | a reset mutant (one site set to the ready value each tick) |
| C-DIST | Full-state branch distance constant in \(t\) | the same reset mutant |
| C-ARROW | \(R\varphi R=\varphi^{-1}\) on every state of the smallest carrier | a mutant with a non-symmetric weight \(A\ne A^{\top}\) |
| C-REC | \(T_{\rm rec}\) by two methods (impulse return in both slices, using translation invariance; direct return of every basis vector) agree | — (agreement is the control) |
| C-CONE | No dependence beyond graph distance \(t\) after \(t\) steps | a mutant adding a next-nearest coupling |
| L-LIN | Coset criterion of §3.1 equals exhaustive Bayes values on \(d=2\), \(L=4\) | a background that is not uniform on a subspace (must disagree with the criterion's precondition flag) |
| P-ABS | The copy contact changes each neighbour's next value; reported fraction of absorbed contacts over all backgrounds | \(d=3\), \(k=3\), \((r,a)=(0,1)\), absorbed (§8) |
| C-PRES-G | For each \(O\in\mathcal O\), committed readout unchanged to the horizon | #1736 Arm B witness S6, \(h=(0,0,0)\): capture at tick 1 reversed at tick 2; must report failure |
| DEU-P/E | (P) stepwise and (E) at the read for O3 | DEU CC1 (swap out and back: (E) holds, (P) fails) and CC3 (flip: (E) fails) |
| GC | Label generator calibration (§6): each label output from a synthetic measurement tuple meeting its conditions | any label not produced |

A failed control voids every verdict of the cells it governs.

### 5.2 Candidate checks

| Order | Check | Failure condition | Countercontrol (a construction where the hypothesis is false) |
| --- | --- | --- | --- |
| 1 | K1: \(T_{\rm rec}\) and revival times vs \(H_{\rm long}\) | \(T_{\rm rec}\le H_{\rm long}\) on some grid carrier, or revivals do not match refocusing | \(d=2\), \(L=8\): \(T_{\rm rec}=8<32\) (§8) |
| 2 | K5: L-LIN, then \(t^*\) and \(\tau_g(w)\) on N-LIN | \(\tau_g\) grows with \(w\) beyond \(t^*\), or \(t^*\) infinite on some carrier, or a proof step fails | decoupled-site mutant (one site with zero coupling): \(\tau_g\) unbounded, must break NG-LIN |
| 3 | K4: reversal set for O1 on N-LIN | reversal possible at some \(t'\) with \(|{\rm supp}\,\varphi^{t'}\Delta|>|\Delta|\) outside refocusing times | \(d=1\) chiral write (previous slice \(\delta_i\), current slice \(\delta_{i+1}\)): a single right-mover of support 1, reversible by O1 at every \(t'\) |
| 4 | K2: \(R_{\rm frag}(t)\), majority read under O1, O2 | majority readout changed by O1 or O2 at some \(t\le H\), or \(R_{\rm frag}\) zero before \(H_{\rm read}\) | single-fragment write next to the counting-law boundary (\(w=w_0\)) |
| 5 | N-RND repeats of checks 2–4, exhaustive | as above; a P-ABS failure stops the cell INCONCLUSIVE | the absorbed pair \((0,1)\) at \(d=3\), \(k=3\) |
| 6 | K3-a: stock-fed quiet region; ablation with stock length 0 | \(\tau_g\) not above the ablation value, or C-REV fails with stock and sink | stock length 0 |
| 7 | K3-b: glider record on N-Q via UNIV-2's script | glider destroyed or species readout changed before \(H\); O2 at distance 3 changes it | UNIV-2 background with the line removed |

A favourable outcome at any check receives the §A.31 skeptical pass: the favourable cell is re-derived by
a second method (exhaustive enumeration on the smallest carrier, or paper derivation) before its label
prints.

### 5.3 Invariant → checkpoint (§A.41)

| Invariant asserted | Checkpoint |
| --- | --- |
| Update and every operation bijective on the full state | C-REV at CK-1 |
| No global erasure in any cell | C-DIST at CK-1, repeated per cell |
| Record written only by the native copy contact from an independent \(s\) | CK-0 assertion in the write routine; GC tuple 7 |
| Read not chosen by hand (Bayes value) | CK-0: \(p_t\) computed from the two marginals only |
| Configuration class fixed before cells (R0, background, grid, \(\mathcal O\), horizons, \((r,a)\)) | CK-0 prints the class; hash of this plan checked |
| No floating point in any verdict | CK-0 type assertion |
| Labels from the §6 table on measured booleans | GC at CK-1; verdict printer reads only booleans |
| Absorption hazard checked | P-ABS at CK-1 |
| Revivals excluded from \(\tau_g\) | CK-0 unit test on a synthetic \(p_t\) series with a revival |

## 6. Outcome classification (preregistered rule)

Per candidate and carrier family. The conditions are mutually exclusive and are evaluated all at once,
not in a first-match order; their exhaustiveness is checked by GC, which feeds the generator one
synthetic tuple per label and one tuple meeting none of 1–5.

| Label | Condition | Claim strength established | First unsupported link reported |
| --- | --- | --- | --- |
| VOID | A governing control failed, or two labels' conditions both hold (inconsistency) | none | the failed control |
| OBSTRUCTED (class) | Controls green; a proof (exact algebra or paper, checked against exhaustive enumeration on the smallest carrier) shows \(\tau_g<H_{\rm read}\) for every construction in the stated class | a negative for the class only | none inside the class; the class boundary is stated |
| STABLE-NATIVE (scoped) | Controls green; no supplied ingredient beyond R0 at \(w_0\); \(\tau_g\ge H_{\rm long}\) or \(\tau_g\ge T_{\rm rec}\) on every grid carrier; C-PRES-G passes for all of \(\mathcal O\); robust across the three \(\varepsilon\) values | (1) across the class; (2) for the copy step given R0 | native source of R0 (preparation lane) |
| STABLE-WITH-SUPPLIED-INPUT | As STABLE-NATIVE, but with a declared supplied ingredient; and its ablation lowers \(\tau_g\) below \(H_{\rm long}\) (an ablation that does not is removed and the cell re-evaluated) | (1) given the supplied ingredient | the supplied ingredient |
| BOUNDED | Controls green; \(\tau_g\ge H_{\rm read}\) on every grid carrier; a proved bound \(\tau_g\le B\) for the class, with \(B<H_{\rm long}\) at \(w_0\) on some grid carrier | (1) up to \(B\), and a lifetime bound | the mechanism that would exceed \(B\) |
| INCONCLUSIVE | None of the above: no bound proved, label sensitive to \(\varepsilon\), grid-size dependence unresolved, or P-ABS stop | none | the undecided step |

**Non-predetermination notes.** \(H_{\rm long}=4L\) is fixed and does not depend on \(T_{\rm rec}\), so
whether recurrence falls inside the horizon is decided by the computed order. STABLE-NATIVE is
reachable in the rule (GC). Whether any native construction reaches it is the unit's question, and no
dynamical calibration for it exists in the corpus. OBSTRUCTED for the counting-law background is
forced by NG-0, so that background is used only as a calibration of the generator, never as a candidate
cell.

## 7. Scope, stops and what is not decided

- **Scope.** N-LIN, N-RND and N-Q as fixed in §3.1; the copy contact; R0 with counting-law outside; the
  native read class at \(r=1\); \(\mathcal O\) as listed. Negatives hold only for the stated class.
- **Not decided.** Typicality (3) and necessity (4); native preparation of R0 or of any stock; the
  probability law; any physical realization. No conditional result is presented as physically
  established.
- **Open hypothesis for the owner, not executed.** H-STOCK (K3-a): a sustained reversible exchange of the
  quiet region's boundary with an external low-entropy stock, the analogue of H-RENEW. Its physical
  property, stated first: a gradient between a ready reservoir and a sink drives a flux through the
  record region. It is listed only if K3-a cannot be run within the carrier.
- **Stops.** A provenance anomaly (§A.26); a control failure (the governed cells are VOID, the rest
  continue); a runtime cap; any case \(\mathcal O\) or the class does not determine, which stops that cell
  INCONCLUSIVE with no rule chosen to fill it.
- **Review and approvals.** One independent non-author review of this file at its exact SHA-256; owner
  approval to execute; one independent result review; preservation or merge each by its own owner
  decision.

### Open questions for the owner

- **Q-1.** Accountable Issue: #1059 through #1736, or a dedicated record-stability Issue.
- **Q-2.** Which downstream claims need more than realizability (1)? From the corpus: a preservation
  control such as C-PRES needs (1) for the configuration the capture actually writes; physical
  probability selection needs (2) and (3) (the #1736 result stops at native preparation L0; posit (iv)
  is the typicality postulate, [Main l.740]([B]/papers/Main.md#L740)); deriving persistence as part of
  the observer domain needs (4), which Main holds as a commitment ([Main l.34]([B]/papers/Main.md#L34)).
  The owner's confirmation is asked for the last two.
- **Q-3.** Whether K3-b may reuse UNIV-2's W2 background as an independently specified class under the
  robustness criterion, or whether a background class must be enumerated.

## 8. Self-check against the plan-review checklist

Cheap arithmetic, run now with a throwaway script (not a decisive check; integer arithmetic):

- **Copy contact** (§1.2): at \(d=1,2,3\), \(L=6\), on a ready background one step writes \(s\) into all
  \(2d\) neighbours and keeps it at the site in the previous slice, for \(s=0,1\).
- **Order of N-LIN over \(\mathbb Z/2\)** (impulse return in both slices): \(d=1\): \(T_{\rm rec}=L\) for even
  \(L\), \(2L\) for odd \(L\), \(L=3..20\). \(d=2\): \((L,T)=(3,6),(4,4),(5,30),(6,12),(7,126),(8,8),(9,126),(10,60),(11,2046),(12,24)\).
  Over \(\mathbb Z/3\), \(d=2\): \((2,12),(3,18),(4,12),(5,120),(6,36),(7,1092)\).
- **Impulse support**, \(d=2\), \(L=32\), \(t=1..32\): 4, 5, 16, 9, 20, 21, 64, 25, 36, 29, 80, 41, 84, 85,
  256, 85, 84, 41, 80, 29, 36, 25, 64, 21, 20, 9, 16, 5, 4, 1, 0, 1; the single site at \(t=30\) is the source site, and the initial state recurs at \(t=32\). At \(d=1\) it grows as \(t+1\).
- **Time reversal**: \(R\varphi R=\varphi^{-1}\) holds on 200 random states, \(q=5\), \(d=2\), \(L=6\).
  Algebra, with \((u,v)=(x(t-1),x(t))\): \(\varphi(u,v)=(v,Av-u)\), \(R\varphi R(u,v)=(Au-v,u)=\varphi^{-1}(u,v)\).
- **Absorption** (rounded rule, ready \(r\), amplitude \(a\), one neighbour changed): \(d=3\), \(k=3\):
  \((0,1)\) absorbed at \(q=2^{16}\) and \(q=3\); \((0,2)\) admitted. \(d=1\), \(k=2\), \(q=3\): \((0,1)\)
  admitted. (H-SDC's background \(6\cdot2^{15}\) absorbs a unit change for the same reason.)

| Item | Check |
| --- | --- |
| 1. Test sensitivity | Each check in §5.2 has a concrete failing construction: \(L=8\) recurrence 8 < 32 (K1); a decoupled-site mutant (K5); the \(d=1\) chiral write, support 1 for all \(t\) (\(x(t+1)=\delta_i+\delta_{i+2}-\delta_i=\delta_{i+2}\)) and reversible by O1 (K4); the single fragment at \(w_0\) (K2); stock length 0 (K3-a); the line-removed background (K3-b); the absorbed pair (N-RND); and Arm B's S6 witness for C-PRES-G. Each control's mutant is listed in §5.1. |
| 2. Discriminability | The labels separate: no record (OBSTRUCTED), finite proved lifetime (BOUNDED), persistence from the dynamics alone (STABLE-NATIVE), persistence that needs a load-bearing extra ingredient (STABLE-WITH-SUPPLIED-INPUT, with ablation), undecided (INCONCLUSIVE). The two STABLE labels differ by the declared supplied set and the ablation, not by size. Each label states its claim strength. |
| 3. Non-predetermination | Labels are not first-match (#1738); GC checks reachability. The read is the Bayes value, not chosen. Background: the counting law is excluded as a candidate cell, since NG-0 forces it; ready values follow P-ABS, fixed before cells (#1734). \(H_{\rm long}\) does not depend on \(T_{\rm rec}\), and the grid mixes \(T_{\rm rec}\) above and below \(4L\) (8 vs 2046). \(\varepsilon\) sensitivity is reported; for N-LIN \(p_t\in\{1/2,1\}\), so \(\varepsilon\) cannot decide those cells. With \(w_0=1\), a large ready buffer cannot pass as a native mechanism: buffer size counts as supplied. In an all-ready carrier, whether \(\varphi^t(\Delta)\) stays nonzero on \(M\) is computed by L-LIN, not assumed. |
| 4. Satisfiability | Preconditions hold: the copy contact exists (§1.2); P-ABS has an admitted pair in every N-RND/N-Q family (§8); every carrier is within the runtime cap (largest exhaustive N-RND space \(3^{14}\approx4.8\times10^6\); N-LIN uses rank algebra on at most \(2\cdot8^3=1024\) bits); every control's expected answer holds for the native rule by the algebra above (bijectivity of \(\varphi\), \(R\varphi R=\varphi^{-1}\), cone of radius \(t\)); C-PRES-G's failing case is an established witness. STABLE-NATIVE has only a generator-level calibration, stated in §6. |

Physical measurement sourcing remains **NOT PASSED**.
