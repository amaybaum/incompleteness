# H-ARCH remaining questions: result (paper-only)

**Authority.** Owner decision record, #914 comment 7435271057 (owner `amaybaum`, given in session on 2026-12-05 at about 08:55Z). Quoted:

> I adopt the proposed owner authorization in full.
>
> Approve paper-only execution of all four independently reviewed investigations in parallel:
>
> - H-ARCH at 45277fb3.
> - PUR at 27657ed6.
> - C-MENU at f833a84d.
> - GR at dbebc402.
>
> Retain all stated scientific qualifications and dependencies.
>
> Confirm the 2σ threshold for GR as a prospective observational-test criterion, not an empirical exclusion.
>
> Accept the BORN-SEL blocker at e16b7398. Retain the C1/C2 deferrals unchanged.
>
> Prepare the proposed book corrections for separate approval. Do not modify the manuscripts yet.
>
> Obtain one independent result review per investigation.
>
> Continue the existing merge queue independently.
>
> Introduce no new foundational premises. Maintain all existing scientific gates, holds and deferrals.
>
> Physical measurement sourcing remains NOT PASSED.
>
> Minimize unnecessary verification and procedural complexity.

Owner ruling on the gate and the node budget, #914 comment 7435676272 (owner `amaybaum`, 2026-12-05, about 09:27Z; time as corrected in comment 7435678128), quoted: "Approved, proceed as suggested". The instruction it adopts, quoted:

> Retain the literal frozen gate and its stop rule. Do not retrospectively broaden its interpretation. Preserve the subsequent node A and B findings as conditional exploratory results, explicitly distinguishing them from the preregistered verdict. Count node D as one top-level node within the ten-node budget, retaining its original scope and controls. Classify current-slice access as a sufficient condition for the tested knowledge restriction, not a necessary one. Retain the both-slice counterexample and the open question of which access is physically native. Do not repeat the investigation or initiate additional execution.

This executes [PLAN.md](PLAN.md) at `45277fb3`. No computation, enumeration, probe, script or Lean build was run. No premise is proposed for adoption. Every gate, hold, deferral and posit-ledger entry is unchanged. Physical measurement sourcing remains **NOT PASSED**.

**Decision rules.** PLAN.md is unchanged: `git diff e36d3f335 45277fb35 -- PLAN.md` is empty, so §§4–6 are as frozen at `e36d3f335`.

**Layers.** [A] is a derivation on paper by the author of this record, exact algebra over $\mathbb Z_q$ ($q$ prime), and is **unreviewed**. [C] is a corpus record as cited at the line given in PLAN §3. [O] is an off-`main` record (table at the end). [L] is literature recalled, not re-read. No item has kernel, exhaustive or numerical support.

**Node budget.** Node D counts as one top-level node within the ten-node budget, with its scope (D1, D2) and controls (K9, K10) as preregistered (owner ruling above). Its verdicts are preregistered results.

**Preregistered verdict of nodes A and B.** A1(b)'s literal clause "readable only if the meter's previous slot $v_m$ is known" fails (counterexample at A1(b)). Under the frozen stop rule, read literally, **nodes A and B stop at the A1(b) gate.** That is the preregistered verdict for both nodes. The proved content of A1(b) is the identity with the meter's other neighbours carried, the g-form. Everything recorded below the gate (A1(a), A2, A3, A4, B0–B3 and findings H2–H7) is a **conditional exploratory result, outside the preregistered verdict**: it holds on the reading that admits the g-form, with every further condition stated at its node, and confers no preregistered verdict.

**PUR.** PUR's result is `pur-sourcing-914-20261205/RESULT.md`, branch `research/pur-plan-914-20261205` at `dad1345c` ([O]; unreviewed [A]; its control C2 unrun). RC-P2(E) and B2 use its §0 and §2.6 only. They are conditional on PUR N1–N2 and G1(ii) as unreviewed with C2 unrun, and are **reserved pending PUR review**: no physical verdict is given for them.

## Summary

| # | Finding | Status | Layer |
|---|---|---|---|
| H0 | Nodes A and B stop at the A1(b) gate under its literal wording. | preregistered verdict | [A] |
| H1 | (A1(b)) Linear instance, symmetric coupling, arbitrary neighbourhood, $m$ the only site of $O$ adjacent to $c$: the record of $c$ in $m$ at the next tick is readable iff $g=-v_m+\sum_{l\ne c}A_{ml}u_l$ lies in $K$ plus $O$'s other reads; the kick is $k\,u_m$; $\omega(g,u_m)=-1$ for every neighbourhood. The literal "only if $v_m$ is known" fails. | literal clause fails, so A and B stop (preregistered); g-form proved | [A] |
| H2 | (A2 ⇒) Coset laws, carrier-free $K$, $O$ and $R_V$ disjoint and read at one common tick, each party's records its configuration at that tick: $D=V=1$ implies $\kappa_1=c_z-r$, $\kappa_2=c_x-v\in K$ with $\omega(\kappa_1,\kappa_2)=-\omega(c_z,c_x)$. Every horizon, layout and prime $q$; no E-iso, terminality or arming. | conditional exploratory (outside the preregistered verdict): proved | [A] |
| H3 | (A2 ⇐) At horizon 1, $g\in K$ and $h=k u_m+\sum_{l\ne m}A_{cl}u_l\in K$ give $D=V=1$. An arbitrary $\omega$-conjugate pair of meter functionals in $K$ does not. | conditional exploratory (outside the preregistered verdict): proved for $(g,h)$; the plan's wording fails | [A] |
| H4 | (A3) RC-A and RC-P2(O): JSB refuted on the both-slices access that D1 and C-MENU adopt; JSB holds on current-slice access; which access applies is open (S-L7). RC-E: JSB holds (null class). RC-P2(E): reserved pending PUR review. | conditional exploratory (outside the preregistered verdict): per class and access | [A], [O] |
| H5 | (A4) Isotropy of $K$ is sufficient for JSB on every class (A2 ⇒). DA, and DA ∧ NR on RC-P2(O), are sufficient; the unrestricted classes violate JSB. DA is not necessary. An exact characterization is open. | conditional exploratory (outside the preregistered verdict): sufficient conditions proved | [A] |
| H6 | (B0) Reads as read-time choices of fixed regions are well-defined functionals; an x read at $t$ is a z read at $t-1$. The native three-read law with neighbours carried is open: it falls under retained histories, outside A2 (⇒). | conditional exploratory (outside the preregistered verdict): B0 well defined; native law open | [A], [C] |
| H7 | (B1, B3) Under SA-1(a′) and E-iso: a class-A meter conditioned on $v_m$ only restores; a class-A meter conditioned on both slots gives "not restored up to a known offset"; SA-1(c) restores. Repeatability holds; comparing $r_1$ with $r_3$ needs SA-1(b) or E-iso decoupling. | conditional exploratory (outside the preregistered verdict): conditional | [A], [C] |
| H8 | (D1) At unit coefficient, on $\mathbb Z$ and rings, a two-site difference travels with width 2; a single-site current difference over $\mathbb F_2$ has width $2t+1$. Growth is not a property of the rule. Local carriers on $\mathbb Z^d$, $d\ge2$: open. | preregistered: counterexample; open for $d\ge2$ | [A] |
| H9 | (D2) The branch difference is $\varphi^t(\iota_\Sigma\delta)$ whatever the marker holds (S-C4a); no spreading property separates record from path carriers. | preregistered: closed route | [C], [A] |

## Node A. The joint-spread bound

**Notation [A].** Functionals on (xiii)'s phase space are rows $f=(f_1\,|\,f_2)$ on (previous | current); $\omega(f,f')=f_1\cdot f'_2-f_2\cdot f'_1$, preserved by pullback under $\varphi^t$ when $A=A^{\mathsf T}$ (AW-MR5; S-L7). One step: $v_j(t+1)=u_j(t)$, $u_j(t+1)=\sum_lA_{jl}u_l(t)-v_j(t)$. Carrier site $c$, $c_z=(0|e_c)$, $c_x=(e_c|0)$, $\beta=\omega(c_z,c_x)=-1$. A coset ready law has knowledge $K$ (functionals with determined values). For coset laws, $D=1$ iff $c_z\in K+R$ and $V=1$ iff $c_x\in K+V$, where $R$, $V$ are the pullbacks of the functionals of $O$ and of $R_V$ at the read tick ($q$ prime). $K$ is carrier-free if no element has a component on $c$; then $\omega(\kappa,c_z)=\omega(\kappa,c_x)=0$ for $\kappa\in K$.

**Input table (node A).**

| Input | Class |
|---|---|
| linear (xiii), symmetric $A$, no self-term (xi) | ledger |
| ring $n\ge4$, $q\in\{2,3\}$; simple-cubic instance | ring: chosen layout of PLAN §5 (not ledger (x)); simple-cubic: ledger (x) |
| measure: uniform, conditioned | ledger (iv) |
| setting mechanism | class A: a condition on $O$'s initial configuration (D1-forced, [O]); P2 selection on records (D1-forced, [O]); $h_0\le2$ chosen |
| slices fixed by a setting or selection | access choice: both slices (D1's configuration, C-MENU's `classA_records_N`) or current slice (S-L7, SM:252); not fixed by the sources (S-L7) |
| contact mechanism | native always-on coupling (S-C1); no SA-1(a′), no E-iso, no terminality |
| access to $R_V$ | both slices at one tick; single-slice variant reported |
| retention conventions | chosen |

**A1(b). Native contact identity (gate). Check: exact algebra [A].** At tick 1, $u_m(1)=k\,u_c(0)+g$ with $g=(-e_m\,|\,\sum_{l\ne c}A_{ml}e_l)$, $k=A_{mc}=A_{cm}$ a unit. Let $K$ be carrier-free and $m$ the only site of $O$ adjacent to $c$. Among $O$'s tick-1 functionals only $u_m(1)$ involves $c_z$, so $c_z\in K+P_O(1)$ forces its coefficient to be $k^{-1}$: $D=1$ iff $g\in K+P'_O$, with $P'_O$ the span of $O$'s other tick-1 functionals. The carrier's update is $u_c(1)=k\,u_m(0)+\sum_{l\ne m}A_{cl}u_l(0)-v_c(0)$, so the kick from the meter is $k\,u_m$. $\omega(g,(0|e_m))=(-e_m)\cdot e_m=-1$; the neighbour terms of $g$ are current-slice and commute with $u_m$. Literal clause: with $K=\mathrm{span}\{g\}$, $O=\{m\}$ and a neighbour $l\ne c$ of $m$ with $l\notin O$, $c_z=k^{-1}(u_m(1)-g)$ gives $D=1$, while $v_m\notin K+R$ because isolating it needs $u_l(0)$. So "readable only if $v_m$ is known" fails; the record needs the combination $g$. Verdict: **the literal clause fails; under the frozen stop rule nodes A and B stop here (preregistered verdict).** The g-form is proved. What follows in nodes A and B is conditional exploratory, outside the preregistered verdict.

**A1(a). Fixture translation (analogy; conditional exploratory). Check: written comparison [A].** In the action–angle contact (WP; first unit N3) the marker angle records $I_R$ and is readable iff its initial angle is narrow (the role of $g$); the marker action $I_M$ sets the kick (the role of $u_m$); $\{\theta,I\}=1$ corresponds to $\omega(g,u_m)=-1$. The fixture's contact is conditional and nonlinear, excluded natively by S-C1. Verdict: analogy; no verdict transfers (K8).

**A2 (⇒) (conditional exploratory). Check: proof [A].** Write $c_z=\kappa_1+r$, $c_x=\kappa_2+v$ with $\kappa_i\in K$, $r\in R$, $v\in V$. $O\cap R_V=\emptyset$ at the common read tick gives $\omega(r,v)=0$. Then $\beta=\omega(\kappa_1,c_x)+\omega(r,c_x)=\omega(r,c_x)=\omega(r,\kappa_2)$, and $\omega(\kappa_1,\kappa_2)=\omega(c_z,\kappa_2)-\omega(r,\kappa_2)=-\beta$. So $K$ is not isotropic, with the explicit pair. The proof uses symplecticity (for $\omega(r,v)=0$), carrier-freeness, and records equal to each party's configuration at one tick; no E-iso, terminality or armed contact. Each $\kappa_i$ is the carrier functional corrected by its own party's reads ($\kappa_1=c_z-r$, $r\in R$; $\kappa_2=c_x-v$, $v\in V$). At horizon 1 only, $\kappa_1$ and $\kappa_2$ are multiples of $g$ and $h$ up to those reads. Status: **proved**.

**A2 (⇐) (conditional exploratory). Check: proof and counterexample [A].** If $g\in K$, $h:=k u_m(0)+\sum_{l\ne m}A_{cl}u_l(0)\in K$, $m\in O$, $c\in R_V$, then $O$ reads $u_m(1)$ and obtains $c_z=k^{-1}(u_m(1)-g)$, and $R_V$ reads $u_c(1)=h-c_x$; $D=V=1$. Counterexample to the plan's wording ("an $\omega$-conjugate pair among the meter functionals"): $K=\{u_m,v_m\}$ with a neighbour $l\ne c$ of $m$, $l\notin O$, and no read of $O$ determining $u_l(0)$, leaves $g$ undetermined, so $D=0$ at tick 1. Status: **proved for $(g,h)$; false for an arbitrary conjugate pair.** Later nodes use (⇒) in general and (⇐) for $(g,h)$.

*Postdictions [A from C].* K2, A1-law under SA-1 with E-iso (A1 §4.4): each meter has $v$ known, $u$ uniform, so a read records its functional and shifts the conjugate by the uniform $u$. Preparation X read gives $r_0=x$, $z$ randomized. Then: (0,0) $r_1=z$, $r_2=z$: $\tfrac14[r_2=r_1]$; (0,1) $r_1=z$, $x$ shifted by $w_1$, $r_2$ uniform: $\tfrac18$ each; (1,0) $r_1=x=r_0$, $r_2$ reads the randomized $z$: $\tfrac14[r_1=r_0]$; (1,1) $r_1=r_2=x=r_0$: $\tfrac12[r_1=r_0][r_2=r_0]$. All four rows agree with A1-law; $K$ isotropic (A1 Lemma 3) and A2 (⇒) give $D=1\Rightarrow V=0$. A1-C C4: both slots known with E-iso puts $g$ and $h$ in $K$, so $D=V=1$ and the four sharp points are distinguishable. A1-C C9: with a retained registered record and a later read of the kick, an isotropic supply yields knowledge of both carrier slots; so A2 (⇒)'s hypothesis that records are configurations at one tick is needed and is not removable without further argument. Whether retention yields $D=V=1$ for the separate-reader $V$ is open.

*Controls (paper).* K1: arithmetic in $\mathbb Z_q$; symplecticity from AW-MR5, A1 §4.1. K3 required: copy-only ($u_m'=k u_c-v_m$, $u_c'=-v_c$) with $K=\{v_m\}$, isotropic, gives $D=V=1$, so (⇒) fails there (green). K3 supplementary: for $A\ne A^{\mathsf T}$, $\omega(r,v)=0$ is unavailable and the proof does not go through (green). K4: as C4 above. K5: $D$, $V$ in A3 are computed from the update, not from the isotropy criterion. K6: the tick is invariant under $c\leftrightarrow m$, which exchanges the record functional ($v_c$ for $v_m$) and the kick $k u_c$ (green).

**A3. Native ready classes (conditional exploratory). Check: exhibited instances and proofs [A].**

*RC-A, ring.* PLAN §5 ring, $n\ge4$, Main's update ($q=2$) or unit coefficients at $q=3$; $c=0$, $m=1$, $O=\{1,2\}$, $R_V=\{n-1,0\}$ fixed before evaluation; the class-A setting fixes $(v_1,u_1)$; under (iv) the carrier is uniform and independent. Tick 1: $u_1(1)=u_0(0)+u_2(0)-v_1(0)$ and $v_2(1)=u_2(0)$, so $D=1$; $u_0(1)=u_{n-1}(0)+u_1(0)-v_0(0)$ and $v_{n-1}(1)=u_{n-1}(0)$, so $V=1$ with $O$'s setting. A2 check: $\kappa_1=(e_1|0)=v_1$, $\kappa_2=(0|e_1)=u_1$, $\omega=1=-\beta$. $R_V$ contains $\Sigma$'s forward sites at tick 1 except $m$, which §5 excludes as $A$. Single-slice variant ($O=\{n-1,1,2\}$, $R_V=\{0\}$ on the current slice): $D=V=1$, but $R_V$ then omits site $n-1$, a forward site of $\Sigma$ at tick 1, so the variant meets §5 only if "forward sites" means the carrier's own site; on the cone reading it is not admissible.

*RC-A, simple-cubic (ledger (x)), unit coefficients, any prime $q$.* $O\supseteq\{m\}\cup N(m)\setminus\{c\}$, $R_V\supseteq\{c\}\cup N(c)\setminus\{m\}$. These are disjoint: a common element would be a common neighbour of the adjacent sites $c,m$, and the cubic graph has no triangles; $m\notin R_V$, $c\notin O$. The setting fixes $(v_m,u_m)$ only. Tick 1: $u_m(1)=u_c(0)+\sum_{l\in N(m)\setminus c}u_l(0)-v_m(0)$ with $u_l(0)=v_l(1)$ read in $O$: $D=1$. $u_c(1)=u_m(0)+\sum_{l\in N(c)\setminus m}u_l(0)-v_c(0)$ with $u_l(0)=v_l(1)$ read in $R_V$ and $u_m(0)$ from the setting: $V=1$.

Verdict for RC-A: **JSB refuted on the both-slices access**, at the ring layouts (chosen, §5) and on the simple-cubic graph, horizon 1; only $m$ needs both slices fixed. Both-slices access is the reading D1 adopts ("a setting is a condition on $O$'s initial configuration", 01-R-SEL D1 table, [O]) and C-MENU implements (`classA_records_N`, check_native_mechanism.py at `982cba20`: "the tick-0 setting is the whole R configuration (previous and current of each R cell"), [O]). MR★ S-L7: "Which slices the access reads is not fixed by the sources. SM's companion realization takes the current field as visible and the retarded register as hidden (SM:252). So the answer is conditional on the declared access." On current-slice access JSB holds (RC-A′). Which access applies is open. Theorem S route: H-AR, MP-0b or (V-ii-H), heralds and C-PM are chosen, so by that route alone the class is "non-isotropic reachable conditional on H-AR, MP-0b or (V-ii-H), heralds, C-PM"; the instances do not use them.

*RC-P2(O).* $D$ and $V$ refer to $\Sigma$'s value at the selection tick $h\le2$. The uniform measure is invariant, so the tick-$h$ state is uniform, and selecting on $O$'s tick-$h$ site states leaves the carrier at tick $h$ uniform and independent; the RC-A instance shifted by $h$ gives $D=V=1$. On current-slice records, selection at ticks $h-1$ and $h$ jointly is the same event ($v(h)=u(h-1)$). Verdict: **refuted on the both-slices access, or on current-slice access with a retained earlier record**; JSB holds on current-slice access without retention.

*RC-A′ (conditional class).* Current-slice conditions at tick 0 give isotropic $K$ (S-L7); by A2 (⇒) $D=V=1$ is excluded at every horizon and layout. Verdict: **isotropic conditional on declared access**.

*RC-E.* $K$ holds nothing on the meter, so $g$ is undetermined and $D=0$ via that meter (A1(b)). Verdict: **isotropic** (null class). Pressure test: no E-iso or terminality; neighbours carried; under a history convention $O$'s initial configuration becomes a record and the class becomes RC-A, so the verdict holds for records equal to the configuration at one tick.

*RC-P2(E) (reserved pending PUR review; conditional on PUR N1–N2, G1(ii) unreviewed, C2 unrun).* PUR §2.6 at `dad1345c`: "Suppose the conditioning is on $c$ alone, with $s$ distributed by the measure. … This count is $1$ for every $e$ whenever $A_t$ is invertible, and a symplectic $A_t$ is invertible." With records equal to the present configuration only, RC-P2(E) on PUR's isotropic cases is therefore the null class: JSB holds. With a known $s$ (PUR §2.6 sources (a)–(e): supplied site, Theorem S heralding, a class-A setting, the visible past through H-PREP, a separate memory, the last "not proved either way"), PUR §0 N2 gives: "On the unit-coefficient simple-cubic graph (ledger (x)), for a single-site observer: • $q=2$: from ledger posits, with the value group read from (xiii)'s displayed instance, on $t\in\{2,3,4,5\}$; • $q=3$: conditional on the chosen value group $\mathbb Z_3$, on $t\in\{2,3,4,5\}$." and "On the one-dimensional chain, a chosen layout that is not ledger (x), a single site is isotropic at every odd $t$ for every $q$. This case is structural." The chain result is the one relevant to the ring layouts of §5. A2 (⇒) does not then give JSB, because $K$ also holds $s$ and $O$'s present configuration, both slices of $O$, and $D=V=1$ is reachable through $O$'s own cells (RC-P2(O)). Non-isotropic $E$-knowledge refutes JSB only if it contains $(g,h)$ for an adjacent meter–carrier pair (A2 ⇐), which PUR does not compute. The plan's rule "if PUR confirms the forecast, JSB is refuted directly" is stronger than A2 supports. No verdict.

**A4. Which items carry isotropy (conditional exploratory). Check: proofs and instances on one layout [A].** Sufficient: isotropy of $K$ for every class (A2 ⇒); in particular (DA), current-slice conditions, on RC-A, and (DA) ∧ (NR), no retained earlier record in the selection, on RC-P2(O). Violating: the unrestricted classes (RC-A, RC-P2(O) on both-slices access, and RC-P2(O) with retention), by the A3 instances on the same layouts. Not necessary: conditions on at most one slice per site, of either slice (for example the previous slice), give isotropic $K$ and so JSB without (DA); more generally any isotropic condition space does. SA-1(b), E-iso and SA-1(a′) are not used by A2 (⇒); SA-1(c) is one isotropic case; Theorem S's hypotheses produce non-isotropy; the PREP-R budget prices a fully held cell at $2\log_2q$ bits and excludes nothing. Verdict: **sufficient conditions as stated; an exact characterization of JSB is open**, as is JSB for read records under a history convention (MP-0b).

**Node A findings** (conditional exploratory, outside the preregistered verdict, which is the stop at A1(b)).

| Row | Recorded as |
|---|---|
| Definiteness | fixed background; not decided |
| Knowledge | RC-A, RC-P2(O): non-isotropic reachable on both-slices access, isotropic on current-slice access without retention; RC-E: isotropic (null); RC-P2(E): reserved pending PUR review |
| Capability | RC-A ready classes exist as class-A conditions, RC-P2(O) as selections at $h\le2$; renewability: B2 (reserved) |
| Quantum uncertainty | not decided; JSB where it holds is of Spekkens type |

**Classical distinction (A).** On both-slices access, RC-A and RC-P2(O) sit with ordinary classical HIR, and native complementarity is closed there. On current-slice access JSB holds and is of Spekkens type. The access is what H-ARCH would have to fix; fixing it is not proposed here and would be judged under §A.29.

## Node B. Stern–Gerlach

Preregistered verdict: stopped at the A1(b) gate. B0–B3 below are conditional exploratory results, outside that verdict.

**B0. Check: exact algebra [A], with S-C1, S-C4b [C].** With the always-on coupling, a read of a fixed region at a chosen tick is a well-defined functional of the initial state, so z and x reads by read-time choice are well defined. An x read at tick $t$ ($v_c(t)=u_c(t-1)$) is a z read at $t-1$. Between reads, $u_c(t+2)=((A^2)_{cc}-1)u_c(t)+\sum_{l}A_{cl}\big(\sum_{j\ne c}A_{lj}u_j(t)-v_l(t)\big)$, so the carrier's z value carries the neighbours' backgrounds; no local linear quantity is conserved (S-C4b). The native three-read law, with fixed regions read at $t$, $t+1$, $t+2$ and neighbours carried, is a law of retained histories, which A2 (⇒) does not cover. Finding (conditional exploratory): **reads well defined; the native three-read law is open.** B1 and B3 are evaluated in the frame of SA-1(a′) and E-iso (A1-set), and every row below carries that condition. Input table: setting = tick parity of an armed contact (SA-1(a′), chosen); contact = armed single tick with E-iso (chosen); meters as labelled per row.

**B1. Check: derivation from the armed E-iso tick (A1 §4.1–4.2) with A2 [A].** A z read at an even tick with a meter whose $v_m$ is known records $z$ and shifts $x$ by $u_m$; the x read shifts $z$ by the middle meter's $u_{m'}$; $r_3=z+u_{m'}$.

| Meter class (middle read) | Law at the third read | Label |
|---|---|---|
| class A, condition on $v_m$ only ($u_m$ uniform under (iv)) | $P(r_3=r_1)=1/q$: restored | native disturbance; conditional on SA-1(a′), E-iso |
| class A, condition on both slots | $r_3=r_1+u_{m'}$, $u_{m'}$ known: not restored up to a known offset | native meter; conditional on SA-1(a′), E-iso |
| RC-P2(O) | as class A, both members | as class A |
| RC-A′, condition one tick earlier ($v_m(t)=u_m(t-1)$) | restored | chosen access (neither native nor supplied) |
| SA-1(c) | restored; restates A1-law | supplied-meter disturbance |
| RC-E | middle read has $D=0$; protocol condition unmet | — |
| RC-P2(E) | reserved pending PUR review | — |

Postdictions: A1-law rows (K2 above) and OA-1 T-M (Z then X uniform) are reproduced by the SA-1(c) and $v_m$-only rows. K7: in the Spekkens toy bit an X-known state read in Z gives a uniform outcome and randomizes $x$, the next X read randomizes $z$, so $r_3$ is uniform given $r_1$: restored, the epistemically restricted classical case. On both-slices access, class A contains a meter whose sequential read at $D=1$ leaves the earlier z value intact up to a known offset, which quantum theory excludes for every apparatus.

**B2. Renewability (reserved pending PUR review; conditional on PUR G1(ii) unreviewed, C2 unrun).** Each restoring read consumes one meter with $g$ known and $u_m$ unknown. PUR §0 G1(ii) at `dad1345c`: "The per-cell condition of SA-1(c) is not derived on any class." It is excluded at $t=2$ for every coupled layout and for single sites in its cases (b), (c); open for multi-site observers at $t\ge3$. Conditionally, complement conditioning does not renew per-cell half-known meters on those classes. Restoration needs only $g$ known and $h$ unknown for the meter used, not the per-cell form; whether non-per-cell knowledge supplies that is not computed. Class-A meters in $O$ are renewable only up to $O$'s finite capacity (xv); P2 reselection costs $\log_2q$ bits per meter (PREP-R). No verdict.

**B3. Check: exact algebra under SA-1(a′), E-iso [A].** z then z: the kick enters $x$ only, so $r_2=r_1$ with certainty for every meter with readable record (A1-law row (0,0)). The $r_1$–$r_3$ comparison spans at least two ticks; a single-cell record in the free field is not confined beyond $2w+1=3$ slices (S-C4a), so holding it needs SA-1(b) or E-iso decoupling. Verdict: **holds only under SA-1(a′) and E-iso, with SA-1(b) or E-iso decoupling for the held record**.

**Classical distinction (B).** On both-slices access, class A with both slots known gives "not restored up to a known offset", with ordinary classical HIR; the $v_m$-only meter's "restored" distinguishes the native class from unrestricted HIR only as a member of a class that also contains disturbance-free reads. All B rows carry SA-1(a′) and E-iso.

## C. Wigner's friend: deferred. Not run.

## Node D (bounded)

**D1. Check: exact algebra on $\mathbb Z$ and rings [A].** At unit coefficient ($u_{t+1}(i)=u_t(i-1)+u_t(i+1)-u_{t-1}(i)$, any $q$), $u_t=\delta_t$ is a solution: at $i=t+1$ the right side is $1$; at $i=t-1$ it is $1-1=0$. The difference from $\Sigma=\{-1,0\}$ with $\delta=$ (previous at $-1$, current at $0$) has support $\{t-1,t\}$ at every $t$: width 2 below recurrence (S-L6), consistent with S-L4 (it leaves every fixed slab), and fully readable by every fixed observer of width 2 that it passes, within $n$ ticks on a ring. Over $\mathbb F_2$ the single-site current difference has $u_t=\sum_{|j|\le t,\,j\equiv t}\delta_j$ (induction), width $2t+1$. Over $\mathbb F_2$ on tori of any $d$ and side $\ge3$, a transverse plane front travels without spreading (the $2(d-1)$ transverse terms vanish mod 2); its carrier is a whole plane. Verdict: **counterexample: growth is not a property of the rule**; for local carriers on $\mathbb Z^d$, $d\ge2$, **open**.

**D2. Check: S-L1, S-C4a [C].** Two branches differing by $\delta$ in $\Sigma$ differ at $t$ by $\varphi^t(\iota_\Sigma\delta)$, whatever every other region holds; marked and unmarked runs have the same difference vector, and record and path carriers are components of one vector on different regions. K9: any spreading property evaluates identically on the particle's own path difference: non-discriminating. K10: a single-carrier marker at a site adjacent to an observer, or the D1 pulse when it occupies a width-2 observer, is determined by that observer's both-slice read at that tick, so the criterion reports it erasable (green). Verdict: **closed route**, as stated in advance.

## Fixed-point pass

Re-examined A1–D2. Candidate: class A conditioned on $v_m$ alone yields a half-known cell under (iv), the existence part of SA-1(c), while on both-slices access class A also yields sharp cells, against SA-1(c)'s exclusion clause; this restates H4 and H7. No further NEW finding. Stop.

## Productivity classification

| Finding | Class | Gem? | Reason |
|---|---|---|---|
| H4 RC-A, RC-P2(O) (conditional exploratory) | BORDERLINE / ELABORATING | borderline | Its content is A1-kick, A1-C C4 (DESIGN.md 677) and S-L7 applied to class A, with native neighbours and always-on contact. It reduces the first unit's N13 for RC-A and RC-P2(O) to slice access. |
| H2, H3 (A2) (conditional exploratory) | ELABORATING | yes | Extends A1 Lemma 3 and S-L7 to the native always-on contact at every horizon and layout; exposes that the plan's (⇐) needs $(g,h)$. Parallels the closure of epistricted theories under symplectic maps [L]. |
| H0, H1 (A1(b)) | ELABORATING | no | A1-tick with neighbours carried; its literal-clause counterexample stops nodes A and B (preregistered). |
| H5 (A4) (conditional exploratory) | ELABORATING | no | Sufficient conditions; necessity of DA refuted; characterization open. |
| H8 (D1) (preregistered) | ELABORATING | yes, borderline | No confinement (S-L4) does not imply dispersal; bears on the first unit F8's reach candidate. |
| H6, H7 (conditional exploratory) | CONFIRMING | no | B1 and B3 restate A1-law and C4 for class-A meters under the same chosen items. |
| H9 (D2) (preregistered) | CONFIRMING | no | D2 restates S-C4a. |

**Assumption-watch.** (AW-3) Any native complementarity claim states the slice access of its setting or selection class; D1's wording and C-MENU's code adopt both slices, S-L7 leaves the access open. (AW-4) A sequential-read claim on the native rule states its contact (switched or always-on) and whether its law uses retained histories. (AW-5) PUR §2.6's known $s$ and this record's (NR) are one item: retention is what makes complement knowledge (PUR) and own-cell non-isotropy (RC-P2(O)) available.

## Invariant checkpoints

| Invariant | Checkpoint |
|---|---|
| No premise adopted | input tables at node A and B0; DA, NR, SA-1(a′), E-iso, SA-1(b), slice access, H-PREP listed as chosen or open |
| No computation | none run; authority above |
| Decision rules unchanged | `git diff e36d3f335 45277fb35 -- PLAN.md` empty |
| Postdictions before verdicts | A2 (A1-law four rows, C4, C9), B1 (A1-law, T-M) |
| Native, supplied and chosen-access disturbance apart | B1 label column |
| PUR-dependent reserved | RC-P2(E), B2 |
| No C-MENU overlap | no regime, POM, LP or T3 output; C-MENU N3(d) not available, both slice accesses evaluated |
| §A.34 | A2 directions carry separate statuses; A4 states sufficient conditions only |
| Diff scope | this file only |

## Off-`main` references (§A.42 item 8)

| Ref | Used by | Classification |
|---|---|---|
| PLAN.md (this directory; branch `research/measurement-interaction-914-20261205`, `45277fb3`) | decision rules, definitions of $D$, $V$, $R_V$ | support off `main` (lands with this record) |
| First unit `measurement-interaction-914-20261205/RESULT.md` (`e6a379de9`, head `45277fb3`) | F-labels, N13 | provenance |
| D1 (`regime-selection-914-20261205/01-R-SEL-RESULT.md`, `251c85b0`, #1757): class A and P2 forced | A3, A4, B1 | support off `main` (gap until #1757 lands or the classification is restated with its argument) |
| C-MENU `check_native_mechanism.py` (`982cba20`), `classA_records_N` | both-slices access attribution (A3) | support off `main` for the attribution |
| CA (`c-menu-and-native-mechanism-914-20261204/01-C-MENU-PLAN.md`, `789e684a`) | class A wording | provenance |
| PUR result (`pur-sourcing-914-20261205/RESULT.md`, `dad1345c`) and PUR-P (`27657ed6`) | RC-P2(E), B2 | support off `main` for reserved branches only |
| H-ARCH statement (`purification-914-20261205/RESULT.md`, `3e089db6`, #1758) | goal context | provenance |
| Owner record #914 comment 7435271057 | authority | provenance; quoted above |

## Open question

Slice access of class A and P2 (S-L7): which access is physically native is not decided. On both-slices access RC-A and RC-P2(O) violate JSB (the counterexample of A3 stands); current-slice access without retention is a sufficient condition for the tested knowledge restriction, not a necessary one (A4).

## Not established

- Every [A] item, pending independent review.
- RC-P2(E) and B2: reserved pending PUR review and PUR's C2.
- The native three-read law; JSB under a history convention for read records; an exact characterization of JSB; local carriers in D1 for $d\ge2$.
