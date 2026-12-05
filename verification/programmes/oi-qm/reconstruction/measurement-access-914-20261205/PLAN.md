# Physical measurement access: successor plan (#914, planning only)

**Authority.** Owner decision record, #914 comment 7435907620 (owner `amaybaum`, given in session on 2026-12-05 at about 09:45Z). Quoted: "I adopt the proposed owner instruction in full." The instruction adopted, as presented to the owner, quoted:

> Consolidate H-ARCH, PUR and C-MENU into one focused successor investigation of physical measurement access.
>
> The central question is whether ordinary physical measurement interactions necessarily restrict an observer to compatible information, and under which physical conditions that restriction applies.
>
> Start from the existing both-slice counterexample. Investigate whether a native physical apparatus can acquire, retain and combine the relevant information across successive interactions.
>
> Account explicitly for preparation, apparatus memory, confirmation signals, disturbance and retained records.
>
> Distinguish direct access from information recoverable through physical history. Do not impose a current-slice restriction or region-assignment rule merely to reproduce quantum predictions.
>
> Investigate whether different measurement interactions under the same underlying dynamics naturally produce classical and quantum-like operational regimes.
>
> Keep the H-ARCH slice-access question and C-MENU region-preparation question open.
>
> Defer the proposed additional computations unless they become necessary to decide a specific physical question.
>
> Prepare one bounded plan with independent plan review. Scientific execution requires separate approval.
>
> Prepare exact proposed GR manuscript corrections and retain the ch01 correction proposals for separate decisions.
>
> Keep the four completed research records on their branches pending later preservation. Retain their evidence and review records.
>
> Continue the existing merge queue independently.
>
> Maintain the BORN-SEL and matter-reconstruction blockers, existing gates, holds, deferrals and posit-ledger entries.
>
> Introduce no new foundational premises.
>
> Physical measurement sourcing remains NOT PASSED.
>
> Minimize unnecessary verification and procedural complexity.

This file is a plan. No node is executed, no computation is run, and no premise is proposed for adoption. Execution needs separate owner approval after an independent plan review. PUR's C2, C-MENU's necessity check at $\mathbb Z_2^3$ and C-MENU's 65-layout reproduction stay deferred. Every gate, hold, deferral, blocker and posit-ledger entry is unchanged. Physical measurement sourcing remains **NOT PASSED**.

**Goal link (§A.47).** #914, OI ↔ QM measurement sourcing (the H-ARCH, PUR and C-MENU lanes, consolidated). The plan would decide, on stated native layouts: (i) whether an embedded apparatus evolving under the native always-on rule, with its own memory, heralds and successive contacts, can acquire non-isotropic (incompatible) knowledge of an external carrier, or is restricted to isotropic knowledge; (ii) the physical condition (timing of retained reads, memory coupling, preparation history) that separates the two cases; (iii) whether that separation is a robust property of the interaction or an arithmetic or declared-access artifact. Outcome (iii) decides whether this reconstruction route continues or stops under §7. It does not decide premise adoption, probability values, slice access or R-2R.

**Drafting snapshot.** `main` at `da0b6522`; branch `research/measurement-access-914-20261205`. The four records are read at their reviewed and revised heads (§2). Decision rules, the productivity test, the insufficiency criterion and the stop rule are fixed here and are not revised once results are in.

***

## 1. Four distinctions, separate verdict rows

Every node records its verdict in four rows; no row is inferred from another.

| Row | Question | Decided by |
|---|---|---|
| Microscopic definiteness | does the substratum occupy one configuration per tick? | not decided: fixed background of bijective (xiii); no node depends on it otherwise |
| Operational knowledge | is the observer's known space $K_\Sigma$ about the external carrier isotropic, per access mode (direct, history, memory; §5)? | N1–N5 |
| Preparation capability | is the known apparatus state the node needs (initial configuration $s$, memory content, herald) reachable from ledger and D1-forced items, and at what conditioning cost (PREP-R)? | N1, N3, N4 |
| Quantum uncertainty | does any restriction found exceed the epistemically restricted classical class? | not decided: isotropic $K_\Sigma$ places a fragment at most in the epistricted class (PUR N2b); a quantum-specific witness is out of scope (§9) |

## 2. What is settled (reused, not repeated)

Paths under `verification/programmes/oi-qm/reconstruction/`. Off-`main` heads: H-ARCH and its first unit at `b8267f8a` (branch `research/measurement-interaction-914-20261205`), PUR at `dad1345c` (`research/pur-plan-914-20261205`), C-MENU at `797884d5` (`research/cmenu-plan-914-20261205`). Line numbers are at those heads, and at `da0b6522` for `main`.

| Ref | Settled content | Location |
|---|---|---|
| HA-H0, H1 | nodes A and B stopped at the A1(b) gate (preregistered verdict); the record of $c$ in $m$ is readable iff $g=-v_m+\sum_{l\ne c}A_{ml}u_l$ is known; kick $k\,u_m$; $\omega(g,u_m)=-1$ | `h-arch-plan-914-20261205/RESULT.md` lines 44, 52–53, 80 |
| HA-H2, H3 | (conditional exploratory) A2 (⇒): $D=V=1$ forces a non-isotropic pair in $K$, for records equal to configurations at one common tick; (⇐) for $(g,h)$ only | same file, lines 54–55, 84–86 |
| HA-H4 | (conditional exploratory) both-slice counterexample: RC-A refutes JSB on both-slices access, ring and simple-cubic instances (horizon 1, only $m$ needs both slices); RC-P2(O) refutes it with a retained earlier record; current-slice access without retention is sufficient, not necessary | same file, lines 56, 94–100, 202 |
| HA-C9 | with a retained record and a later kick read, retention can sharpen; whether it gives $D=V=1$ for a separate reader is open | same file, line 88 |
| HA-AW | AW-3 (state slice access), AW-4 (state contact and retained-history use), AW-5 (PUR's known $s$ and HA's NR are one item) | same file, line 171 |
| MI-F3, F4 | $D$ set by the marker's angle law, $V$ by its action law; $(1,1)$ reached; a trade-off needs a ready-class restriction, not derived | `measurement-interaction-914-20261205/RESULT.md` lines 11–12, 30–34 |
| MI-F8, F9 | amplified-record recovery has one product form in HIR and quantum descriptions; separator is operational reversibility relative to access | same file, lines 16–17 |
| PUR-N1 | $B_tJ_EB_t^{\mathsf T}=J_O-A_tJ_OA_t^{\mathsf T}$; conditioned law uniform on a coset of $\ker B_t$; "proved" waits on C2 | `pur-sourcing-914-20261205/RESULT.md` lines 46, 72–88 |
| PUR-G1(i) | two-time isotropy from two-time conditioning on simple-cubic (ledger (x)) single site, $t\in\{2,\dots,5\}$: $q=2$ from ledger posits, $q=3$ conditional on $\mathbb Z_3$; fails over $\mathbb Z$ and $q\ge5$ at $t=2,3$; favourable cases arithmetic | same file, lines 47–48, 136–183 |
| PUR-s | two-time knowledge needs a retained known $s$; sources (a)–(e), (e) memory "not proved either way" | same file, lines 185–202 |
| PUR-FH | full-history isotropy hand-checked through $t=4$ (pair $(3,4)$ rests on N1); open beyond and for locality | same file, lines 204–217 |
| PUR-G1(ii) | per-cell condition of SA-1(c) not derived; excluded in cases (a)–(c) (Propositions A–C) | same file, lines 49, 223–245 |
| CM-T | Theorem T (two-sided trace condition sufficient); X1, X2 exact; symmetric capability on the linear rule gives R-C | `cmenu-914-20261205/RESULT.md` lines 54–75, 154–203 |
| CM-R2R | R-2R (a second region's tick-0 setting as $O$'s preparation) is an owner question; the construction gives R-B on a trivial shift | same file, lines 65, 223–240 |
| MR★ | S-L1 superposition (491); S-C1 no conditional dynamics (498); S-L2, S-L3, S-L6 no subsystem undo (511, 517, 595); S-L4, S-C4a no confinement or confined pointer (529, 564); S-L5 marking non-invasive (584); S-L7 current-slice single-time reads isotropic, both-slice or retained consecutive reads not, access undeclared (603–618) | `measurement-record-formation/amendments/MR-star.md` |
| A1 | SA-1(b) terminality, SA-1(c) half-known supply (292–299); known meter slot gives no disturbance (321–326); no sharp cell from half-known cells under SA-1(a)(b) (344–349); controls C3 copy-only, C4 sharp cells, C5, C9 retention sharpening without terminality (676–682) | `apparatus-1-20261107/DESIGN.md` |
| OA-3 | Theorem S: retained history and heralds reach every point mass under H-AR, MP-0b or (V-ii-H), heralds, C-PM, (PT) (294–350); N4.2 exact gbit for a shift (418) | `oa-3-20261112/OA-3-REPORT-r4.md` |
| MECH-1 | under SA-1 at odd $q$ native processes are stabilizer instruments; noncontextual (Prop. C(d), line 89) | `mechanism-1-20261107/DESIGN.md` |
| PREP-R | no native history raises readiness of a fixed block under an invariant law; conditioning costs $\log_2 1/\mu(E)$ | `prep-regress-1-20261119/RESULT.md` lines 44–60 |
| C-ENV | no translation- and rule-invariant Lagrangian background exists for any prime $q$, $\alpha\ne0$, $d\ge1$ | `cenv-screen-20261127/REPORT.md` lines 11–29 |
| RECF | no exact write for full-support window marginals; robust writes only at a posited low-entropy start | `recform-914-20261130/REPORT.md` lines 33, 92 |

**Not gems if merely restated.** Current-slice single-time reads are isotropic and consecutive retained reads are not (S-L7). Both-slice class-A settings refute JSB (HA-H4). Isotropy of $K$ is sufficient for JSB (HA-H2). A known meter slot gives no disturbance (A1). Two-time knowledge needs a known $s$ (PUR-s). Two-time isotropy holds on the stated classes by arithmetic (PUR-G1(i)). The per-cell condition is not derived (PUR-G1(ii)). Theorem S reaches point masses under its hypotheses (OA-3). Conditioning costs $\log_2 1/\mu(E)$ (PREP-R). Isotropic fragments lie in the epistricted class (PUR N2b). R-2R gives R-B on a shift (CM-R2R). No subsystem undo exists (S-L2, S-L3, S-L6).

## 3. What is materially new

Each record treats retention as an input, never as a native process: HA's A2 (⇒) holds only for records equal to configurations at one tick (HA-H2), with retention open (HA-C9, line 208); PUR treats two-time conditioning with a supplied or named source of $s$ and leaves memory open (PUR-s, PUR-FH); C-MENU's N3(a) treats internal memory only as a joint record at one tick and leaves symplectic access (N3(d)) unexamined (`cmenu-914-20261205/RESULT.md` line 219); A1's C9 uses armed contacts, E-iso and a supplied fresh meter. On the native rule, the both-slice configuration of a site at tick $t$ is its current slice at $t-1$ and $t$ ($v(t)=u(t-1)$). The slice-access question therefore has a physical form that none of the records poses: what an embedded apparatus that holds its own reads across ticks, under the always-on coupling and with no decoupling, can know about an external carrier. The new objects are: (a) a closed-form multi-time knowledge identity for retained reads at arbitrary tick separations, extending PUR-N1 (one separation) and S-L7 (consecutive ticks only); (b) native memory as two-time conditioning of the enlarged region, which separates information recoverable through physical history from a history convention; (c) single-observer $D$ and $V$ under successive contacts, which HA did not define; (d) a regime test that separates a physical criterion from an arithmetic one. A blocker statement is therefore not issued.

## 4. Productivity test (fixed before execution, §A.31)

A finding is a **gem** iff: (1) it is strictly stronger than a restatement of §2; (2) it decides, on a stated class of layouts, value groups and access modes, whether retained reads, native memory, heralds or successive contacts give isotropic or non-isotropic $K_\Sigma$, or the regime question of N6, or exposes an unstated assumption in a cited record; and (3) it is a proved direction, an exact counterexample or an exact identity, with each direction of an equivalence proved separately (§A.34). A route closed by a node, including a verdict under §7, meets the test on the same terms. Below this bar a finding is recorded only. Classes NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE are assigned after a node closes. A branch whose outcome favours the framework (isotropy forced natively; a robust regime split) receives the pressure test named at its node before acceptance.

## 5. Scope, objects and inputs

**Substratum.** Linear instance of (xiii), symmetric unit coupling, no self-term; simple-cubic graph (ledger (x)) at prime $q$ ($q=2$ from the displayed instance; odd $q$ conditional on the chosen group, as PUR classifies); the chain or ring as a chosen comparison layout, labelled as such. Arm N, engineered graphs and composite $q$ are excluded.

**Inputs.** Every node carries an input table classifying each item as ledger, D1-forced (off `main`), chosen (declared slice access, SA-1(a′), SA-1(b), SA-1(c), E-iso, decoupling, Theorem S's hypotheses, a history convention MP-0b) or supplied (a known $s$, a reference, a selector), with rows for the contact (native always-on unless stated) and for retention. A conclusion is "native" only if every input is ledger or D1-forced.

**Access modes (fixed now).** Observer region $O$, external carrier $\Sigma$ disjoint from $O$, read ticks $T=\{t_1<\dots<t_k\}$.
- *Direct:* records are functionals of $O$'s configuration at one tick, under a stated slice access.
- *History:* records are functionals of $O$'s configurations (or current slices) at all ticks of $T$, held by convention.
- *Memory:* records are functionals of the configuration at the final tick of an enlarged region $O\cup M$, $M$ coupled natively; history becomes direct for $O\cup M$.
- $K$ is the space of functionals of the initial phase-space point determined by the records (and by a known $s$ where stated); $K_\Sigma=K\cap\mathrm{Fun}(\Sigma)$ is the knowledge about the carrier. "Compatible information" means $K_\Sigma$ isotropic.
- Single observer: $D_1=1$ iff $c_z\in K$, $V_1=1$ iff $c_x\in K$, for an $\omega$-conjugate carrier pair $(c_z,c_x)$; no separate reader $R_V$.

**Classical comparators (every node).** HIR-U: unrestricted classical hidden-information recovery, with meters sharp in both conjugate variables and retained records that combine (MI-F2, F3; A1-C C4, C9). EPI: the Spekkens-type epistricted classical class, isotropic knowledge with symplectic maps (MECH-1 Prop. C(d); PUR N2b). Each node states which outcome places the native case with which; isotropy alone never separates EPI from quantum theory.

## 6. Nodes (depth-first)

**N1. The both-slice counterexample as physical history (start).** Question: in HA's simple-cubic RC-A instance (HA line 96), rewrite the class-A setting $(v_m,u_m)$ as current reads of $m$ at ticks $-1$ and $0$. Does $D=V=1$ survive when the earlier read is held not in $m$'s own previous slot but in a native memory site $M$ adjacent to $m$, with every neighbour of $M$ carried and no decoupling? Check: exact algebra at horizon $\le3$, restating HA's instance. Rule: "survives natively" iff an instance with ledger or D1-forced inputs only gives $D=V=1$; "fails" iff a proof shows $M$'s final configuration cannot determine $u_m(-1)$ together with the other required functionals on this layout; otherwise "needs [chosen items]". Postdiction before verdict: HA's instance reproduced when $M$ is $m$'s own previous slot. Classical: "survives" places RC-A with unrestricted HIR under physical retention; "fails" makes the counterexample depend on the access convention. Rows: knowledge (this node), capability (memory reachability), definiteness and quantum rows as in §1.

**N2. Multi-time knowledge identity (retained reads; decisive).** Question: give closed forms, in $O$'s own blocks $P_k=(U_k(L))_{OO}$ and $A_t$ (PUR §2.1), for (a) the bracket of current-slice records of $O$ at ticks $t_i,t_j$; (b) the bracket of full configurations; (c) with known $s$, the cross term $B_{t_i}J_EB_{t_j}^{\mathsf T}$. Drafting candidates, to be proved or refuted, not used before: (a) $\pm P_{\Delta-1}$ with $\Delta=t_j-t_i$; (b) $J_OA_\Delta^{\mathsf T}$; (c) $J_OA_\Delta^{\mathsf T}-A_{t_i}J_OA_{t_j}^{\mathsf T}$, from $M^{t_j}=M^{\Delta}M^{t_i}$ and the off-diagonal symplectic block. A drafting-time hand comparison of (c)'s current–current entries with PUR-FH's four pair values agreed; that is not this node's check. Check: written proof per item. Postdictions before verdict: (a) at $\Delta=0,1$ gives S-L7's two cases; (c) at $i=j$ is PUR-N1; PUR-FH's pairs $(1,2),(2,3),(1,4),(3,4)$. Use as a criterion: "$K$ isotropic ⇔ all brackets vanish mod $q$", each direction proved separately. Rule: identity proved / refuted (counterexample) per item; then per layout class, "history knowledge isotropic for all $T$", "non-isotropic for some $T$" (exhibited), or open. If refuted, N3–N5 use direct bracket algebra on stated layouts only. Pressure test (if favourable): every neighbour kept in $E$; no decoupling; locality of $K_\Sigma$, not only of $K$. Classical: non-isotropic history knowledge with physical retention is the HIR-U behaviour; isotropy for all $T$ would be a Spekkens-type restriction holding under retention.

**N3. Native memory: history versus direct.** Question: for $M$ coupled natively to $O$ and to $E$, which history functionals of $O$ (N2) are functionals of $O\cup M$'s final configuration, and does the two-time criterion for $O\cup M$ (PUR-N1) admit a conjugate pair of $O$'s earlier reads? This decides PUR source (e). Check: exact algebra on one simple-cubic layout and the chain. Rule: "native memory retains a conjugate pair" (instance, native inputs); "excluded" (proof on a stated class, e.g. from the identity applied to $O\cup M$); open with the gap stated. Pressure test (if "excluded"): the exclusion must not rest on a chosen decoupling, on terminality, or on a value of $q$ alone. Classical: a retaining memory is the classical register of HIR-U; exclusion is the epistricted case.

**N4. Preparation and heralds (source of $s$).** Question: (i) with $s$ unknown and records only at ticks $T$ (selection on $O$'s own earlier records as herald), what is $K$, and is $K_\Sigma$ non-isotropic for some native $T$? (ii) Does a herald, a coarse-grained record of $O$ or $M$, add a functional beyond N2's $K$, and does conditioning on it preserve the coset form (linear heralds) or leave it (nonlinear heralds)? (iii) Price each native route to a known $s$ by PREP-R's cost. Conditioning is not preparation (H-PREP open). Check: algebra from N2 (b); PREP-R; Theorem S's herald classified per §5. Rule per sub-question: native route exhibited / excluded on a stated class / open. Classical: Theorem S's heralded point masses are the HIR-U side; an $s$-free isotropic $K_\Sigma$ for every native $T$ is the epistricted side.

**N5. Disturbance under successive interactions.** Question: with the native always-on contact and N2–N4's retention, is the kick functional $h$ of HA-H3 in $K$ at a later tick together with $g$, giving $D_1=V_1=1$ for a single observer: a native version of A1's C9 without SA-1(a′), E-iso or a supplied fresh meter? Check: exact algebra on HA's ring and simple-cubic layouts, horizon $\le4$. Rule: "native C9" (instance, native inputs) / "excluded" (proof) / open. Postdictions before verdict: A1-law's four rows under SA-1 (HA line 88), A1-C C9 under its own items. Classical: native C9 is a disturbance-free sequential read (HIR-U), which quantum theory excludes for every apparatus; exclusion places native disturbance with the epistricted class.

**N6. Regimes under one dynamics.** Question: from N1–N5, do different interactions (pattern $T$ of retained reads, memory coupling, region shape) on one layout class give both isotropic and non-isotropic $K_\Sigma$, and is the boundary a property $\mathcal P$ that is (a) independent of $q$, (b) stable under adding the observer's memory to $O$, (c) not a declared access, decoupling or convention? Check: classification from the proved items only. Rule: "natural split" iff such a $\mathcal P$ exists with both regimes occurring natively; "arithmetic or declared only" iff every isotropic native case rests on $q$ dividing a walk-count entry or on a chosen item; otherwise open. Pressure test (if "natural split"): $\mathcal P$ must survive K4 and the chain/simple-cubic comparison. Classical: "natural split" gives an epistricted regime and an HIR-U regime under one rule; neither is quantum without a witness (§1).

**N7. Bearing on the open questions (no stipulation).** Record what N1–N6 derive about HA's slice access (S-L7) and C-MENU's R-2R (e.g. whether a second region's records can enter $O$'s memory natively, N3). Rule: "bears" with the derivation cited; "decided" only if a native derivation of each direction exists; never by convention. Both questions stay open otherwise.

**N8. Fixed-point pass.** Re-examine N1–N7 for further NEW findings; stop if none.

**Wigner's friend** stays deferred; **Stern–Gerlach** enters only through N5.

## 7. Insufficiency criterion (stated in advance)

The present premises are **insufficient for this reconstruction route** if, after N2–N6: (I1) on the simple-cubic class, for every prime $q$, some native apparatus with physical retention (N1 or N3) or $s$-free heralding (N4) reaches non-isotropic $K_\Sigma$; and (I2) every native isotropic case found rests only on $q$ dividing a walk-count entry or on a chosen item (declared current-slice access, SA-1(b), SA-1(c), E-iso, decoupling, a history convention), that is, N6 returns "arithmetic or declared only". Then the investigation stops and reports: the posit ledger does not restrict native measurement access to compatible information on this class; a restriction would be a new premise, judged under §A.29 and not proposed. No further layouts, graphs, coefficients, value groups, rule variants or apparatus models are searched under this plan. If instead N2–N5 prove isotropic $K_\Sigma$ for every native retention, memory and herald pattern on a stated class with $q$-independent proof, the route continues as a candidate only; nothing is adopted. Any other outcome is reported as open with the precise gap, and the plan stops at its budget.

## 8. Controls, invariants and stop rule

**Controls (§A.21).** All paper; a verdict prints only over green controls.

| Control | Kind | Requirement |
|---|---|---|
| K1 | exactness | arithmetic in $\mathbb Z_q$, $q$ prime; every tick bijective and symplectic (AW-MR5) |
| K2 | postdictions | S-L7's three cases; PUR-N1 at $i=j$; PUR-FH pairs; HA's RC-A instance; A1-law rows and C9 under SA-1 |
| K3 | countercontrol, reciprocity removed | A1-C C3 copy-only variant and a non-symmetric coupling: N2's identity must not go through |
| K4 | classical countercontrol | OA-3 N4.2's 3-cell cyclic shift with a single-cell reader: any regime criterion of N6 that labels it quantum-like or "natural split" is void |
| K5 | epistricted positive | Spekkens toy bit (MR★ CC4) comes out isotropic and "restored" |
| K6 | non-reproduction | $K$, $D_1$, $V_1$ computed from the update, never from the criterion under test |
| K7 | symmetry | reflection about $o$ and carrier–meter exchange act on computed brackets as predicted |

**Void rule.** A node verdict rendered over a failed control or a failed postdiction is void; the node is recorded as void with the failure, and is not re-derived to fit the postdiction.

**Invariant → checkpoint (§A.41).**

| Invariant | Checkpoint |
|---|---|
| no premise adopted; no current-slice or region-assignment rule imposed | input table at every node; RESULT lists each chosen item |
| execution and any computation separately approved | RESULT quotes the approving owner record; none for computation unless named |
| decision rules unchanged | `git diff <this commit> -- PLAN.md` empty at RESULT |
| verdicts over green controls and reproduced postdictions | control row printed before each verdict |
| four rows separate | every node's verdict has the four rows of §1 |
| §A.34 | each equivalence's directions carry separate statuses |
| §7 applied as written | RESULT states (I1), (I2) with the nodes that decide them |
| slice access and R-2R left open unless derived | N7 rule; no "decided" without both directions |
| deferred computations unrun | RESULT controls table |
| off-`main` support traced | RESULT off-`main` table (below) |
| diff scope; register (§A.32, §A.33) | `git diff --stat`; added-lines scan |

**Stop rule and budget.** Stop a node at its first decisive verdict or at a wall (computation not approved, a new premise, source access). Stop the unit at §7's verdict, or when N1–N7 have verdicts and N8 finds no NEW finding, or after eight nodes. One RESULT file of at most about 250 lines.

**Computation (needs separate approval; not requested now).** E-1 only: if N3 reaches a wall on one stated layout, an exact rank and bracket computation over $\mathbb Z_q$ ($q\le5$, at most $2^{16}$ configurations, under ten minutes locally) deciding whether a native memory retains a conjugate pair, under K1–K7.

**Off-`main` trace (§A.42 item 8).**

| Ref | Used by | Classification |
|---|---|---|
| Owner record #914 comment 7435907620 | authority | provenance; quoted above |
| HA RESULT, first unit (`b8267f8a`) | §2; N1 start; N5 layouts | support off `main` for N1 and N5 inputs; closed at execution by restating the instance algebra |
| PUR RESULT (`dad1345c`) | N2 postdictions; N3, N4 (N1 identity, sources of $s$) | support off `main`; N2 restates N1's proof; PUR-FH values used as controls only |
| C-MENU RESULT (`797884d5`) | R-2R statement (N7); shift | provenance (R-2R kept open); shift taken from OA-3 N4.2 on `main` |
| R-SEL D1 (`251c85b0`, branch `research/regime-selection-914-20261205`) | "D1-forced" input class | support off `main`; any "native" verdict using it carries "conditional on D1" |
| #1758 (`3e089db6`) | context | provenance |

## 9. Out of scope

The owner's inactive list: "exact finite-precision threshold calculations without a new physical motivation; further contextuality demonstrations based only on restricted access; quantum-dot candidates lacking independent calibration; suspended Bell mechanisms without a materially different physical candidate; additional general premise audits or verification-tool development". Also: BORN-SEL and probability values; the justification of (iv); PUR's C2; C-MENU's necessity check and 65-layout reproduction; quantum-specific witnesses (POM, T3, CHSH); Wigner's friend; arm N; record persistence beyond S-C4a; manuscripts, GR corrections and the ch01 proposals.

## 10. Execution

Execution of N1–N8 needs separate owner approval after independent plan review. E-1 needs its own approval.
