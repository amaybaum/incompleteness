# COMP-2 under OI-COMP-1 (#1220): computational consequences of the A5-PHYS candidate dynamics, plan (rev 0)

**Standing: WIP / UNVERIFIED. Planning record only; no argument has been run and no computation
has been made.** An independent non-author review must accept this exact plan before any argument.
Execution, and any premise adoption, need separate owner approval (§A.50 items 5 and 6). Nothing
here adopts, withdraws, weakens or strengthens a premise, or is proposed for the manuscripts.

- **Authorization.** Owner `amaybaum`, 2026-11-30T15:08:10Z, recorded at #1220 comment 7282548981
  and #914 comment 7282543616, quoted in EVIDENCE.md E1: "COMP-2: Use candidate dynamics from
  A5-PHYS rather than independently introducing competing premises. Investigate their
  computational consequences." and "Every proposed physical posit must satisfy the amended §A.29
  requirements, including independent physical motivation, preservation of established results,
  independent predictions and rejection criteria." Planning only.
- **Accountable Issue** #1220. **Branch** `research/comp2-1220-20261130`. **Base** `main` =
  `dac20314b45e5470e736f2ffa21fc9207cc31bb3`; `Main:n`, `SM:n` are lines at the base.
- **Directory (§A.36)** `verification/programmes/oi-qm/computation/comp2-1220-20261130/`. The
  closest existing programme on `main` is `oi-qm`, which holds #1220's earlier records
  (UNIV-1, UNIV-2, MEAS-Q under `reconstruction/`). `computation/` is the sub-area COMP-IFACE-1
  proposes for #1220's complexity-interface records (EVIDENCE E3); this unit sits beside it.
- **Proportionality (§A.41; owner, #914 comment 7280723092).** Every element below feeds the
  decision rule (§7) or a control (§6). COMP-2 reuses COMP-IFACE-1's components, statuses and
  interface classes, and A5-PHYS's candidate list, rather than re-deriving them; what it needs from
  each is restated here so that the plan is self-contained (§A.42 item 8; §12).
- **Labels.** As in EVIDENCE.md: [K] kernel on `main`; [P-main] manuscript on `main`; [R-main]
  research record on `main` at its stated review standing; [W], [EC] as UNIV-1 labels its results;
  [OFF] off `main`, provenance only unless §12 says otherwise; [L] literature; [Iss] Issue or
  comment (planning only, §A.45 rule 1).

**Goal link (§A.47).** #1220 (OI-COMP-1; labels `tier: provisional`, `tier: exploratory`, so no
tier is cited as a ranking). *What COMP-2 decides for it:* for each candidate dynamics of A5-PHYS
(#1049), whether a complete non-affine computational protocol (§2) is available natively, at which
of three levels (mathematical possibility, physical selection, operational realization), which
COMP-IFACE-1 obstruction the candidate escapes, and what is imported through the interface instead.
This is the precondition #1220 names for any mechanism-level computation question beyond the
posited linear rule, on which COMP-IFACE-1 fixes an affine obstruction. *Dependency, not service:*
COMP-2 consumes #1049's outcome and serves none of #1049's decisions (§4). No expected outcome is
part of the link.

## 1. Question and the three levels

**Question.** If the substratum dynamics is one of the candidates A5-PHYS tests, can an embedded
protocol compute one non-affine Boolean function (AND), completely and natively, without the
capability being supplied by universal gates, free preparation, nonlinear readout or classical
post-processing?

**Levels, never merged (COMP-IFACE-1 §0, restated).**
- *Mathematical possibility*: a protocol exists for some member of the candidate class.
- *Physical selection*: the member, its background and its program are fixed by criteria stated
  independently of the computation (§5), not chosen for the target.
- *Operational realization*: in addition, every component C1–C6 of COMP-IFACE-1 (§3) is sourced
  at T-exec by an embedded process. COMP-2 classifies the components and does not source C1b, C3
  or C4-exec, which are owned elsewhere (§3); it never prints this level as reached unless the
  component table shows every component PROVED.

**§A.29 support levels of the candidates are A5-PHYS's.** COMP-2 adds no physical or empirical
support to any candidate. A computational capability is a consequence of a candidate, never a
reason for it: "its ability to produce a desired result is not physical justification" (§A.29).
A native protocol, if found, is not an empirical confirmation of anything; no observation of
substratum-level computation is available.

## 2. The computational target (fixed now)

### 2.1 Scope of alphabets

Site values in V = ℤ/q with q = 2^k: q = 2 (Main §3.2, Main:298; COMP-IFACE-1's anchor M-lin)
and q = 2^16 (the rounded rule Q of SM §4.2 and Main's A5 model with α ≡ 3⁻¹). These are the
alphabets of every member the record names (§5). Odd q is out of scope: ℤ/q has no homomorphism
onto ℤ/2, so RD2 below has no instance there; extending to odd q is a new plan.

### 2.2 Interface classes (matching or relaxing COMP-IFACE-1's ENC, PROG, RD, FF)

The classes are fixed so that they cannot compute a non-affine function themselves (§2.4). Each
reduces to COMP-IFACE-1's class at q = 2.

| Class | Definition | Relation to COMP-IFACE-1 |
|---|---|---|
| ENC2 | Each input bit `x_i` is written as one of two fixed site values `s0`, `s1` (the same pair for every `i`, declared before the candidate is assessed) in the current slice of one cell, placed by a fixed affine lattice map; the previous slice there holds the background value. No encoding mixes bits | Relaxes ENC's "one fixed local homomorphism": at q = 2^k the only homomorphism ℤ/2 → ℤ/q is `b ↦ b·q/2`. The relaxation is made safe by RD2's soundness (§2.4), not by ENC2 |
| PROG2 | COMP-IFACE-1 PROG unchanged: a program is a configuration of a declared program region, independent of `x`, generated by a fixed map, placed cell by cell, and charged in C6. A program family is declared before the search that uses it (§9) | Same |
| BG2 | Outside the input and program regions the configuration is the candidate's background declared by A5-PHYS under its H-bridge rule (fixed before A5-PHYS's own test), or a law admitted on `main`. Any other choice, or any choice depending on `x` or on the task's need for ready work space, is preparation-imported (IMP-PREP) | COMP-IFACE-1 IS-2, IS-3 with the admitted-law clause extended to A5-PHYS's declared backgrounds |
| RD2 | The value of one designated cell at one designated tick, reported as π(value) = value mod 2 (the reduction ℤ/2^k → ℤ/2, a ring homomorphism), or its complement; plus a majority vote over independent repetitions of the whole protocol, each value read separately. No joint processing of different cells | RD with the per-cell bit fixed as the homomorphism; identical at q = 2 |
| RD2-sym (diagnostic only) | Any other fixed predicate of one cell's value (for example another bit of the representative) | Reported, labelled "readout-assisted"; never native |
| FF2 | COMP-IFACE-1 FF unchanged: XOR of record bits into a frame, and selection of a setting by that frame. TGT-AND needs no feed-forward | Same |
| FO2 (fan-out, new) | A bit produced by the dynamics is fanned out natively when, in the same run and with no observer action, it is present at two designated cells, each readable under RD2 and each usable as an input of a further gate instance | Not in COMP-IFACE-1, whose FF is feed-forward. Read-and-re-encode by the observer is not fan-out |
| CMP2 (composition, new) | The native output of one gate instance enters a second gate instance as an input in the same run, with no observer action | Not in COMP-IFACE-1 (its universal families imply it) |

### 2.3 Targets

- **TGT-0 (gate-level non-affinity; diagnostic).** Some designated cell and tick, read under RD2,
  has an odd-weight truth table over the four values of `(x1, x2)`. The odd-weight functions are
  exactly the non-affine two-input Boolean functions, and each is AND up to exchanging `s0` and
  `s1` (within ENC2) and complement (within RD2).
- **TGT-AND (the target).** A complete non-affine protocol: (a) TGT-0 realizing AND of two input
  bits; (b) FO2 of that output; (c) CMP2: `(x1 ∧ x2) ∧ x3` read under RD2, the first AND's native
  output being an input of the second instance; (d) the six components C1–C6 classified with
  status and source (§3); (e) bounded error: zero on a deterministic background, otherwise a
  majority over repetitions with the error ε and repetition count entered in C6.
- **Relaxation of COMP-IFACE-1's task family, stated.** COMP-IFACE-1 requires a universal family
  (TF-C or TF-Q). COMP-2 fixes the finite target TGT-AND, following the staged aim recorded in
  EVIDENCE E1 (one complete non-affine protocol before universal or quantum computation). It is
  strengthened by (b) and (c) because TGT-0 alone can follow from the definition of a non-affine
  class (§6 CK8; §10). No COMP-2 outcome is named or read as COMP-IFACE-1's PROTOCOL-SOURCED, and
  nothing here concerns TF-C, TF-Q, Turing universality (#1461) or simulation cost.

### 2.4 Relocation guard (fixed now)

Capability that the interface or the choice of member supplies is not native. Each item is
decided from the protocol's declared ingredients, before its output is examined.

| Guard | What is excluded | Label |
|---|---|---|
| G-OP (universal gates) | Any operation other than the candidate member's own update applied at every tick: a gate supplied from outside, the update applied at a chosen tick without a sourced clock (COMP-IFACE-1 K4c), an intervention used as a gate | IMP-OP |
| G-PREP (free preparation) | A background outside BG2; anything outside the input register that depends on `x`; readiness conditioned on the task (COMP-IFACE-1 IS-3); a program that is not x-independent | IMP-PREP |
| G-RD (nonlinear readout) | Any readout outside RD2: RD2-sym predicates, joint processing of several cells, post-selection on a non-affine predicate | IMP-RD |
| G-ENC | Any encoding outside ENC2 (mixing bits, x-dependent placement) | IMP-ENC |
| G-FF | Classical processing between reads beyond FF2 | IMP-FF |
| G-SEL (member selection) | A member, background or program family chosen because it computes the target, or constructed during COMP-2 | IMP-SEL |
| G-LAB (labels) | A verdict that changes when the same dynamics is written in other labels of its pair alphabet with π transported (§6 CK9) | flag REPRESENTATIONAL |

**Soundness of the interface (a known answer, CK1 and CK2).** With ENC2 and RD2, and any rule in
`AFF_V` (so W0, W1f and W1 of §5), every read bit is affine over GF(2) in `x`, or constant, by
direct substitution: the configuration at tick `t` is `Σ x_i m_i + c` over ℤ/q, and reduction
mod 2 is a ring homomorphism for even q. A pair (ENC, π) for which some rule in `LIN_V` yields an
odd-weight table is unsound; CK4 is such a pair, with π the second bit.

## 3. Components and statuses (COMP-IFACE-1, restated)

Every protocol found is classified on COMP-IFACE-1's six components with its closed status list
(PROVED, CONDITIONAL, PENDING-RF, UNDECIDED, MODELLED, ABSENT; weakest part governs):
C1 input preparation (C1a instance channel under IS-1, "accepted relative to an externally
supplied instance"; C1b ready work resource; C1c uniformity); C2 native operation set and
composition; C3 adaptivity; C4 readout and records; C5 error model; C6 total-resource ledger
(carrier, instance loading, program, ready resource, ticks, control, records, observer access,
sampling, bit precision, preprocessing, repetitions, physical time).

What COMP-2 adds is C2 for each candidate under §2. The other components are carried, not
re-investigated:
- C1b: CONDITIONAL [A5-PHYS declared background, H-bridge] when the protocol uses only BG2's
  declared background; PENDING-RF or the RECFORM lookup when it uses an admitted law on M-lin;
  "no source" for nonlinear members, which RECFORM does not cover.
- C3: not needed by TGT-AND; reported as COMP-IFACE-1 reports it (no native setting writer).
- C4: CONDITIONAL [O-ACC-EXEC] at best, as in COMP-IFACE-1; for nonlinear members, record
  formation has no source on `main`.
- C5, C6: filled for every protocol, sourced or modelled.

**COMP-IFACE-1 obstructions and what a candidate can escape (preregistered).**
- O1, affine readout: C2 on M-lin is closed within ENC, PROG, RD, FF (COMP-IFACE-1 K8, in agreement
  with UNIV-1 Theorem L [W]; Theorem L itself concerns Turing universality in UNIV-1's
  Definition U and is cited, not used). This is the only obstruction a choice of dynamics can
  escape, and only a rule outside `AFF_V` in the labels of RD2 can escape it (§2.4).
- O2, no quantum control from the stated interventions (`substratumGen_not_control` [K]): bears on
  TF-Q only; every candidate is a bijection, so whether any escapes it is checked at Stage 1 from
  the [K] statements COMP-IFACE-1 K4a cites, expected not.
- O3 (no native setting writer, C3), O4 (ready resource, C1b), O5 (operational read,
  O-ACC-EXEC): carried; not escaped by a choice of dynamics alone.
Escaping O1 is necessary for TGT-AND and not sufficient for operational realization.

## 4. Dependency on A5-PHYS (one-way)

- **Direction.** A5-PHYS's accepted outcome is an input to COMP-2. No COMP-2 output is an input to
  A5-PHYS, and nothing here asks A5-PHYS to change its candidates, M, H-bridge, declared choices or
  decision rule. Computational capability is not a selection criterion for dynamics (§1).
- **What is taken from A5-PHYS** (plan r3.2 at `952d5ef1`, restated in §5): the candidate list
  and ladder; its rejected members (h2) and EXCLUDED candidates; its declared real-valued
  extension, background and small parameter for each candidate under H-bridge; its outcome D0–D4
  with the named first match; any member on which its derivations of M are carried (MS-c, §5).
- **Per-candidate work does not wait.** Stages 1–2 (§9) assess each candidate conditionally ("if W
  survives A5-PHYS"). Only the headline (§7.2) waits for A5-PHYS's accepted outcome, and it is
  then a table lookup.
- **Re-derivation.** If A5-PHYS revises its plan, declared choices or outcome, the affected rows
  and the lookup are redone mechanically, as an addendum within §11's review budget.

## 5. Candidates and members (from A5-PHYS; no other premise)

A5-PHYS's ladder, restated: `V` is the site group of Main:738 (xiii); φ_F(u, v) = (v, F(v) − u).
`LIN_V`: F additive over V (A5). `AFF_V`: F = A + b, A additive. `AFF_V^fix`: `AFF_V` with a
fixed point of φ. `AFF_*`: affine after one site-uniform relabelling of the pair alphabet onto an
abelian group. `G`: any local bijection (on the second-order class, any local F).

| Id | Class (A5-PHYS) | COMP-2 reading at O-rule | Members COMP-2 may use |
|---|---|---|---|
| W0 | `LIN_V` (A5) | O1 applies: CLOSED expected by CK1 | MS-a (class-wide); MS-b: Main §3.2 rule (q = 2), Main's A5 model (q = 2^16, α ≡ 3⁻¹) |
| W1f | `AFF_V^fix` | ⊂ `AFF_V`: CLOSED expected by CK2 | MS-a |
| W1 | `AFF_V` | CLOSED expected by CK2 | MS-a; MS-b: S1 (SM:240) |
| W3 | `LIFT`: `G` at O-rule plus linearity posited at O-lift | The lift posit does not act at O-rule, so the computational content at O-rule is W4's; REG node (§7.3) applies | as W4 |
| W4 | `G` | Contains W0, so no class-wide CLOSED or class-wide native statement exists; verdicts are per member | MS-b: Q (SM §4.2 rounded rule, q = 2^16, ℤ³; in `G` \ `AFF_*` by UNIV-1 Proposition 1.4 [W, EC A4]); MS-c if any |
| X1 | `G` \ `AFF_*` (POSIT-MIN's non-affinity clause) | As W4, restricted; TGT-0 may be definitional here (CK8) | MS-b: Q; MS-c if any |

**Member sources (fixed now; G-SEL).**
- *MS-a*: a statement about every member of the class that A5-PHYS does not reject.
- *MS-b*: a member named in a record on `main` before this plan, for a reason other than
  computation. Its verdict is capped at mathematical possibility on a record-named member: Q is
  named in SM §4.2 and Main:738 (v) for numerical motivation, with its relation to the structural
  chain open (SM:294, :298).
- *MS-c*: a member, background or subclass that A5-PHYS's own accepted execution singles out (for
  example the member on which a derivation of M-8 or M-10 is carried). Only MS-a and MS-c reach
  physical selection.
- Any other member is IMP-SEL: mathematical possibility only, whatever it computes.
- A member that A5-PHYS rejects under its (h2) is reported as a diagnostic row, "member rejected
  by A5-PHYS", and gates nothing.

## 6. Controls (known answers from definitions, [K], records on `main` or [L])

Failure of any control marked *decision* voids every verdict (§7, P0). Each control runs before the
candidate rows it governs.

| Id | Kind | Object | Known answer |
|---|---|---|---|
| CK1 | decision; W0 reproduces O1 | M-lin (q = 2, α = 1, d = 3) and Main's A5 model (q = 2^16, α ≡ 3⁻¹), ENC2 any declared pair, RD2, any PROG2 program, BG2 background | Every read bit is affine in `x` or constant, by the substitution of §2.4 (COMP-IFACE-1 K8's argument, extended to q = 2^k). Verdict CLOSED. Agrees with UNIV-1 Theorem L [W], which is not used |
| CK2 | decision; affine | S1 (SM:240; affine, no fixed point) and, by inclusion, `AFF_V^fix` | Same substitution with a constant term. Verdict CLOSED |
| CK3 | decision; positive control for the method | Margolus billiard-ball CA (Margolus 1984), as implemented and checked in UNIV-1 [R-main] (`univ-1-20261119/checks/univ_checks.py`: interaction gate with A∧B at an output cell; fan-out with constant B = 1 giving (A, A, ¬A); turns by collision; reflection at a wall), relative to its own postulates; ENC2 = particle presence, RD2 = occupancy, constants under PROG2 | Gate and FO2 reached [R-main]. CMP2 is known from conservative logic (Fredkin–Toffoli 1982; Margolus 1984) [L] and is constructed exactly at Stage 2. Expected verdict NATIVE-AND relative to the model. If the gate or fan-out part fails: VOID. If the exact CMP2 construction is not completed within §9's bound, P2 is not printed for any member (CMP2 then stays UNDETERMINED with that reason), and nothing else is voided |
| CK8 | decision; gate-only | CK3's interaction gate with the fan-out and routing program removed | GATE-ONLY, never NATIVE-AND |
| CK4 | decision; readout relocation | `L_{q,1}` (W0) at q = 4 and q = 2^16, inputs at two neighbours `a`, `b` of a cell `k`, `s0 = 0`, `s1 = 1`, background 0, tick 1 | Cell `k` holds `x1 + x2` ∈ {0, 1, 2}. Under RD2 (mod 2) the bit is XOR: affine. Under the second bit (RD2-sym) it is AND. Verdicts: CLOSED under RD2; IMPORTED (IMP-RD) for the RD2-sym reading |
| CK5 | decision; preparation relocation | W0 with an ancilla cell preset to `x1 ∧ x2` | IMPORTED (IMP-PREP), by G-PREP (COMP-IFACE-1 IS-3) |
| CK6 | decision; feed-forward relocation | W0 with `x1`, `x2` read at two cells (affine) and AND computed between reads | IMPORTED (IMP-FF) |
| CK7 | decision; member selection | A member of `G` chosen because its local map at some cell is AND of two neighbours | MATHEMATICAL-POSSIBILITY (IMP-SEL), never NATIVE-AND for W4 or X1, by G-SEL |
| CK9 | decision; labels | φ in W0 and φ′ = τ^Λ ∘ φ ∘ (τ^Λ)⁻¹ for a non-affine site-uniform bijection τ of the pair alphabet (A5-PHYS K6) | φ and φ′ are conjugate. The verdict for (φ′, π) equals the verdict for (φ, π ∘ τ); a rule that gives (φ′, RD2) a verdict different from (φ, π ∘ τ) is mis-implemented. A difference between (φ, RD2) and (φ′, RD2) is printed as REPRESENTATIONAL |
| CK10 | O2 reproduction | COMP-IFACE-1 K4a on `Fin 2` (`substratumGen_not_control` [K]) | T-avail fails for the rotation; O2 stands for every bijection read through the same [K] statements, or the Stage 1 transfer is reported not written |

**Neutrality (COMP-IFACE-1 §4, restated).** No step infers an efficient classical simulation from
determinism, reversibility or finiteness, or a lower bound from a failed search. A verdict text
that does so is VOID until corrected.

## 7. Decision rules

### 7.1 Per candidate row (first match; every row is filled)

Rows: W0, W1f, W1 (class-wide); W3, W4, X1 (per member: Q, and any MS-c member); diagnostic rows
for rejected or IMP-SEL members.

| Clause | Condition | Verdict |
|---|---|---|
| P0 | a decision control of §6 fails | VOID |
| P1 | for every member at issue, under ENC2, PROG2, BG2, RD2, FF2, no read bit is non-affine (TGT-0 impossible), proved | CLOSED (O1 not escaped) |
| P2 | TGT-AND met under §2.2's classes, with no guard of §2.4 triggered, by the member's own update at every tick | NATIVE-AND, printed with its level: physical selection (MS-a, MS-c) or "mathematical possibility on a record-named member" (MS-b); and the component table of §3 |
| P3 | TGT-0 met under P2's conditions; TGT-AND not | GATE-ONLY, naming the first missing of FO2 and CMP2 |
| P4 | TGT-0 or TGT-AND met only with G-SEL triggered | MATHEMATICAL-POSSIBILITY (IMP-SEL) |
| P5 | met only with G-OP, G-PREP, G-RD, G-ENC or G-FF triggered | IMPORTED(kind) |
| P6 | Stage 2 searched its declared families within bounds and met neither target | NOT-FOUND-WITHIN-BOUNDS (a bounded negative; no impossibility stated) |
| P7 | otherwise | UNDETERMINED(node) |

**Robustness.** Each open node (LABELS, REG, an A5-PHYS node) is resolved to the strongest and the
weakest verdict it admits; differing first matches give "INCONCLUSIVE (row)", naming the nodes. A
REPRESENTATIONAL flag is printed beside the row and caps it at P4.

**Established obstruction against unresolved mechanism.** P1 is printed "closed for the class".
P3, P6 and P7 are printed as unresolved, with no impossibility stated.

### 7.2 Headline (a lookup on A5-PHYS's accepted outcome)

| A5-PHYS outcome | COMP-2 headline |
|---|---|
| not yet accepted, or D0 VOID | H-PENDING-A5: the per-candidate table, each row "conditional on the candidate surviving A5-PHYS"; no statement about OI's dynamics |
| D1 INCONCLUSIVE | H-SPLIT: the COMP-2 row for each first match A5-PHYS's robustness gives, with its nodes |
| D2 with scope `LIN_V`; D3 through W1f alone ("A5 up to the choice of origin"); D3 through W1 | H-CLOSED: under the justified dynamics O1 stands; native non-affine computation is not available from the dynamics under §2's interface, and any protocol reaching TGT-AND on it is an interface import or rests on a Layer-0 revision (§A.29) |
| D2 with scope `LIN_*` | H-CLOSED if the LABELS node resolves to labels in which the rule is linear; otherwise H-SPLIT naming LABELS |
| D3 through W4, W3 or X1 | The rows of the qualifying class's MS-c members if any (physical selection); otherwise H-OPEN-NONAFFINE: "the justified class admits non-affine members; native AND at the level of physical selection needs a member selection A5-PHYS does not make", with the MS-b and IMP-SEL rows beneath |
| D4 NO-SUFFICIENT-JUSTIFICATION | H-CONDITIONAL: the per-candidate table, ADMISSIBLE-WITH-COSTS candidates with their costs, EXCLUDED candidates as diagnostics |

Every headline carries "instance supplied externally (IS-1)", the C1b and C4 statuses of §3 and
the kind of linearity A5-PHYS's outcome supports.

### 7.3 Nodes fixed now

- **LABELS.** For a `LIN_*` or `AFF_*` reading, whether RD2's labels (the values to which π
  applies) are those in which the rule is affine. Nothing on `main` fixes the labels in which an
  observer's single-cell read is made; the node stays UNDETERMINED unless A5-PHYS or a record on
  `main` fixes them.
- **REG (regime).** For a candidate that meets A5-PHYS's M-8 through H-bridge, the input amplitude
  of any protocol reaching TGT-0, measured in A5-PHYS's declared small parameter about its declared
  background. At leading order the lifted rule is linear, so TGT-0 must come from beyond leading
  order; REG records the order at which the non-affine bit appears. Reported, never used to
  select a candidate.
- **COMP-Q.** Whether Q has FO2 and CMP2 within the families of §9; UNIV-1 records as missing "a
  mechanism that moves a line signal off its line", which turn, gate and fan-out each need [R-main].

## 8. Physical posits (§A.29; owner instruction)

COMP-2 introduces no posit and chooses no candidate. If TGT-AND fails at physical selection for
every surviving candidate, COMP-2 names the missing assumption (for example a member selection, a
background law, or a readout in labels not fixed on `main`) and stops. Any later proposal of such
an assumption is a separate unit needing owner approval (§A.50 item 6), and would have to state,
before any computation: the physical property, before its representation; its support at the
three §A.29 levels; the established results it preserves (A5-PHYS's M, and O1 on M-lin as a
conditional statement); at least one independent prediction beyond enabling computation; rejection
criteria; and its free choices, with no variant chosen after results. An assumption whose stated
motivation is that it enables AND lacks independent physical motivation by §A.29's definition.

## 9. Stages and bounds

- **Stage 0.** Independent non-author review of this plan; revisions within §11's budget.
- **Stage 1, paper.** CK1, CK2, CK4–CK9, CK10 as stated; rows W0, W1f, W1 by substitution; the
  candidate × obstruction table; member sources; the §3 component table for each row; the
  headline lookup skeleton. No computation.
- **Stage 2, bounded exact computation; only if the execution approval names it.** CK3 (including
  the exact CMP2 construction) and CK8 first. Then, for Q and any MS-c member: TGT-0 over input
  pairs at lattice separation at most 4, ticks at most 8, ENC2 pairs from {b, b ± 1, b ± 2} with
  `b` the declared background value, empty program; FO2 and CMP2 only over the gadget families
  already declared in UNIV-1 and UNIV-2 [R-main] and the empty program, with no new family. Exact
  integer arithmetic on periodic finite representatives at two sizes (L = 12 and L = 16); each run
  repeated and replay-matched elementwise (§A.26 item 3). Budget: one CI job of at most 30 minutes
  or a local run of at most 10 minutes (§A.40). Results land with a recipe under §A.42 item 1.
- **Stage 3.** A5-PHYS lookup (§7.2) once its outcome is accepted: a mechanical addendum.
- **Stage 4.** Independent non-author result review.

**Stop.** VOID on a failed decision control. A node stops UNDETERMINED when it needs a new premise,
a gadget family outside §9, an owner reading, a manuscript change or sources beyond EVIDENCE.md and
those they cite directly. Stage 2 stops at its budget with P6 or P7. Any provenance anomaly halts
the unit (§A.26). The work ends when the rules are applied and three passes give no NEW finding.

## 10. Skepticism pass (§A.31) and productivity test

**For every row at P2 or P3 (favourable branches), before printing:**
- SK1 relocation audit: replace, one at a time, π by mod 2, the background by BG2's declared one,
  the program by none, and the encoding pair by (b, b + 1); report which replacement removes the
  capability.
- SK2 selection audit: the member, background and program family each carry a source dated before
  this plan's Stage 2 (MS-a, MS-b, MS-c, BG2, §9).
- SK3 triviality: is the result a restatement of the class's non-affinity (CK8)? If so, the row is
  P3 at most and not a finding.
- SK4 regime: REG recorded; is the protocol inside the regime where the candidate's M-8 derivation
  holds?
- SK5 labels: CK9 applied to the row.
- SK6 finite size: the verdict agrees at both lattice sizes; a protocol that relies on the period
  of the representative is reported as such.

**Productivity (fixed now).** Excluded first: every known answer of §6 (rows W0, W1f, W1 included),
and TGT-0 for X1 or W4 where SK3 applies. The unit is a gem iff it yields at least one of: G1 an MS-b
or MS-c non-affine member reaching FO2 or CMP2, or a proof that it cannot under stated conditions;
G2 a relocation exposed in a record on `main` (a capability treated as native that §2.4 classes as
imported); G3 a stated relation between a candidate's M-8 regime and native non-affinity (REG);
G4 a candidate whose computational status conflicts with what a reviewed record assumes. Otherwise
record-only.

## 11. Disclosure of expected outcomes (not assumed)

- W0, W1f, W1: P1 CLOSED by CK1 and CK2. Known answers; not findings.
- W3: reduces to W4 at O-rule.
- Q: TGT-0 is expected, because the floor in the rounded rule acts as a threshold (unchecked);
  COMP-Q is expected to stop at the missing block UNIV-1 records, giving P3 or P6. P2 for Q is not
  expected. Physical selection for Q is unavailable unless A5-PHYS selects it; A5-PHYS lists Q's
  explosive vacuum among members that may be rejected at M-8.
- Headline: H-PENDING-A5 until A5-PHYS is accepted. A5-PHYS discloses D1 INCONCLUSIVE as its
  expected first match, which gives H-SPLIT.
- Productivity: expected record-only; G1 is the open possibility, on COMP-Q.

## 12. Off-`main` trace (§A.42 item 8)

Every reference to content not on `main` is classified in EVIDENCE.md E5. In summary: COMP-IFACE-1
(`475225c8`) and A5-PHYS (`952d5ef1`) are provenance for the definitions restated in §2, §3 and §5,
which this plan states in full; A5-PHYS's outcome and declared choices are support for the headline
and for MS-c, BG2 and REG, and are a gap until A5-PHYS's accepted record is on `main`. COMP-2's
result lands no earlier than that record, or lands with H-PENDING-A5 and no claim resting on
A5-PHYS. RECFORM is provenance; C1b and C4 are carried as PENDING-RF or "no source".

## 13. Invariant to checkpoint (§A.41)

| Asserted property | Checkpoint |
|---|---|
| Interface cannot compute non-affinely | CK1, CK2, CK4 |
| The method detects a complete protocol | CK3; CK8 |
| No relocation counted as native | CK4–CK7; SK1 |
| No member chosen for computation counts as physically selected | CK7; SK2 |
| Labels do not change a verdict | CK9; SK5 |
| W0 reproduces COMP-IFACE-1's O1 | CK1 |
| Headline follows A5-PHYS, not the reverse | §4; Stage 3 is a lookup |
| Determinism not read as simulability | §6 Neutrality |
| Computation is deterministic and replayable | Stage 2 replay-match |

## 14. Authority and limits

Planning only. Execution needs separate owner approval, which must name Stage 2 if computation is
to run. One independent plan review and one independent result review; writer and reviewers as the
owner designates (writer recorded: Claude, #1220 comment 7282548981). The result confers no
scientific status (§A.45 rule 1), adopts nothing and changes no manuscript. It does not establish:
which dynamics is physically justified (A5-PHYS); universality or simulation cost (#1461, #1220);
record formation or operational read (RECFORM, #914 O-ACC); any property of odd q.
