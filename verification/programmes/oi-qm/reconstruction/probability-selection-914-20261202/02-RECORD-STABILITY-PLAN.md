# Record stability in a reversible substratum: native mechanisms, bounds and obstructions

**Standing.** A paper-only plan. It executes nothing, adopts no premise and changes no manuscript or
posit-ledger entry (§A.50 items 2 and 6). Authority: owner decision at #914 comment 7367335921 (owner
`amaybaum`, 2026-12-03T04:09Z), quoted: "#1736 — Arm B: Do not introduce a new premise to rescue this
candidate. Prepare a bounded research plan investigating record stability as a general physical
requirement of observation."; "Nonequilibrium structures: Consider dynamically maintained nonequilibrium
structures as candidate mechanisms for native preparation and record stability. Planning only; no
hypothesis is adopted."; "Native preparation and record stability have the highest scientific
priority." The plan also carries the owner's conceptual guidance of 2026-12-03 (observers are ordinary
subsystems; four claim strengths), recorded at #914 comment 7367614223. The robustness criterion recorded
in the same comment is the designated writer's addition, not the owner's. Guiding draft PR: #1736.
Accountable Issue: #1059 through #1736 (see open question Q-1). Writer: the designated writer of branch
`research/probability-selection-914-20261202`. Drafting snapshot `D`: `main` at
`0907679d79ab0dea95e8c17fb87e4632b206ce94`; this branch at `0a3cb835fef297848bf9d7e497689fa9f8f49e0e`
(revision r3, answering the independent delta review of r2 at that commit). Links marked [B] are pinned to `D`.
The plan needs one independent non-author acceptance and then separate owner approval before execution.
Physical measurement sourcing is **NOT PASSED**.

[B]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94

## 0. Goal link (§A.47)

Item served: the #914 lanes "native preparation" and "record stability" (ranked highest by the owner in
the decision quoted above), and through them #1059 (BORN-SEL), whose repeated-capture unit
([RESULT.md](RESULT.md)) left Arm B void at its preservation control C-PRES. For the native update and a
configuration class fixed below, the unit decides how long a record written by an ordinary reversible
copying interaction into a register separate from its source stays readable by native bounded reads,
under stated horizons, error rates and later operations. It decides whether any of the candidate
mechanisms lengthens that lifetime beyond a static ready buffer holding the same resource, and at which of
four claim strengths (§1.4). For each candidate it reports one label (§6) and the first unsupported link.
It names no expected outcome for the open cells (§3.3). It does not decide the probability law, native
preparation of ready stock, or any premise.

## 1. Question and definitions

### 1.1 Question

In OI's reversible substratum, what native mechanism, if any, keeps a record readable, stable against
reversal and overwriting for the durations observation needs, while the update stays bijective?

### 1.2 Observers are ordinary subsystems; the record-forming interaction

No candidate may use an observer-specific capability or dynamics. A record is a correlation between a
source subsystem and a separate register subsystem, created by an ordinary reversible interaction whose
functional form is \((s,o)\mapsto(s,o\oplus s)\) with \(o=0\) beforehand, and then retained.

**The native update admits a functional equivalent.** The update displayed at
[Main l.298]([B]/papers/Main.md#L298) over \(\mathbb Z/2\), \(u'_x=\sum_{z\sim x}u_z+v_x\), \(v'_x=u_x\)
(\(u\) current, \(v\) previous slice), gives for a neighbour \(o\) of the source site \(x_s\):
\(u'_o=s\oplus v_o\oplus\sum_{z\sim o,\,z\ne x_s}u_z\). On a ready neighbourhood (every other term 0) this
is \(o\mapsto o\oplus s\), with \(s\) retained at \(x_s\) in the previous slice: one step writes \(s\) into
all \(2d\) neighbours (exact algebra; check in §8). Readiness is part of the interaction, not of the
observer. The rounded rule of [SM l.294]([B]/papers/SM.md#L294) copies through the same contact, subject
to the absorption condition P-ABS (§3.1).

**Ready condition and minimal ready region.** The copy is exact when \(v_o=0\) on the sphere of radius 1
around \(x_s\) and \(u_z=0\) on the spheres of radius 1 and 2; the register's previous slice at \(t=1\) is
\(u_o(0)\). The minimal ready region \(R_0\) is fixed by the criterion "the smallest ball around \(x_s\),
both slices at the ready value, on which this ready condition holds": the ball of radius \(w_0=2\). At
\(w=1\) the radius-2 sphere is under the counting law, the copies are XORed with noise, and the register
carries no record at \(t=1\) (§3.3).

### 1.3 Record, read and stability (operational)

The definitions reuse the corpus's notions: (C2-structural) persistence of a hidden record to the
readback that uses it ([Main l.76]([B]/papers/Main.md#L76)); the operational read bound
\(|P_1(A)-P_0(A)|\le d_{\rm TV}(\mu_1,\mu_0)\) for any fixed read kernel
([H-OBS synthesis l.15]([B]/verification/programmes/oi-qm/reconstruction/hobs-preservation-914-20261201/SYNTHESIS.md#L15));
and #1736's C-PRES, a later step must not change an already committed outcome.

- **Carrier.** A carrier \((X,\varphi)\) of §3.1, two-slice states \((x(t-1),x(t))\), \(\varphi\) bijective.
- **Write.** At \(t=0\) the source site holds \(s\in\{0,1\}\) in its current slice (N-LIN; \(r+as\) on the
  rounded carriers), \(s\) drawn independently of everything else with weight 1/2. Everything else is
  common to the two branches. The copy contact is the native update's first step.
- **Register.** \(M_{\rm reg}\) is the sphere of radius 1 around \(x_s\), both slices; the source site is
  excluded. At \(t=0\) the register is at the ready value in both branches.
- **Ready region** \(R_0(w)\): the ball of radius \(w\) around \(x_s\), both slices at the ready value.
  Outside it the initial law is the counting law (posit (iv) applied to the complement), handled
  exhaustively or by exact subspace algebra, never sampled. Grid: \(w\in\{0,1,2,3,4\}\) and the all-ready
  carrier.
- **Native read class.** The observer reads finitely many sites ([Main l.20]([B]/papers/Main.md#L20)):
  any function of \(M_{\rm reg}\). The success probability is the Bayes value
  \(p_t=\tfrac12(1+d_{\rm TV}(\mu^{(0)}_{M,t},\mu^{(1)}_{M,t}))\), the best any read in the class
  achieves, so no read is chosen by hand. A larger or moving read region is a supplied ingredient.
- **Grades.** Labels are evaluated at \(\varepsilon_r=1/8\) and repeated at \(1/16\) and \(1/4\) (§6). The
  exact grade \(\varepsilon=0\) is reported.
- **Persistence time** (RECFORM-1's H, provenance): \(\tau_g=\max\{\tau: p_t\ge1-\varepsilon_g\ \forall
  t\in[1,\tau]\}\), and \(\tau_g=0\) if \(p_1<1-\varepsilon_g\). Revivals after a failed tick do not raise
  \(\tau_g\); they are reported separately.
- **Horizons**, in update ticks: \(H_{\rm read}=2\) (the record outlives the copying step and reaches a
  readback); \(H_{\rm cross}=L\); \(H_{\rm long}=4L\). \(T_{\rm rec}\), the exact order of \(\varphi\), is
  computed and reported, and does not enter any horizon.
- **Admitted later operations** \(\mathcal O\). Each is a fixed bijection of the full two-slice state, with
  a stated support and time, defined without reference to \(s\); it acts identically in both branches as a
  map, and its effect may depend on the state.
  - O1 (reopened edge): at time \(t'\in[1,H]\), the copy contact re-fired as a gate: for every
    \(o\in M_{\rm reg}\), \(u_o\mapsto u_o\oplus u_{x_s}\) (mod \(q\): \(u_o\mapsto u_o+u_{x_s}-r\)).
    Support \(\{x_s\}\cup M_{\rm reg}\), current slice. Its inverse subtracts.
  - O2 (neighbouring overwrite): at time \(t'\), the same gate from a second source site \(x_{s'}\) at graph
    distance 3 from \(x_s\) into the sphere of radius 1 around \(x_{s'}\), where \(x_{s'}\) holds an
    independent fair bit \(s'\) written at \(t=0\) inside its own ready ball.
  - O3: the read (its support disjoint from the state, by the read class).
  - O4: no operation.
  An operation addressed to \(M_{\rm reg}\) with a source other than the dynamics can always overwrite
  it; stability is relative to \(\mathcal O\) (NG-2, §1.5).
- **Reversal and loss, separated.** For an operation \(O\) at \(t'\), the reversal set is
  \(\{t\in(t',\tau_g(O4)]:\ p_t(O)<1-\varepsilon\}\): read times within the unperturbed record's lifetime at
  which the perturbed record is absent. Revivals after \(\tau_g(O4)\) are excluded, and so are times at which
  the unperturbed record is already lost (loss, never reversal). The test is applied only to records with
  \(\tau_g(O4)\ge t'+1\), exactly the records for which \((t',\tau_g(O4)]\) is non-empty. On \(R_0(w_0)\), \(u_{x_s}(1)=0\), so O1 at \(t'=1\) is the identity.
- **Preservation predicates**, restated on the carriers (DEU's (P), (I), (E) are provenance, §2.3).
  For a commit time \(t_c\) and read time \(t_r\): (P′) \(p_t\ge1-\varepsilon\) at every step
  \(t\in[t_c,t_r]\); (I′) every operation in \((t_c,t_r)\) other than the read has support disjoint from
  \(M_{\rm reg}\) and from the sites coupled to it in that interval; (E′) \(p_{t_r}\ge1-\varepsilon\).
  The ancilla used by the countercontrols is a copy of \(M_{\rm reg}\) on added sites outside the read class
  that no site reads and that read nothing (\(F=0\), so over \(\mathbb Z/2\) each holds its two-slice content
  and exchanges the slices each tick); it starts at the ready value. CC1′: \(t_c=1\); swap \(M_{\rm reg}\)
  with the ancilla after the step to \(t=2\), and swap back immediately before the read at \(t_r=4\).
  Expected: (P′) fails at \(t=2,3\) (the register holds ready values in both branches, \(p=1/2\)), and (E′)
  holds with \(p_4=p_2\) (the content is held for an even number of ticks, so the slice order is
  restored). CC3′: the same swap at \(t=2\) and no swap back. Expected: (E′) fails at \(t_r=4\).
- **C-PRES-G.** A single predicate: given a readout function \(\rho\) of the state, a commit time
  \(t_c\), a horizon \(H\) and an operation, it fails if, for any admitted initial state,
  \(\rho(\text{state}_t)\ne\rho(\text{state}_{t_c})\) for some \(t\in(t_c,t_c+H]\). On the lattice \(\rho\)
  is the Bayes decision on \(M_{\rm reg}\) and the predicate fails when the fraction of admitted states
  (both branches, each outside configuration weighted equally under the counting law) whose decision
  changes exceeds \(\varepsilon\); on the Arm B construction \(\rho\) is deterministic and the tolerance is 0.
- **Stable to horizon \(H\) at grade \(g\)**: \(\tau_g\ge H\), and C-PRES-G passes for O1 and O2 at every
  \(t'\in[2,H]\).

### 1.4 Four claim strengths, robustness and functional sufficiency

Every candidate and every label states which of these it establishes:

1. **Realizability:** a record-bearing configuration exists whose record persists for the horizon under
   the native dynamics.
2. **Formation:** it arises from other native configurations.
3. **Typicality:** it arises with a stated probability under a stated law.
4. **Necessity:** it, or a functional equivalent, must arise.

**Robustness criterion (designated writer's addition).** A realizability result counts only if the
configuration class is specified independently of the target and the result holds across that whole
class: every outside configuration under the counting law, every carrier in the grid, every \(t'\) for
O1 and O2. A supplied configuration must not encode the answer: the record is always written by the copy
contact from an independent \(s\), and any protecting structure is specified without reference to \(s\),
to \(p_t\) or to the horizons. This unit can reach (1), and (2) only for the copy step from a supplied
ready region. (3) and (4) are out of scope (§7).

**Functional-sufficiency report.** Without changing the objective, every cell also reports the five
observer-witness criteria under consideration by the owner: one configuration (the same ready region)
serves both inputs \(s=0,1\); the two inputs leave records distinguishable at \(\varepsilon_r\); the record
lasts at least \(H_{\rm read}\); only the native update acts; nothing in the configuration depends on
\(s\). Each is a measured boolean, reported beside the label.

### 1.5 What reversibility forbids, permits, and what is still needed

**(a) Forbidden exactly.**
- *Global erasure.* For bijective \(\varphi\) the distance between the two branches' full-state laws is
  constant in \(t\) (#1732, "reversible microscopic evolution preserves distance between initial
  ensembles", [CAP l.63]([B]/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L63);
  no strict relaxation, [Main l.459]([B]/papers/Main.md#L459)). Loss is loss of accessibility to bounded
  reads. In a bijective realization reversibility supplies (C2-structural) retention for every law, so
  the requirement bears on a coarse-grained description ([Main l.76]([B]/papers/Main.md#L76)).
- *NG-0, copying into an unready register (one-time pad).* If the value of a register site that enters
  its copy is uniform and independent of \(s\) and of the rest of the register, the copy \(o\oplus s\)
  leaves that site's value independent of \(s\) at the write tick. A record in the register therefore
  consumes a ready resource. Whether a record later reaches the register through the dynamics is not
  decided by NG-0; it is computed (\(w=0,1\), §3.3). This is the readiness capacity condition of
  [Lane A]([B]/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/A-THEOREM-RESULT.md)
  in its smallest form.
- *NG-2, absolute stability.* For any record there is a bijective operation that removes it from the
  register (\(\varphi^{t}\) composed with a swap of the register's pre-write content back in, composed with
  \(\varphi^{-t}\)). Stability can only hold relative to a class of operations of bounded support and
  duration.
- *Recurrence bound on the register.* On a finite representative the state at \(T_{\rm rec}\) equals the
  state at \(0\), where the register is at the ready value in both branches. Hence \(p_{T_{\rm rec}}=1/2\)
  and \(\tau_g\le T_{\rm rec}-1\) for every register record ([Main l.123]([B]/papers/Main.md#L123); checked
  at \(w=2\) in §8).
- *No intrinsic arrow.* From \(R\varphi R=\varphi^{-1}\), \(R(u,v)=(v,u)\) (re-derived in §8), the backward
  evolution of any initial law \(\mu\) is \(\varphi^{-t}_*\mu=R_*\varphi^t_*R_*\mu\). The backward
  persistence profile of a record written in the current slice therefore equals the forward profile of
  the same record written in the previous slice. Which direction carries the record is fixed by the
  initial (boundary) data, not by the update, consistent with
  [Substratum l.58]([B]/papers/Substratum.md#L58).

**(b) Permitted.**
- *Effective irreversibility for bounded reads and bounded operations:* information spread over more
  sites than an operation touches cannot be erased from the full state, and need not be recoverable
  from a bounded region. The visible factor of a finite bijection has zero asymptotic entropy rate
  ([Structure l.1214]([B]/papers/Structure.md#L1214)), so effective irreversibility is a statement about
  bounded windows.
- *Recurrence times beyond the horizon:* the order of the exact linear rule depends on the arithmetic of
  \(L\) ([SM l.296]([B]/papers/SM.md#L296); §8).
- *Redundancy:* the copy contact writes \(2d\) copies at once (§1.2). The corpus has no
  quantum-Darwinism result; redundancy is treated as a classical repetition structure.
- *Erosion with a slow coarse-grained bath:* (C2-slow) implies (C2-structural) under uniform erosion, and
  a fast uniformly erasing bath suppresses readback exponentially ([Main l.167]([B]/papers/Main.md#L167));
  fast dynamics with conserved routing also retains records ([Main l.76]([B]/papers/Main.md#L76)).
- *Persistent coherent structures:* rule Q carries a W2 defect glider of period 6 and shift 2
  ([UNIV-2 l.91]([B]/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L91)).

**(c) Still needed.** A mechanism that keeps the register record readable for the horizon against
\(\mathcal O\), beyond what a static ready buffer with the same resource gives, with its supplied
ingredients counted; the native source of the ready region (native preparation lane); and, for
downstream use, formation, typicality and possibly necessity (§4).

## 2. Corpus survey (§A.19)

### 2.1 Searched

`papers/*.md`, `book/ch*.md`, `verification/programmes/oi-qm/reconstruction/` and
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
| Finite reading sets and the cone, [Main l.20]([B]/papers/Main.md#L20) | Native read class; C-CONE | paper |
| Exact linear rule, invariants and order, [SM l.296]([B]/papers/SM.md#L296) | Conserved quadratic forms; order below the largest shell | paper |
| Rounded rule, [SM l.294]([B]/papers/SM.md#L294) | Carrier N-RND | paper |
| (C2) two forms; fast-bath lemma, [Main l.76]([B]/papers/Main.md#L76), [l.167]([B]/papers/Main.md#L167) | Retention is global; erosion bound for the coarse-grained channel | paper |
| Persistent record as observer-domain selection, [Main l.34]([B]/papers/Main.md#L34) | "a momentary registering with no persistent record [...] fails C2"; a structural commitment | paper |
| Recurrence step and kernel, [Main l.123]([B]/papers/Main.md#L123), `iterate_return_at_order` in `OIBridge/RootedRecurrenceBridge.lean` | Exact return on a finite representative | kernel + paper |
| Zero entropy rate of the visible factor, [Structure l.1214]([B]/papers/Structure.md#L1214) | Effective irreversibility is windowed | paper |
| No strict relaxation, [Main l.459]([B]/papers/Main.md#L459); distance preservation, #1732 | Forbidden list (a) | paper, reviewed |
| Arrow of time from boundary conditions, [Substratum l.58]([B]/papers/Substratum.md#L58) | No substrate arrow | paper |
| Readiness capacity, [Lane A]([B]/verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/A-THEOREM-RESULT.md) | Ready resource accounting; NG-0 | paper, reviewed |
| Operational read bound, [H-OBS l.15]([B]/verification/programmes/oi-qm/reconstruction/hobs-preservation-914-20261201/SYNTHESIS.md#L15) | Bayes read value \(p_t\) | paper, reviewed |
| W2 glider, [UNIV-2 l.91]([B]/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L91) | Candidate K3-b | exact computation |

On this branch, not on `main`: the #1736 Arm B witness and `probsel.py` ([RESULT.md](RESULT.md)), used as
the failing case of C-PRES-G. They land with this record or not at all.

### 2.3 Provenance only (off `main`)

Each is classified under §A.42 item 8 as provenance: no claim of this plan uses its content as support,
and what the plan uses is restated operationally (§1.3) or re-derived (§8).

- **DEU** (#1733): the (P)/(I)/(E) predicates and countercontrols CC1, CC3. Restated as (P′), (I′),
  (E′), CC1′ and CC3′ on the carriers of this plan. Its matched-setting amendment derives that, in its
  class, the final counters and the drive ledger's switching work record the marker reference; in a
  reversible model the information stays in some register. Not used as a premise.
- **H-Bell H-SDC** (#1734): its D gate failed because the background sum \(6\cdot2^{15}\) is divisible by
  3 and the floor absorbed unit changes. This is the absorption hazard handled by P-ABS.
- **RECFORM-1** (#1662): the persistence-time definition; the mirrored write C5, re-derived in §8 as
  \(R\varphi R=\varphi^{-1}\).

### 2.4 Not found

No record on `main` or on the read branches computes the persistence time of a natively copied record in
a register separate from its source under the native update, or compares a protecting structure with a
static buffer of the same resource.

## 3. Construction, plan-time values and candidates

### 3.1 Carriers (fixed now)

- **N-LIN.** The exact linear rule of [Main l.298]([B]/papers/Main.md#L298) over \(\mathbb Z/2\) on tori
  \(d=2\), \(L\in\{8,11,12,16\}\) and \(d=3\), \(L\in\{4,5,6,8\}\); ready value 0.
  **Lemma L-LIN** (exact algebra, to be written out and checked at CK-0). By linearity the branch
  difference at time \(t\) is \(c_t=\varphi^t(\Delta)\), independent of the background. With the outside
  under the counting law, the register marginals are cosets of one subspace \(V_t\) (the span of the free
  coordinates' images on \(M_{\rm reg}\)). Hence \(p_t\in\{1/2,1\}\), and \(p_t=1\) iff
  \(c_t|_{M}\notin V_t\). Two consequences, for the register read only: (i) a supplied initial law that
  fixes some coordinates and leaves the rest under the counting law acts only through which coordinates
  are fixed, so for the register read on N-LIN such a structure is equivalent to a ready set; (ii) an
  operation that adds a fixed pattern (independent of the state) leaves every \(p_t\) unchanged. L-LIN
  says nothing about a different read region, a supplied law that is not uniform on a coset, or a
  state-dependent operation (O1, O2); those are computed.
- **N-RND.** The rounded rule \(x(t+1)=\lfloor(\sum_{\rm nn}x(t)+1)/k\rfloor-x(t-1)\bmod q\) on the
  representatives \(0,\dots,q-1\) ([SM l.294]([B]/papers/SM.md#L294)), \(d=1\), \(k=2\), \(q=3\),
  \(L\in\{7,8,9,10\}\), exhaustive over the outside configurations.
- **N-Q.** Rule Q (\(q=2^{16}\), \(d=3\), background \(c=2^{15}\)) on the rectangular torus
  \(160\times7\times7\), with UNIV-2's straight line along the first axis at transverse position
  \((0,0)\) carrying the W2 background `ring_background(phi, off, L=160)` of
  [`univ2_checks.py`]([B]/verification/programmes/oi-qm/reconstruction/univ-2-20261120/checks/univ2_checks.py)
  (pattern \(P=(-1,-1,1,1)\) in UNIV-2's integer form, value \(c+y\) in Q) and every off-line site at \(c\).
  The six neighbours' background parts sum to \(6c\equiv0\bmod3\), and an off-line site with one line
  neighbour receives \(\lfloor(\pm1+1)/3\rfloor=0\), so the line evolves by UNIV-2's `ring_step`
  while nothing else is disturbed. \(H_{\rm long}=4\cdot160=640\). A run is valid while every value
  differing from \(c\) lies at transverse distance at most 2 from the line (the torus wraps at 3);
  the first violation stops the cell L6 (UNIV-2's box-margin rule). The carrier and UNIV-2's functions
  are reused; the source site and the operations of \(\mathcal O\) are additions.

**P-ABS (absorption rule).** For N-RND and N-Q, the ready value \(r\) is the carrier's background (0 for
N-RND, \(c=2^{15}\) for N-Q) and the copy amplitude \(a\) is the smallest value for which the copy
contact changes every neighbour's next value at that background. N-RND (\(d=1\), \(k=2\), \(q=3\)): \(a=1\).
N-Q (\(k=3\), six neighbours at \(c\)): \(6c\equiv0\bmod3\), so \(\lfloor(6c+1+a)/3\rfloor=2c+\lfloor(1+a)/3\rfloor\),
\(a=1\) is absorbed and \(a=2\) is admitted (§8). The same arithmetic gives \((r,a)=(0,2)\) at \(d=3\), \(k=3\)
with background 0.

### 3.2 Exact sizes of the plan-time computation

The plan-time values below were computed with
[`recstab_plantime.py`](recstab_plantime.py) (standard library, integers and `fractions.Fraction`), run
from this directory as `python3 recstab_plantime.py`; stdout SHA-256
`371665032efaf8378312505e461da2ba60d25bc62be0eaf965bd9a6ee661ce40`, two runs byte-identical, about 30 s.
The script's first block re-derives the reviewer's figures for the read region of revision r1 (which
included the source); it is a cross-check only and enters no table. They reproduce the independent reviewer's figures where the definitions coincide. They are
plan-time measurements that fix what remains open; they are not verdicts, which print only at execution
over green controls.

### 3.3 Plan-time values and what they settle

| Quantity | Value |
| --- | --- |
| \(T_{\rm rec}\), N-LIN | \(d=2\): 8, 2046, 24, 16 (\(L=8,11,12,16\)); \(d=3\): 4, 30, 12, 8 (\(L=4,5,6,8\)) |
| Register, all-ready carrier: first \(t\) with \(c_t|_M=0\) (\(t_0\)) | \(d=2\): 7, 21, 11, 15; \(d=3\): 3, 9, 5, 7 |
| Register, N-LIN, \(\tau\) (exact = robust, L-LIN) at \(w=0,1\) | 0 on every carrier |
| Register, N-LIN, \(\tau\) at \(w=2,3\) | 2 on every carrier |
| Register, N-LIN, \(\tau\) at \(w=4\) | \(d=2\): 6, 4, 4, 4; \(d=3\): 2, 8, 4, 6 |
| Register, N-LIN, first revival after loss, \(w=2\) | \(d=2\): 9, none \(\le44\), 25, 17; \(d=3\): 5, 16, 13, 9 |
| Register, \(p_{T_{\rm rec}}\) at \(w=2\) | 1/2 on every carrier with \(T_{\rm rec}\le200\) |
| Radius-2 Bayes read (source excluded) vs register, N-LIN, \(w=2,3,4\) | equal \(\tau\) on every grid carrier; \(p_t\) differs only after loss (first differing ticks \(\ge6\)) |
| O1 reversal sets, N-LIN, \(w=2\), \(t'=1..8\) (\(d=2\), \(L=8\); \(d=3\), \(L=5\)) | unrestricted: non-empty at \(t'=3\) (\(\{9,17,25\}\), \(d=2\)) and at \(t'=2,3,6,7,8\) (\(\{16\}\), \(d=3\)), all after loss; restricted to \(t\le\tau(O4)=2\): empty at \(t'=1\) (O1 is the identity there), and not applicable for \(t'\ge2\) (\(\tau(O4)<t'+1\)) |
| Directed-register mutant (\(F_{x_s}=0\), register reads only \(x_s\), source in both slices), \(d=2\) | \(t_0=4\) at \(L=8,11,12\); O1 restricted reversal set at \(L=8\) (\(\tau(O4)=3\)): empty at \(t'=1\), \(\{3\}\) at \(t'=2\), not applicable for \(t'\ge3\) |
| C-DIST merging mutant (source's current slice set ready before the first step), \(d=2\), \(L=4,8\) | full-state difference on 1 site at \(t=0\) before the reset, on 0 sites after it (native: 1 throughout); distance 1 to 0 |
| N-RND two-site mover (previous slice 1 at \(i\), current slice 1 at \(i+1\)), all-ready ring \(L=12\) | translates by \(+1\) per tick, support 1 in the current slice, \(t=1..6\); \(k\in\{1,2,3\}\) copies at spacing 3 translate intact for 8 ticks (spacing 2 does not) |
| Register, N-RND, \(\tau\) at \(\varepsilon=0,1/16,1/8,1/4\) | \(L=7\), \(w=1\): (0,0,0,4); \(w=2\): (2,4,4,4) at \(L=7,8,9,10\); \(w=3\): (2,2,2,2), (2,2,2,4), (2,4,4,4), (2,4,4,4) at \(L=7,8,9,10\) |

What these settle, for the native class (native update, R0 at \(w_0=2\), register read):

- **No native cell reaches \(H_{\rm long}\).** For every \(w\), \(V_t\supseteq\{0\}\) gives \(\tau\le t_0-1\), and
  \(t_0-1<4L\) on every N-LIN carrier; the all-ready carrier attains \(t_0-1\). On N-RND, \(\tau\le4<4L\) at
  \(w_0\). STABLE-NATIVE is excluded on the grid by these exact values. On N-LIN, a supplied initial law of
  the L-LIN (i) kind with the register read is excluded as well; other supplied structures on N-LIN are
  not covered by L-LIN and are not in the closed candidate list.
- **Every native cell at \(w_0\) meets \(H_{\rm read}\)**: \(\tau=2\) (N-LIN), \(\tau=2\) exact and \(4\) robust
  (N-RND). Copy and retention to a readback are realized (strength (1); (2) for the copy step given R0).
- **Recurrence (K1) protects nothing on this grid.** \(T_{\rm rec}\le4L\) on six of eight N-LIN carriers,
  where \(\tau\le T_{\rm rec}-1\) applies; revivals occur well before recurrence (for example at \(t=16\)
  with \(T_{\rm rec}=30\), \(d=3\), \(L=5\)), and revival times depend on \(w\).

What remains open, and what the execution still discriminates:

- whether \(t_0(L,d)\) follows the closed form suggested by the eight values, \(t_0=L-1\) for even \(L\) and
  \(2L-1\) for odd \(L\) (K5), and whether a class-wide proof exists;
- C-PRES-G for O1 and O2 on the realized records;
- whether any nonlinear structure (N-RND flux, N-Q glider) gives a lifetime above the static buffer of
  the same resource (K3), which is the only route left to STABLE-WITH-SUPPLIED-INPUT;
- K2 on N-RND (on N-LIN the radius-2 Bayes read, which bounds any read of that region including the
  majority read, gives the register's \(\tau\) on every grid carrier);
- whether O1 and O2 reverse any record with \(\tau\ge t'+1\) at \(t'\ge2\): on N-LIN at \(w_0\) the test is not
  applicable (\(\tau=2\)), so K4 runs on the records with longer lifetimes (N-LIN \(w=4\), N-RND robust
  \(\tau=4\), and any K3 record).

### 3.4 Candidates (closed list)

Each is stated by its physical property first (§A.29, "Introduce, then challenge"). "Native" means the
update, the copy contact, the counting law outside \(R_0\), and the register read. "Supplied" means anything
else. \(R_0(w_0)\), required by NG-0, is precondition R0 and is not counted as supplied; any ready resource
beyond it is supplied and is matched by the static-buffer control SB (§5.1).

**K1. Recurrence-time protection.**
- *Property.* Loss and reversal are confined to recurrence scales: no record lost before \(T_{\rm rec}\)
  returns locally before \(T_{\rm rec}\).
- *Native / supplied.* Native: bijectivity and finite order. Supplied: the finite representative (finite
  scope, [Main l.740]([B]/papers/Main.md#L740)). No premise added.
- *Hypothesis H-K1, falsifiable.* On carriers with \(T_{\rm rec}>4L\), \(p_t=1/2\) for every
  \(t\in(\tau+1,4L]\).
- *Plan-time status.* H-K1 is false at \(d=3\), \(L=5\) (revival at 16, \(w=2\); at 5, \(w=3\)) and holds at
  \(d=2\), \(L=11\) for \(w\le4\). Its countercontrol is that refuting carrier. K1 protects nothing on
  this class for a reason independent of revivals: the loss bound \(\tau\le t_0-1<4L\) (K5's proved part)
  holds on every grid carrier, including \(d=2\), \(L=11\), where \(T_{\rm rec}=2046\); a long recurrence
  time does not lengthen the record's lifetime. Execution re-derives the two carriers' series and adds
  nothing else.
- *Controls.* C-REV, C-DIST, C-ARROW, C-REC.
- *Prediction beyond Arm B.* None remains after the plan-time refutation.

**K2. Redundancy and majority encoding.**
- *Property.* The copy writes \(s\) into \(2d\) sites; a record held in disjoint fragments survives
  disturbances reaching some of them.
- *Native cell.* The bare construction: the \(2d\) register sites are the fragments, read jointly
  (plan-time \(\tau\) above). A majority read over fragments beyond radius 1 is supplied and runs only as an
  ablation, matched by SB.
- *Controls.* C-REV, C-DIST, C-PRES-G (O1, O2), (P′)/(I′) for O3.
- *Plan-time value.* On N-LIN the radius-2 Bayes read (source excluded) has the register's \(\tau\) on every
  grid carrier at \(w=2,3,4\) (§3.3). The Bayes value bounds every read of the same region, so the
  majority read gains nothing in \(\tau\) on N-LIN. K2 executes on N-RND only.
- *Prediction beyond Arm B.* On N-RND, a gain of the radius-2 read over the register exists only if the
  fragments' noise invasions are not simultaneous. The measured gain in \(\tau\) at \(\varepsilon_r\) is
  reported for the Bayes and the majority read, with SB beside it.
- *Scope.* Strength (1).

**K3. Dynamically maintained nonequilibrium structure.** Runs on the nonlinear carriers only. On N-LIN a
supplied initial law of the L-LIN (i) kind is a ready set and its lifetime is bounded by the all-ready
value \(t_0-1\); other supplied structures on N-LIN are outside this plan's list.
- *K3-a, stock-fed region (N-RND).* Property: a ready stock adjacent to the register supplies quiet
  material carried toward the register by a moving pattern, so that the register stays quiet longer than
  a static buffer of the same size. Geometry: ring of length \(L=9+W_s\), \(R_0(w_0)\) (five sites)
  around \(x_s\), a stock segment of \(W_s=3k\) sites, \(k\in\{1,2,3\}\), immediately to the left of
  \(R_0\), and four counting-law sites (both slices, \(3^8\) outside states per branch) closing the ring.
  The update is \(R\)-symmetric and has no preferred direction, so the flux direction is fixed by the
  stock's initial two-slice data: with the stock's sites numbered \(0,\dots,W_s-1\) from the left, the
  stock holds \(k\) copies of the two-site mover, previous slice 1 at sites \(3m\) and current slice 1 at
  sites \(3m+1\), \(m=0,\dots,k-1\), every other stock value at 0. On the all-ready ring this pattern
  translates by \(+1\) per tick, toward \(x_s\), intact (§3.3); the pattern, and so the flux, grows with
  \(W_s\). Ablation and SB coincide: the same \(L\) with every stock value at 0, a static ready segment on the
  same sites holding at least as many ready site-slices as the stock. A further reference cell is \(W_s=0\) at \(L=9\).
  *Hypothesis H-K3a.* \(\tau>\tau_{\rm SB}\) at every \(W_s\), and \(\tau\) strictly increasing in \(W_s\).
- *K3-b, glider record (N-Q).* Property: a coherent moving structure carries the record through a quiet
  medium. K3-b runs in a deterministic background: every off-line site is at \(c\), there is no
  counting-law disorder, each branch is one state, and \(\tau\) is the last tick up to which the branch
  difference stays on the read path without interruption from \(t=1\) (\(p_t\in\{1/2,1\}\)). Its robustness
  claim covers the enumerated phases and launch positions only, without disorder. The source site \(x_s\), holding \(c+2s\) (P-ABS), is placed adjacent to the W2 line so that the
  native update reads it into the glider as the glider passes; no value is set inside the glider. The
  record is the branch difference of the glider's support; the read region follows the glider at its
  measured velocity (supplied path). Class: \(x_s\) at line position 80, transverse position \((1,0)\);
  every background phase \(\varphi\in\{0,1,2,3\}\) of `ring_background(phi, off, L=160)` with `off=0`,
  and, for each phase, every line position \(k\in[60,79]\) whose pair \((k,k+1)\) holds \((+1,+1)\) and
  whose flip to \((-1,-1)\) passes UNIV-2's `glider` test with direction \(+1\) and \((p,s)=(6,2)\). Each
  member is enumerated; the members excluded by the glider test are counted and printed. Ablation: no
  line (the countercontrol of §5.2). SB control for N-Q: the line-free carrier with the source alone (every
  site other than \(x_s\) at \(c\)), read on the same moving path; for K3-b SB and the ablation coincide.
  \(\tau_{\rm SB}\) is not computed at plan time.
- *Native / supplied.* Supplied: the stock and its pattern (K3-a); the W2 background, the line and the read
  path (K3-b).
- *New premise?* None. A sustained exchange with an external low-entropy stock would be a new hypothesis;
  it is listed as H-STOCK in §7 for the owner and is not part of this plan's execution.
- *Controls.* C-REV and C-PERM on the global map, C-DIST, C-PRES-G, SB, and #1736's C-PRES framing.
- *Prediction beyond Arm B.* K3-a: H-K3a. K3-b: \(\tau\) equals the glider's quiet path length on every
  member of the class.
- *Scope.* At best STABLE-WITH-SUPPLIED-INPUT, strength (1).

**K4. Dilution with native coarse-graining.**
- *Property.* A trace that has spread beyond the support of a bounded later operation cannot be removed
  from the register by that operation while the unperturbed record is present.
- *Native.* Throughout; no premise added. By L-LIN (ii) only state-dependent operations can act, so O1 and
  O2 are the test operations.
- *Hypothesis H-K4.* For O1 and O2 at every \(t'\ge2\), the restricted reversal set (§1.3) is empty on every
  record with \(\tau_g(O4)\ge t'+1\). On N-LIN at \(w_0\) no record qualifies for \(t'\ge2\) (\(\tau=2\), §3.3), so
  the native values there are not evidence either way; K4 runs on N-LIN at \(w=4\) (\(\tau\) = 6, 4, 4, 4 at
  \(d=2\) and 2, 8, 4, 6 at \(d=3\); the \(d=3\), \(L=4\) record, \(\tau=2\), does not qualify for \(t'\ge2\)), on
  N-RND at \(w_0\) at the robust grades (\(\tau=4\)), and on every K3 record.
- *Countercontrol.* A directed-register mutant of posit (xiii)'s second-order form: the register sites read
  only \(x_s\) (\(F_o=u_{x_s}\)), \(x_s\) reads nothing (\(F_{x_s}=0\)) and holds \(s\) in both slices, and the
  bulk reads the register as in N-LIN. Plan time (§3.3, \(d=2\), \(L=8\), \(w_0\)): \(\tau(O4)=3\), so
  \(t'=2\) qualifies (\(3\ge t'+1\)), and O1 there gives the restricted reversal set \(\{3\}\). CK-1 must reproduce a non-empty restricted reversal
  set there; otherwise K4 is INCONCLUSIVE.
- *Controls.* C-PRES-G (O1, O2), C-CONE, C-DIST.
- *Prediction beyond Arm B.* H-K4 on the qualifying records. This states as a dynamical criterion what
  H-BACK violated: the Arm B reversal acted on an undiluted local threshold.
- *Scope.* Strength (1).

**K5. Linear-rule obstruction.**
- *Property.* In a linear reversible medium a difference propagates by superposition and leaves no
  imprint once it has passed.
- *Class.* N-LIN, register read, all \(w\) including the all-ready carrier.
- *Proved part (plan time).* \(\tau\le t_0(L,d)-1\) for every \(w\) (from \(V_t\supseteq\{0\}\)); with the
  computed \(t_0\), BOUNDED on every grid carrier.
- *Falsifiable part.* Conjecture C-K5: \(t_0=L-1\) for even \(L\) and \(t_0=2L-1\) for odd \(L\), at \(d=2,3\).
  Hold-out carriers fixed now: \(d=2\), \(L\in\{9,10,13,14\}\); \(d=3\), \(L=7\). Their values are not computed
  before this plan is accepted. It fails if any hold-out value differs. A paper proof is attempted only if
  all hold-outs agree.
- *Countercontrol.* The directed-register mutant of K4: \(t_0=4\) at \(d=2\), \(L=8,11,12\) (§3.3), against the
  closed-form values 7, 21, 11. The C-K5 comparison routine must report failure on it.
- *Controls.* C-REV, C-DIST, C-CONE; L-LIN checked against exhaustive enumeration on \(d=2\), \(L=3\),
  \(w=1\) (\(2^8\) outside states per branch) and \(d=2\), \(L=4\), \(w=2\) (\(2^6\)).
- *Prediction.* C-K5 itself, on the hold-outs.

## 4. Downstream use (pointer only, no claims)

- **Probability selection.** Arm B failed because H-BACK reverses a capture on a reopened edge. That is a
  property of H-BACK, not of reversibility: NG-2 says only that some operation can remove any record, and
  the plan-time values exhibit native register records that persist past the copying step. An exhibited
  persistent record with its lifetime (strength (1)) answers whether a committed outcome can stay fixed
  under native dynamics and admitted later operations for the duration a preservation control needs; for
  #1736's slot that duration is the remaining ticks of a slot. It does not supply the event law.
  Selecting a law over repeated captures needs the capture to be written by a native contact (strength (2))
  and the frequencies of ready configurations under a stated law (strength (3)); the #1736 result locates
  its first unsupported link at native preparation (L0).
- **C2 and observer selection.** Main treats a persistent record as part of the observer-admitting domain
  ([Main l.34]([B]/papers/Main.md#L34)), a commitment. Deriving it would need necessity (4).
- **Detection–erasure and H-Bell.** A K3 positive would give the held latch and the persistent local
  detection those units list as source obligations a realizability witness, not a source.

## 5. Decisive checks, cheapest first

Script `recstab.py` (standard library, integers and `fractions.Fraction`), written at execution; it
imports `recstab_plantime.py`'s functions for the re-derived plan-time cells and `probsel.py` unmodified
for the Arm B case. Each checkpoint commits its output before the next runs. Runtime cap per checkpoint:
10 minutes locally; beyond that the unit stops and publishes a CI plan (§A.40). The largest exhaustive
spaces are \(3^{10}\) outside states per branch (the N-RND register cells at \(L=10\), \(w=2\)), \(3^8\) for
K3-a and \(2^{8}\) for the L-LIN validation; the plan-time script, whose largest N-RND space is \(3^{10}\),
ran in about 30 s.

### 5.1 Controls (CK-1, before any candidate cell)

| ID | Required behaviour | Mutant on which it must fail |
| --- | --- | --- |
| C-REV | Every step and every operation of \(\mathcal O\) bijective on the full two-slice state (with the stock in K3-a), exhaustive on the smallest carrier of each family | a reset mutant: one site set to the ready value each tick |
| C-DIST | Full-state branch distance constant in \(t\) | the merging mutant: the source's current slice set to the ready value before the first step, so the branches coincide; the distance is read at \(t=0\) before the reset and after it (plan time, \(d=2\), \(L=4,8\): 1 to 0) |
| C-ARROW | \(R\varphi R=\varphi^{-1}\) on every state of the smallest carrier | \(x(t+1)=Ax(t)-Bx(t-1)\) with \(B=2I\) over \(\mathbb Z/3\), bijective with \(R\varphi R\ne\varphi^{-1}\) (§8: fails on 100 of 100 random states) |
| C-REC | \(T_{\rm rec}\) by two methods (impulse return in both slices using translation invariance; return of every basis vector on the smallest carrier) agree | — (agreement is the control) |
| C-CONE | No dependence beyond graph distance \(t\) after \(t\) steps | a mutant adding a next-nearest coupling |
| L-LIN | Coset criterion equals exhaustive Bayes values on the two validation carriers | a background law not uniform on a subspace (one outside site fixed to 1 with probability 3/4): the criterion's precondition flag must refuse it |
| P-ABS | The copy changes every neighbour's next value; absorbed fraction reported | \((r,a)=(0,1)\) at \(d=3\), \(k=3\), and \(a=1\) at \(c=2^{15}\): both absorbed |
| SB | Static ready ball with the resource of each supplied cell; its \(\tau\) printed beside the cell | — (reference cell) |
| C-PRES-G | Predicate of §1.3 | the Arm B witness, see below |
| P′/E′ | (P′) stepwise and (E′) at the read, for O3 | CC1′: (E′) holds, (P′) fails; CC3′: (E′) fails |
| GC | Label generator calibration: one synthetic measurement tuple per label L1–L6, and one meeting none of L1–L5, each must output its label | any label not produced |

**C-PRES-G on Arm B.** The construction is #1736 Arm B at setting S6, \(h=(0,0,0)\), run by `probsel.py`
unmodified. Importing it commits its targets (`targets_committed` set at module level); `recstab.py`
asserts that flag before the first call and calls only `slot`. The occupancy at each tick is rebuilt
from the pulse log `slot` returns (capture moves the token into the port's store, reverse returns it). The operation is O4: no operation is added; the reopened-edge firing belongs to H-BACK's own
dynamics within the slot. The readout \(\rho\) is the store occupancy (which port holds the token). The
commit time is the tick at which the capture occurs (tick 1). The horizon is the rest of the slot (ticks
2–4). The same predicate function evaluates this case and the lattice cells. Expected: failure, since the
capture at port 0 at tick 1 is reversed at tick 2 (RESULT.md, CK-1). If the predicate does not report
failure, every C-PRES-G verdict is void.

A failed control voids every verdict of the cells it governs.

### 5.2 Candidate checks and their labels

| Order | Check | Failure condition | Label on failure | Countercontrol |
| --- | --- | --- | --- | --- |
| 1 | K1: re-derive \(d=2\), \(L=11\) and \(d=3\), \(L=5\) series | H-K1 violated on either | L5 (BOUNDED, recurrence bound and plan-time values) | \(d=3\), \(L=5\) (plan-time revival at 16) |
| 2 | K5: C-K5 on the hold-outs | a hold-out \(t_0\) differs from the closed form | L5 on the grid; class-wide L6 | the directed-register mutant (\(t_0=4\)) |
| 3 | K4: restricted reversal sets for O1 and O2, \(t'\in[2,4L]\), on the qualifying records (N-LIN \(w=4\), N-RND \(w_0\), K3) | a non-empty restricted reversal set | the cell's lifetime label with C-PRES-G failed: L6 if \(\tau\ge H_{\rm read}\) is otherwise met, never L3/L4 | the directed-register mutant (\(\{3\}\) at \(t'=2\)) |
| 4 | K2 on N-RND: radius-2 Bayes and majority reads vs the register and SB | gain over SB zero or negative | L5/L6 by the lifetime rule; the ablation shows the supplied read is not load-bearing | the bare register at \(w=1\) (\(\tau=0\)) |
| 5 | K3-a on N-RND, \(W_s\in\{3,6,9\}\), with SB and \(W_s=0\) | H-K3a fails, or C-REV fails with stock and sink | L5 if a bound is proved, else L6 | the SB cell (stock values at 0) |
| 6 | K3-b on N-Q over the enumerated class | glider record lost or changed before \(H\) on some class member, or O2 at distance 3 changes it | L5/L6 by the lifetime rule | the W2 background with the line removed |

**Execution list.** Only these run: CK-0; the controls of §5.1 at CK-1; the six checks above, with K1
re-deriving two series and K2 restricted to N-RND. The other plan-time values of §3.3 are re-derived once
at CK-0 through the stdout hash and are not recomputed per cell.

Every favourable cell receives the §A.31 skeptical pass: it is re-derived by a second method (exhaustive
enumeration on the smallest carrier, or a paper derivation) before its label prints.

### 5.3 Invariant → checkpoint (§A.41)

| Invariant asserted | Checkpoint |
| --- | --- |
| Update and every operation bijective on the full state | C-REV at CK-1 |
| No global erasure in any cell | C-DIST at CK-1, repeated per cell |
| Record written only by the native copy contact from an independent \(s\) into a register excluding the source | CK-0 assertion in the write and read routines; GC |
| Read not chosen by hand (Bayes value) | CK-0: \(p_t\) computed from the two marginals only |
| Configuration class fixed before cells (R0, \(w\) grid, carriers, \(\mathcal O\), horizons, \((r,a)\), K3 classes) | CK-0 prints the class; hash of this plan checked |
| Plan-time values reproduced | CK-0 reruns `recstab_plantime.py` and compares the stdout hash |
| No floating point in any verdict | CK-0 type assertion |
| Labels from the §6 rule on measured booleans at fixed \(\varepsilon\) | GC at CK-1; verdict printer reads only booleans |
| Absorption hazard checked | P-ABS at CK-1 |
| Revivals excluded from \(\tau_g\) | CK-0 unit test on a synthetic \(p_t\) series with a revival |
| Supplied resource matched | SB printed beside every supplied cell |
| Reversal set restricted to \((t',\tau_g(O4)]\) and applied only when \(\tau_g(O4)\ge t'+1\) | CK-0 unit test on synthetic series (one qualifying, one not); the directed-register mutant at CK-1 |
| `probsel.py` unmodified and its targets committed before the first call | CK-1: blob hash of `probsel.py` compared with this branch's; `targets_committed` asserted |
| C-K5 hold-outs not computed before acceptance | CK-0 prints the hold-out list from this plan; no hold-out value appears in any earlier commit |

## 6. Outcome classification (preregistered rule)

Per candidate and carrier family. Each condition is evaluated at one grade, \(\varepsilon_r=1/8\); the
whole rule is then re-evaluated at \(1/16\) and \(1/4\). The reported label is the \(\varepsilon_r\) label if
the three agree, and L6 otherwise. Within one grade the conditions of L2–L5 are mutually exclusive (L2
needs \(\tau<H_{\rm read}\), L5 needs \(\tau\ge H_{\rm read}\) and a bound below \(H_{\rm long}\), L3 and L4 need
\(\tau\ge H_{\rm long}\) and differ by the supplied set); L1 is decided by the controls alone, before
grades; L6 holds exactly when none of L1–L5 does.

| No. | Label | Condition | Claim strength | First unsupported link |
| --- | --- | --- | --- | --- |
| L1 | VOID | A governing control failed, or the measured data meet two of L2–L5 (inconsistency) | none | the failed control |
| L2 | OBSTRUCTED (class) | A proof (exact algebra or paper, checked by exhaustive enumeration on the smallest carrier) shows \(\tau<H_{\rm read}\) for every construction in the stated class | a negative for the class | the class boundary |
| L3 | STABLE-NATIVE (scoped) | No supplied ingredient beyond R0; \(\tau\ge H_{\rm long}\) on every grid carrier; C-PRES-G passes for O1, O2 | (1) across the class; (2) for the copy step given R0 | native source of R0 |
| L4 | STABLE-WITH-SUPPLIED-INPUT | Declared supplied ingredient; \(\tau\ge H_{\rm long}\) on every class member; \(\tau\) above SB; ablation lowers \(\tau\) below \(H_{\rm long}\); C-PRES-G passes | (1) given the ingredient | the supplied ingredient |
| L5 | BOUNDED | \(\tau\ge H_{\rm read}\) on every grid carrier; a proved bound \(\tau\le B\) for the class with \(B<H_{\rm long}\) on some grid carrier | (1) up to \(B\), and a lifetime bound | the mechanism that would exceed \(B\) |
| L6 | INCONCLUSIVE | none of L1–L5 | none | the undecided step |

Every label is printed with: the gain \(\tau-\tau_{\rm SB}\) for supplied cells; the C-PRES-G outcome; the
functional-sufficiency booleans (§1.4); and the plan-time values it re-derives.

**Reachability of L2.** Every native cell at \(w_0\) meets \(H_{\rm read}\) (§3.3). For K1, K2, K4 and K5 the class contains such a cell, so L2 cannot hold for them; for K3 it would need a
class-wide proof, which this plan does not attempt. In this execution L2 is reached only by GC's
synthetic tuple; it stays in the rule so that the rule is complete.

**Expected readings from plan-time values, stated so that they cannot be mistaken for open results.** On
N-LIN the native cells meet the L5 condition (bound \(t_0-1<4L\), proved per carrier). On N-RND the native
cells have \(\tau=4<4L\) at \(\varepsilon_r\) but no class-wide bound is proved, so they read L6 unless a bound
is proved. K1 reads L5. These are not verdicts until execution re-derives them over green controls.

## 7. Scope, stops and what is not decided

- **Scope.** N-LIN, N-RND and N-Q as fixed in §3.1; the copy contact; R0 with counting-law outside on N-LIN and
  N-RND, and the deterministic background of §3.1 on N-Q; the register read (the moving read path on N-Q); \(\mathcal O\) as listed. Negatives hold only for the stated class.
- **Not decided.** Typicality (3) and necessity (4); native preparation of R0 or of any stock; the
  probability law; any physical realization. No conditional result is presented as physically
  established.
- **Open hypothesis for the owner, listed now and not executed.** H-STOCK: a sustained reversible exchange
  of a region's boundary with an external low-entropy stock, the analogue of H-RENEW. Physical property,
  stated first: a gradient between a ready reservoir and a sink drives a flux through the record region.
  It would enter only by owner decision as a provisional named hypothesis, judged under §A.29.
- **Stops.** A provenance anomaly (§A.26); a control failure (the governed cells are L1, the rest
  continue); a runtime cap; any case \(\mathcal O\) or the class does not determine, which stops that cell
  L6 with no rule chosen to fill it.
- **Review and approvals.** One independent non-author review of this file at its exact SHA-256; owner
  approval to execute; one independent result review; preservation or merge each by its own owner
  decision.

### Open questions for the owner

- **Q-1.** Accountable Issue: #1059 through #1736, or a dedicated record-stability Issue.
- **Q-2.** Which downstream claims need more than realizability (1)? From the corpus: a preservation
  control such as C-PRES needs (1) for the configuration the capture actually writes, over the slot's
  remaining ticks; physical probability selection needs (2) and (3) (the #1736 result stops at native
  preparation L0; posit (iv) is the typicality postulate, [Main l.740]([B]/papers/Main.md#L740));
  deriving persistence as part of the observer domain needs (4), which Main holds as a commitment
  ([Main l.34]([B]/papers/Main.md#L34)). The owner's confirmation is asked for the last two.
- **Q-3.** Whether the objective moves to functional sufficiency (§1.4). The plan reports those criteria
  now; with the plan-time values, every native cell at \(w_0\) meets them at \(H_{\rm read}\).

## 8. Self-check against the plan-review checklist

Cheap arithmetic, run with throwaway scripts unless marked as `recstab_plantime.py`:

- **Copy contact** (§1.2): at \(d=1,2,3\), \(L=6\), on a ready background one step writes \(s\) into all \(2d\)
  neighbours and keeps it at the source in the previous slice, for \(s=0,1\).
- **Order of N-LIN over \(\mathbb Z/2\)** (impulse return in both slices): \(d=1\): \(T_{\rm rec}=L\) for even
  \(L\), \(2L\) for odd \(L\), \(L=3..20\). \(d=2\): \((L,T)=(3,6),(4,4),(5,30),(6,12),(7,126),(8,8),(9,126),(10,60),(11,2046),(12,24)\);
  \((16,16)\) (`recstab_plantime.py`). \(d=3\): \((4,4),(5,30),(6,12),(8,8)\) (`recstab_plantime.py`). Over
  \(\mathbb Z/3\), \(d=2\): \((2,12),(3,18),(4,12),(5,120),(6,36),(7,1092)\).
- **Impulse support**, \(d=2\), \(L=32\), \(t=1..32\): 4, 5, 16, 9, 20, 21, 64, 25, 36, 29, 80, 41, 84, 85, 256,
  85, 84, 41, 80, 29, 36, 25, 64, 21, 20, 9, 16, 5, 4, 1, 0, 1; the single site at \(t=30\) is the source,
  and the initial state recurs at \(t=32\).
- **Time reversal**: with \((u,v)=(x(t-1),x(t))\), \(\varphi(u,v)=(v,Av-u)\) and
  \(R\varphi R(u,v)=(Au-v,u)=\varphi^{-1}(u,v)\); holds on 200 random states (\(q=5\), \(d=2\), \(L=6\)). The
  C-ARROW mutant \(B=2I\) over \(\mathbb Z/3\) (\(d=2\), \(L=5\)) violates it on 100 of 100 random states;
  \(B=I\) on none.
- **Absorption**: \(d=3\), \(k=3\), background 0: \(a=1\) absorbed, \(a=2\) admitted; background \(2^{15}\): \(a=1\)
  absorbed, \(a=2\) admitted; \(d=1\), \(k=2\), \(q=3\), background 0: \(a=1\) admitted.
- **Chiral write**, \(d=1\): previous slice \(\delta_i\), current \(\delta_{i+1}\) gives
  \(x(t+1)=\delta_i+\delta_{i+2}-\delta_i=\delta_{i+2}\), a mover of support 1.
- **Plan-time table of §3.3** (`recstab_plantime.py`), including the r3 rows: the radius-2 read, the O1
  reversal sets restricted and unrestricted, the directed-register mutant (\(t_0=4\); \(\{3\}\) at \(t'=2\)),
  the merging mutant (distance 0), and the N-RND mover. The stacked-mover check (spacing 3 intact,
  spacing 2 not) was a throwaway script.
- **N-Q carrier**: an off-line site with one line neighbour at \(c\pm1\) and five at \(c\) receives
  \(\lfloor(6c\pm1+1)/3\rfloor-c=0\) relative to \(c\) (arithmetic above), so the line is closed.

| Item | Check |
| --- | --- |
| 1. Test sensitivity | Each open check has a construction on which it fails, distinct from the grid, with the failure computed at plan time where it is cheap: H-K1 fails on \(d=3\), \(L=5\); C-K5 on the directed-register mutant (\(t_0=4\) against 7, 21, 11); H-K4 on the same mutant (restricted reversal set \(\{3\}\) at \(t'=2\), which qualifies since \(\tau(O4)=3\ge t'+1\)); K2's gain on the bare \(w=1\) register; H-K3a on the SB cell; K3-b on the line-removed background. Controls: C-ARROW uses \(B=2I\) (fails on 100 of 100 states); C-DIST's merging mutant brings the distance from 1 to 0; C-PRES-G fails on the Arm B witness with its operation, readout (rebuilt from the pulse log), commit time and horizon fixed, and its lattice tolerance is a stated fraction of states; CC1′ and CC3′ are fixed constructions with stated expected failures. K4's native values at \(w_0\) are recognized as not applicable rather than counted as passes. |
| 2. Discriminability | The labels separate no record (L2), a proved finite lifetime (L5), persistence from the dynamics alone (L3), persistence that needs a load-bearing ingredient and beats the same-resource static buffer (L4), and undecided (L6). SB separates a mechanism from a larger buffer. Each label states its claim strength. Plan-time values show that L3 is excluded on the grid, and that L4 is excluded on N-LIN for L-LIN (i) structures with the register read; L2 is reachable only synthetically (§6). The open discrimination is between L4, L5 and L6 for the nonlinear candidates, and between pass and fail of C-PRES-G and H-K4 on the qualifying records. K2 on N-LIN is settled at plan time (no gain) and is not re-executed. |
| 3. Non-predetermination | Labels are numbered and are not first-match (#1738); GC checks reachability. Each condition is evaluated at one \(\varepsilon\), and disagreement across \(\varepsilon\) gives L6, never L1. The read is the Bayes value. The record register excludes the source, so the copying step does not force \(p_1=1\). \(R_0\) is fixed by the ready-condition criterion (\(w_0=2\)), not by outcome. The counting-law case is a computed cell (\(\tau=0\) at \(w=0,1\)), not a calibration forced by definition. \(H_{\rm long}\) does not depend on \(T_{\rm rec}\). K1's and K5's identity-type clauses are removed; their remaining content (H-K1, C-K5) can fail, and H-K1 has failed. Plan-time values that already decide cells are reported as such in §3.3 and §6, and the execution list (§5.2) names only the open checks. The C-K5 hold-out values are not computed before acceptance. K3-a's stock pattern is fixed by a stated rule that differs across \(W_s\), and K3-b's class is fixed operationally (phases, launch positions, UNIV-2's glider test) without reference to any other unit's offsets. The background value for N-Q is UNIV-2's; the amplitude follows P-ABS (#1734). |
| 4. Satisfiability | The copy contact exists and its ready condition holds on \(R_0(w_0)\) (\(p_1=1\) on every carrier at \(w=2\)); P-ABS has an admitted amplitude on every family; every control's expected answer holds by the algebra of §8 (bijectivity, \(R\varphi R=\varphi^{-1}\), cone of radius \(t\)) or by an established witness (Arm B); every exhaustive space is at most \(3^{10}\) per branch and within the cap; K3-a's mover exists and translates intact on the all-ready ring (§3.3); N-Q's line is closed under rule Q, and a K3-b member whose disturbance reaches transverse distance 3 stops L6 by rule. L3 is reachable in the rule (GC) and excluded on the grid by plan-time values; L4 is reachable only on the nonlinear carriers. |

Physical measurement sourcing remains **NOT PASSED**.
