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

**Goal link (§A.47).** #914, OI ↔ QM measurement sourcing (the H-ARCH, PUR and C-MENU lanes, consolidated). The plan would decide, on the simple-cubic class with §5's access modes and carrier class: (i) whether an embedded apparatus evolving under the native always-on rule, with its own memory, heralds and successive contacts, can acquire non-isotropic (incompatible) knowledge of a fixed external carrier's present state, or is restricted to isotropic knowledge; (ii) the condition (timing of retained reads, memory coupling, preparation history) that separates the two cases; (iii) whether the isotropic cases are structural or arithmetic (§6 N6). Outcome (iii) decides whether this route continues or stops under §7. It does not decide premise adoption, probability values, slice access or R-2R.

**Drafting snapshot.** `main` at `da0b6522`; branch `research/measurement-access-914-20261205`. The four records are read at their reviewed and revised heads (§2). Decision rules, the productivity test, the insufficiency criterion and the stop rule are fixed here and are not revised once results are in.

***

## 1. Four distinctions, separate verdict rows

Every node records its verdict in these rows; no row is inferred from another. Operational knowledge has two rows: the carrier's present state (the decision row) and its past state (recorded separately, since quantum theory does not exclude inferring both conjugates of a past state).

| Row | Question | Decided by |
|---|---|---|
| Microscopic definiteness | does the substratum occupy one configuration per tick? | not decided: fixed background of bijective (xiii); no node depends on it otherwise |
| Operational knowledge, present | is $K_\Sigma(t_k)$ (§5) isotropic, per access mode? | N1–N5 |
| Operational knowledge, past | is $K_\Sigma(\tau)$, $\tau<t_k$ fixed per node, isotropic? | N2–N4, recorded only |
| Preparation capability | is the known apparatus state the node needs (initial configuration $s$, memory content, herald) reachable from ledger and D1-forced items, and at what conditioning cost (PREP-R)? | N1, N3, N4 |
| Quantum uncertainty | does any restriction found exceed the epistemically restricted classical class? | not decided: isotropic $K_\Sigma(t_k)$ places a fragment at most in EPI (PUR N2b); a quantum-specific witness is out of scope (§9) |

## 2. What is settled (reused, not repeated)

Paths under `verification/programmes/oi-qm/reconstruction/`. Off-`main` heads: H-ARCH and its first unit at `b8267f8a` (branch `research/measurement-interaction-914-20261205`), PUR at `dad1345c` (`research/pur-plan-914-20261205`), C-MENU at `797884d5` (`research/cmenu-plan-914-20261205`). Line numbers are at those heads, and at `da0b6522` for `main`.

| Ref | Settled content | Location |
|---|---|---|
| HA-H0, H1 | nodes A and B stopped at the A1(b) gate (preregistered verdict); the record of $c$ in $m$ is readable iff $g=-v_m+\sum_{l\ne c}A_{ml}u_l$ is known; kick $k\,u_m$; $\omega(g,u_m)=-1$ | `h-arch-plan-914-20261205/RESULT.md` lines 44, 52–53, 80 |
| HA-H2, H3 | (conditional exploratory) A2 (⇒): $D=V=1$ forces a non-isotropic pair in $K$, for records equal to configurations at one common tick; (⇐) for $(g,h)$ only | same file, lines 54–55, 84–86 |
| HA-H4 | (conditional exploratory) both-slice counterexample: RC-A refutes JSB on both-slices access, ring and simple-cubic instances (horizon 1, only $m$ needs both slices); current-slice access without retention is sufficient, not necessary | same file, lines 56, 94–98, 202 |
| HA-P2O | (conditional exploratory) RC-P2(O): on current-slice records selection at $h-1$ and $h$ is one event ($v(h)=u(h-1)$); refuted on both-slices access or current-slice access with a retained record | same file, line 100 |
| HA-C9 | with a retained record and a later kick read, retention can sharpen; whether it gives $D=V=1$ for a separate reader is open | same file, line 88 |
| HA-AW | AW-3 (state slice access), AW-4 (state contact and retained-history use), AW-5 (PUR's known $s$ and HA's NR are one item) | same file, line 171 |
| MI-F2, F3, F4 | one-sided eraser statistics have the HIR structure; $D$ set by the marker's angle law, $V$ by its action law; $(1,1)$ reached; a trade-off needs a ready-class restriction, not derived | `measurement-interaction-914-20261205/RESULT.md` lines 10–12, 26–34 |
| MI-F8, F9 | amplified-record recovery has one product form in HIR and quantum descriptions; separator is operational reversibility relative to access | same file, lines 16–17 |
| PUR-N1 | $B_tJ_EB_t^{\mathsf T}=J_O-A_tJ_OA_t^{\mathsf T}$; conditioned law uniform on a coset of $\ker B_t$; "proved" waits on C2 | `pur-sourcing-914-20261205/RESULT.md` lines 46, 72–88 |
| PUR-G1(i) | two-time isotropy of knowledge of $E$ on simple-cubic single site, $t\in\{2,\dots,5\}$: $q=2$ from ledger posits, $q=3$ conditional on $\mathbb Z_3$; fails over $\mathbb Z$ and $q\ge5$ at $t=2,3$; favourable cases arithmetic | same file, lines 47–48, 136–183 |
| PUR-s | two-time knowledge needs a retained known $s$; sources (a)–(e), (e) memory "not proved either way" | same file, lines 185–202 |
| PUR-FH | full-history isotropy hand-checked through $t=4$ (pair $(3,4)$ rests on N1); open beyond and for locality | same file, lines 204–217 |
| PUR-G1(ii) | per-cell condition of SA-1(c) not derived; excluded in cases (a)–(c) (Propositions A–C) | same file, lines 49, 223–245 |
| CM-T | Theorem T (two-sided trace condition sufficient); X1, X2 exact; symmetric capability on the linear rule gives R-C | `cmenu-914-20261205/RESULT.md` lines 54–75, 154–203 |
| CM-R2R | R-2R (a second region's tick-0 setting as $O$'s preparation) is an owner question; the construction gives R-B on a trivial shift | same file, lines 65, 223–240 |
| MR★ | S-L1 superposition (491); S-C1 no conditional dynamics (498); S-L2, S-L3, S-L6 no subsystem undo (511, 517, 595); S-L4, S-C4a no confinement or confined pointer (529, 564); S-L5 marking non-invasive (584); S-L7 current-slice single-time reads isotropic, both-slice or retained consecutive reads not, access undeclared (603–618) | `measurement-record-formation/amendments/MR-star.md` |
| THM-N | scoped negative on native register retention for the copy-form family $\mathfrak F$: Lemma PAD (the register's previous slice acts as a pad; $\varepsilon_{\max}(t_0+1)\ge1/2$); Lemma SS-2 (a ready one-site register with current-slice read loses the carrier at the second hold tick) | `o-ret-routes-20261103/phaseB-negative/THEOREM-N.md` lines 141–150, 312–336, 383–413 |
| HOBS | native retention of an acquired value in $v_2(2)$; serial retention through a shared reference; memory capacity between reads bounds later recall; all classical | `hobs-native-access-memory-914-20261202/SYNTHESIS.md` lines 10, 24–30 |
| TEMP | physical temporal access stopped at the joint-preparation and ready-reader gate | `temporal-access-914-20261201/RESULT.md` lines 3, 19 |
| A1 | SA-1(b) terminality, SA-1(c) half-known supply (292–299); known meter slot gives no disturbance (321–326); no sharp cell from half-known cells under SA-1(a)(b) (344–349); controls C3 copy-only, C4 sharp cells, C5, C9 retention sharpening without terminality (676–682) | `apparatus-1-20261107/DESIGN.md` |
| OA-3 | Theorem S: retained history and heralds reach every point mass under H-AR, MP-0b or (V-ii-H), heralds, C-PM, (PT) (294–350); N4.2 exact gbit for a shift (418) | `oa-3-20261112/OA-3-REPORT-r4.md` |
| MECH-1 | under SA-1 at odd $q$ native processes are stabilizer instruments; noncontextual (Prop. C(d), line 89) | `mechanism-1-20261107/DESIGN.md` |
| PREP-R | no native history raises readiness of a fixed block under an invariant law; conditioning costs $\log_2 1/\mu(E)$ | `prep-regress-1-20261119/RESULT.md` lines 44–60 |
| C-ENV | no translation- and rule-invariant Lagrangian background exists for any prime $q$, $\alpha\ne0$, $d\ge1$ | `cenv-screen-20261127/REPORT.md` lines 11–29 |
| RECF | Theorem E1: no exact write for full-support window marginals; robust writes only at a posited low-entropy start | `recform-914-20261130/REPORT.md` lines 33, 92 |

**Not gems if merely restated.** Current-slice single-time reads are isotropic and consecutive retained reads are not (S-L7, HA-P2O). Both-slice class-A settings refute JSB (HA-H4). Isotropy of $K$ is sufficient for JSB (HA-H2). A known meter slot gives no disturbance (A1). Two-time knowledge needs a known $s$ (PUR-s). Two-time isotropy holds on the stated classes by arithmetic (PUR-G1(i)). The per-cell condition is not derived (PUR-G1(ii)). A ready one-site register loses the carrier by the second hold tick (THM-N). Classical retention, serial reads and capacity limits (HOBS). Theorem S reaches point masses under its hypotheses (OA-3). Conditioning costs $\log_2 1/\mu(E)$; no native rise in readiness (PREP-R); no exact write (RECF). Isotropic fragments lie in EPI (PUR N2b). R-2R gives R-B on a shift (CM-R2R). No subsystem undo exists (S-L2, S-L3, S-L6).

## 3. What is materially new

The new question is narrow: **symplectic isotropy of carrier knowledge under native memory and multi-time retained reads on the simple-cubic class.** Retention itself is not new: THM-N and HOBS treat native register retention (THM-N as a decodability negative for $\mathfrak F$, HOBS classically), HA-P2O treats one retained consecutive record, and TEMP stops before a ready reader exists. None asks whether the knowledge a retaining apparatus holds about a fixed external carrier's present state is isotropic. HA's A2 (⇒) holds only for one-tick records (HA-H2); PUR treats knowledge of all of $E$ under two-time conditioning with a supplied or named $s$ (PUR-s, PUR-FH); C-MENU leaves symplectic access unexamined (`cmenu-914-20261205/RESULT.md` line 219); A1's C9 uses armed contacts, E-iso and a supplied fresh meter. The new objects are: (a) a closed form for brackets of retained reads at arbitrary tick separations, extending PUR-N1 (one separation) and S-L7 (consecutive ticks), used to decide isotropy of $K_\Sigma(t_k)$ per class; (b) native memory as two-time conditioning of the enlarged region $O\cup M$; (c) single-observer $D_1$, $V_1$ for the carrier's present state under successive contacts; (d) a structural/arithmetic split of isotropic cases. A blocker statement is therefore not issued.

## 4. Productivity test (fixed before execution, §A.31)

A finding is a **gem** iff: (1) it is strictly stronger than a restatement of §2; (2) it decides, on a stated class of layouts, value groups, access modes and carrier $\Sigma$, whether retained reads, native memory, heralds or successive contacts give isotropic or non-isotropic $K_\Sigma(t_k)$, or the N6 split, or exposes an unstated assumption in a cited record; and (3) it is a proved direction, an exact counterexample or an exact identity, with each direction of an equivalence proved separately (§A.34). A route closed by a node, including a verdict under §7, meets the test on the same terms. Below this bar a finding is recorded only. Classes NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE are assigned after a node closes. A branch whose outcome favours the framework (isotropy forced natively; a natural split) receives the pressure test named at its node before acceptance.

## 5. Scope, objects and inputs

**Substratum.** Linear instance of (xiii), symmetric unit coupling, no self-term; simple-cubic graph (ledger (x)) at prime $q$: $q=2$ from the displayed instance (native); odd $q$ conditional on the chosen group $\mathbb Z_q$, carried into every verdict; the chain or ring as a chosen comparison layout, labelled as such. Arm N, engineered graphs and composite $q$ are excluded.

**Inputs.** Every node carries an input table classifying each item as ledger, D1-forced (off `main`), chosen (SA-1(a′), SA-1(b), SA-1(c), E-iso, decoupling, Theorem S's hypotheses, a history convention MP-0b) or supplied (a known $s$, a reference, a selector), with rows for the contact (native always-on unless stated) and retention. D1-forced admits class A and selection on records only in a slice-neutral form: the slice access of every setting and selection has its own row and is marked chosen (AW-3). A conclusion is "native" only if every input is ledger or D1-forced and no row rests on a declared both-slice or current-slice access.

**Carrier.** $\Sigma$ is fixed in each node's input table before evaluation: a single cell (both slots) or a bounded region, disjoint from $O\cup M$; never all of $E$.

**Access modes (fixed now).** Observer region $O$, read ticks $T=\{t_1<\dots<t_k\}$.
- *Direct:* records are functionals of $O$'s configuration at one tick, under a stated slice access.
- *History:* records are functionals of $O$'s configurations (or current slices) at all ticks of $T$, held by convention.
- *Memory:* records are functionals of the configuration at $t_k$ of an enlarged region $O\cup M$, $M$ coupled natively; history becomes direct for $O\cup M$.
- $K$ is the space of functionals of the initial phase-space point determined by the records (and a known $s$ where stated). $K_\Sigma(\tau)=K\cap(\varphi^\tau)^*\mathrm{Fun}(\Sigma)$ is the knowledge about $\Sigma$'s state at tick $\tau$. The decision row uses $\tau=t_k$. "Compatible information" means $K_\Sigma(t_k)$ isotropic. Isotropy of $K$ implies isotropy of $K_\Sigma(\tau)$; the converse does not hold and is not used.
- Single observer: $D_1=1$ iff $c_z\in K_\Sigma(t_k)$, $V_1=1$ iff $c_x\in K_\Sigma(t_k)$, for an $\omega$-conjugate pair $(c_z,c_x)$ of $\Sigma$'s present state; no separate reader.

**Classical comparators (every node).** HIR-U, unrestricted classical hidden-information recovery: the ontic state is the configuration; an observer's knowledge may be any set of functionals its records determine, including both conjugates of a cell; records are retained and combine without limit; a preparation sharp in both conjugate variables of a carrier's present state exists and can be verified by reads of both (MI-F2, F3; A1-C C4, C9). EPI, the Spekkens-type epistricted classical class: knowledge of every present state is isotropic and maps are symplectic (MECH-1 Prop. C(d); PUR N2b). Quantum theory excludes preparing or verifying both conjugates of a present state; it does not exclude retrodicting both conjugates of a past state. Isotropy alone never separates EPI from quantum theory.

## 6. Nodes (depth-first)

**N1. The both-slice counterexample as physical history (start).** Question: in HA's simple-cubic RC-A instance (HA line 96), rewrite the class-A setting $(v_m,u_m)$ as current reads of $m$ at ticks $-1$ and $0$. Does $D=V=1$ survive when the earlier read is held not in $m$'s own previous slot but in a native memory site $M$ adjacent to $m$, with every neighbour of $M$ carried and no decoupling? Check: exact algebra at horizon $\le3$, restating HA's instance. Rule: "survives natively" iff an instance with native inputs gives $D=V=1$ and $M$'s readiness uses no both-slice setting; "needs a both-slice setting" if it does; "fails" iff a proof shows $M$'s configuration at $t_k$ cannot determine $u_m(-1)$ together with the other required functionals on this layout; otherwise "needs [chosen items]". Postdictions before verdict: HA's instance when $M$ is $m$'s own previous slot; Lemma PAD and SS-2 where their hypotheses hold (one-site register, current-slice read). Classical: "survives natively" places RC-A with HIR-U under physical retention; "fails" or "needs a both-slice setting" makes the counterexample depend on the access convention.

**N2. Retained reads: closed form and per-class verdict on $K_\Sigma$.** Auxiliary identities, in $O$'s own blocks $P_k=(U_k(L))_{OO}$ and $A_t$ (PUR §2.1), to be proved or refuted, not used before: (a) for current-slice records, $\omega(u_O(t_i),u_O(t_j))=+P_{\Delta-1}$, $\Delta=t_j-t_i\ge0$, earlier record first; (b) for full configurations, $J_OA_\Delta^{\mathsf T}$; (c) with known $s$, $B_{t_i}J_EB_{t_j}^{\mathsf T}=J_OA_\Delta^{\mathsf T}-A_{t_i}J_OA_{t_j}^{\mathsf T}$, from $M^{t_j}=M^{\Delta}M^{t_i}$ and the off-diagonal symplectic block. A drafting-time hand comparison of (c)'s current–current entries with PUR-FH's pairs agreed; that is not this node's check. Check: written proof per item. Independent controls: S-L7 ((a) at $\Delta=0,1$) and K3. Consistency checks already observed, not independent: (c) at $i=j$ is PUR-N1; PUR-FH's pairs $(1,2)$, $(2,3)$, $(1,4)$ (the pair $(3,4)$ rests on PUR-N1 and is not a separate item). By bilinearity, $K$ is isotropic iff all brackets vanish mod $q$. Substance: the per-class verdict on $K_\Sigma(t_k)$, for $\Sigma$ as fixed: "isotropic for every $T$" (by a proof on $K_\Sigma(t_k)$, or by the favourable direction from isotropic $K$); "non-isotropic for some $T$" (an exhibited $\omega$-conjugate pair inside $K_\Sigma(t_k)$); or open. Past row: the same for $K_\Sigma(\tau)$, $\tau$ fixed, recorded only. If an identity is refuted, N3–N5 use direct bracket algebra on stated layouts only. Pressure test (if favourable): every neighbour kept in $E$; no decoupling; the verdict concerns $K_\Sigma$, not $K$. Classical: an exhibited conjugate pair of $\Sigma$'s present state is HIR-U behaviour; isotropic $K_\Sigma(t_k)$ for every $T$ is EPI under retention.

**N3. Native memory: history versus direct.** Question: for $M$ coupled natively to $O$ and $E$, which history functionals of $O$ (N2) are functionals of $O\cup M$'s configuration at $t_k$, and does $K_\Sigma(t_k)$ for $O\cup M$ contain an $\omega$-conjugate pair? This bears on PUR source (e). Check: exact algebra on one simple-cubic layout and the chain. Postdictions before verdict: Lemma PAD and SS-2 for a one-site ready $M$ with current-slice read. Rule: "native memory yields a conjugate pair in $K_\Sigma(t_k)$" (instance, native inputs); "excluded" (proof on a stated class); open with the gap stated. Pressure test: by RECF Theorem E1 no exact write occurs under full-support window marginals, and by PREP-R no native history raises the readiness of $M$; a ready $M$ arises natively only by conditioning, priced at $\log_2 1/\mu(E)$. N3 evaluates that conditioning branch only and re-derives neither result. An exclusion must not rest on a chosen decoupling, on terminality, or on a value of $q$ alone. Classical: a conjugate pair of the present state held through memory is HIR-U; exclusion is EPI.

**N4. Preparation and heralds (source of $s$).** Question: (i) with $s$ unknown and records only at ticks $T$ (selection on $O$'s own earlier records as herald), what is $K$, and does $K_\Sigma(t_k)$ contain an $\omega$-conjugate pair for some native $T$? (ii) Does a herald, a coarse-grained record of $O$ or $M$, add a functional beyond N2's $K$, and does conditioning on it preserve the coset form (linear heralds) or leave it (nonlinear heralds)? (iii) Price each native route to a known $s$ by PREP-R's cost. Conditioning is not preparation (H-PREP open). Check: algebra from N2 (b); PREP-R; Theorem S's herald classified per §5. Rule per sub-question: native route exhibited / excluded on a stated class / open. Classical: a heralded conjugate pair of the present state is HIR-U (Theorem S's point masses are its hypothesis-laden form); an $s$-free isotropic $K_\Sigma(t_k)$ for every native $T$ is EPI.

**N5. Disturbance under successive interactions.** Question: with the native always-on contact and N2–N4's retention, is the kick functional $h$ of HA-H3 in $K$ at a later tick together with $g$, giving $D_1=V_1=1$ for the carrier's present state: a native version of A1's C9 without SA-1(a′), E-iso or a supplied fresh meter? Check: exact algebra on HA's ring and simple-cubic layouts, horizon $\le4$. Rule: "native C9" (instance, native inputs) / "excluded" (proof) / open. Postdictions before verdict: A1-law's four rows under SA-1 (HA line 88), A1-C C9 under its own items. Classical: native C9 leaves the observer knowing both conjugates of the carrier's present state after a read at $D_1=1$, a preparation-and-verification that quantum theory excludes and HIR-U admits; exclusion places native disturbance with EPI.

**N6. Regimes under one dynamics.** Fixed now: a native isotropic case is **structural** if its $K_\Sigma(t_k)$ brackets vanish over $\mathbb Z$, and **arithmetic** if they vanish only mod $q$. Question: among the cases N1–N5 classify, do structural-isotropic native cases and non-isotropic native cases both occur on the simple-cubic class? Check: classification from the proved items only; RESULT lists every pattern ($T$, memory coupling, region, $\Sigma$) examined. Rule: "natural split" iff both occur; "arithmetic or declared only" iff every native isotropic case classified is arithmetic or rests on a chosen item; otherwise open. Pressure test (if "natural split"): K4 must be green, and the split must hold on the chain comparison or be stated as simple-cubic only. Classical: "natural split" gives an EPI regime and an HIR-U regime under one rule; neither is quantum without a witness (§1).

**N7. Bearing on the open questions (no stipulation).** Record what N1–N6 derive about HA's slice access (S-L7) and C-MENU's R-2R (e.g. whether a second region's records can enter $O$'s memory natively, N3). Rule: "bears" with the derivation cited; "decided" only if a native derivation of each direction exists; never by convention. Both questions stay open otherwise.

**N8. Fixed-point pass.** Re-examine N1–N7 for further NEW findings; stop if none.

**Wigner's friend** stays deferred; **Stern–Gerlach** enters only through N5.

## 7. Insufficiency criterion (stated in advance)

The present premises are **insufficient for this reconstruction route** if, after N2–N6: (I1) on the simple-cubic class, some native apparatus with physical retention (N1, N3) or $s$-free heralding (N4) has an exhibited $\omega$-conjugate pair inside $K_\Sigma(t_k)$ for a fixed $\Sigma$, at $q=2$ (native) and at each odd prime examined (conditional on the chosen group $\mathbb Z_q$); a case resting on a declared both-slice access does not count; and (I2) every native isotropic case that N2–N5 classify is arithmetic or rests on a chosen item (declared current-slice access, SA-1(b), SA-1(c), E-iso, decoupling, a history convention), that is, N6 returns "arithmetic or declared only", with RESULT listing the patterns examined. Then the investigation stops and reports: some native apparatus on this class acquires incompatible carrier information, for §5's access modes and carrier class, at $q=2$ and, conditional on the chosen group, at the odd primes examined; the ledger does not force the restriction there; a restriction would be a new premise, judged under §A.29 and not proposed. This does not claim that every observer acquires incompatible information. No further layouts, graphs, coefficients, value groups, rule variants or apparatus models are searched under this plan. If instead N2–N5 prove isotropic $K_\Sigma(t_k)$ for every native retention, memory and herald pattern on a stated class with a structural proof, the route continues as a candidate only; nothing is adopted. Any other outcome is reported as open with the precise gap; an open outcome licenses no further layout or model search without a new owner decision.

## 8. Controls, invariants and stop rule

**Controls (§A.21).** All paper; a verdict prints only over green controls.

| Control | Kind | Requirement |
|---|---|---|
| K1 | exactness | arithmetic in $\mathbb Z_q$, $q$ prime; every tick bijective and symplectic (AW-MR5) |
| K2 | postdictions | S-L7's three cases; HA's RC-A instance; A1-law rows and C9 under SA-1; Lemma PAD and SS-2 for N1 and N3. Consistency checks, not independent: PUR-N1 at $i=j$; PUR-FH pairs $(1,2)$, $(2,3)$, $(1,4)$ |
| K3 | countercontrol, reciprocity removed | A1-C C3 copy-only variant and a non-symmetric coupling: N2's identities must not go through |
| K4 | classical countercontrol | symplectic shift on a 3-cell ring, $(p_i,c_i)\mapsto(p_{i-1},c_{i-1})$, single-cell reader, $\Sigma$ another cell. Expected now: single-cell current-slice history records are isotropic for every $T$; both-slice reads are not. Green iff N6's rule applied to it returns no "natural split" (its non-isotropic cases rest on declared both-slice access); otherwise N6's verdict is void |
| K5 | epistricted positive | Spekkens toy bit (MR★ CC4) comes out isotropic and restored in HA B1's sense: $P(r_3=r_1)=1/q$ given a middle read with $D=1$ |
| K6 | non-reproduction | $K$, $K_\Sigma$, $D_1$, $V_1$ computed from the update, never from the criterion under test |
| K7 | symmetry | reflection about $o$ and carrier–meter exchange act on computed brackets as predicted |

**Void rule.** A node verdict rendered over a failed control or a failed postdiction is void; the node is recorded as void with the failure, and is not re-derived to fit the postdiction.

**Invariant → checkpoint (§A.41).**

| Invariant | Checkpoint |
|---|---|
| no premise adopted; no current-slice or region-assignment rule imposed | input table at every node, with a slice-access row per setting and selection; RESULT lists each chosen item |
| execution and any computation separately approved | RESULT quotes the approving owner record; none for computation unless named |
| decision rules unchanged | `git diff <reviewed commit designated at approval> -- PLAN.md` empty at RESULT |
| verdicts over green controls and reproduced postdictions | control row printed before each verdict |
| distinctions separate; present and past knowledge apart | every node's verdict has the rows of §1 |
| $\Sigma$ fixed before evaluation, never $E$ | input table of every node |
| §A.34 | each equivalence's directions carry separate statuses; $K\Rightarrow K_\Sigma$ used in the favourable direction only |
| §7 applied as written | RESULT states (I1) per $q$ and (I2) with the nodes and patterns that decide them |
| slice access and R-2R left open unless derived | N7 rule; no "decided" without both directions |
| deferred computations unrun | RESULT controls table |
| off-`main` support traced | RESULT off-`main` table (below), re-traced at execution |
| diff scope; register (§A.32, §A.33) | `git diff --stat`; added-lines scan |

**Stop rule and budget.** Stop a node, per item, at its first decisive verdict or at a wall (computation not approved, a new premise, source access). Stop the unit at §7's verdict, or when N1–N7 have verdicts and N8 finds no NEW finding, or after eight nodes. One RESULT file of at most about 250 lines.

**Computation (needs separate approval; not requested now).** E-1 only: if N3 reaches a wall on one stated layout, an exact rank and bracket computation over $\mathbb Z_q$ ($q\le5$, at most $2^{16}$ configurations, under ten minutes locally) deciding whether $K_\Sigma(t_k)$ for $O\cup M$ contains a conjugate pair, under K1–K7.

**Off-`main` trace (§A.42 item 8).** Re-traced at execution.

| Ref | Used by | Classification |
|---|---|---|
| Owner record #914 comment 7435907620 | authority | provenance; quoted above |
| HA RESULT (`h-arch-plan-914-20261205/RESULT.md`, `b8267f8a`) | §2; N1 start; N5 layouts | support off `main` for N1 and N5 inputs; closed at execution by restating the instance algebra |
| First unit RESULT (`measurement-interaction-914-20261205/RESULT.md`, `b8267f8a`) | HIR-U comparator (MI-F2, F3) | support off `main` for the comparator; closed by HIR-U's full definition in §5 |
| PUR RESULT (`dad1345c`) | N2 consistency checks; N3, N4 (N1 identity, sources of $s$) | support off `main`; N2 restates N1's proof; PUR-FH values used as consistency checks only |
| C-MENU RESULT (`797884d5`) | R-2R statement (N7) | provenance (R-2R kept open); K4's shift is defined here |
| R-SEL D1 (`251c85b0`, branch `research/regime-selection-914-20261205`, #1757) | "D1-forced" input class | support off `main`; every "native" verdict using it carries "conditional on D1". RESULT quotes D1's forced items (F1–F4; class A; selection on records; F3, F4 relative to (viii), (ix), (xiii)) and records that D1 depends on #1755 and is model-reviewed only. If #1757 has landed, reclassify after confirming its content matches `251c85b0` |
| #1758 (`3e089db6`) | context | provenance |

## 9. Out of scope

The owner's inactive list: "exact finite-precision threshold calculations without a new physical motivation; further contextuality demonstrations based only on restricted access; quantum-dot candidates lacking independent calibration; suspended Bell mechanisms without a materially different physical candidate; additional general premise audits or verification-tool development". Also: BORN-SEL and probability values; the justification of (iv); PUR's C2; C-MENU's necessity check and 65-layout reproduction; quantum-specific witnesses (POM, T3, CHSH); Wigner's friend; arm N; record persistence beyond S-C4a; manuscripts, GR corrections and the ch01 proposals.

## 10. Execution

Execution of N1–N8 needs separate owner approval after independent plan review. E-1 needs its own approval.
