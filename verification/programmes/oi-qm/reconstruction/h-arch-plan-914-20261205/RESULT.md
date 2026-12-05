# H-ARCH remaining questions: result (paper-only)

**Authority.** Owner decision #914 comment 7435271057 (owner `amaybaum`, 2026-12-05, about 08:55Z), as relayed to the executing session by the coordinating session: paper-only execution of [PLAN.md](PLAN.md) at `45277fb3`, with its stated qualifications and dependencies; no computation; no adoption of a foundational premise. The verbatim text of that comment is not quoted here, because this session had no read access to it; the quotation is to be inserted from the record before landing (§A.42 item 7). No computation, enumeration, probe, script or Lean build was run. No premise is proposed for adoption. Every gate, hold, deferral and posit-ledger entry is unchanged. Physical measurement sourcing remains **NOT PASSED**.

**Decision rules.** PLAN.md is unchanged: `git diff e36d3f335 45277fb35 -- PLAN.md` is empty, so §§4–6 are as frozen at `e36d3f335`.

**Review status and layers.** [A] is a derivation on paper by the author of this record, exact algebra over $\mathbb Z_q$ ($q$ prime), and is **unreviewed**. [C] is a corpus record as cited at the line given in PLAN §3. [O] is an off-`main` record (table at the end). [L] is literature recalled, not re-read. No item has kernel, exhaustive or numerical support.

**Node count.** The stop rule's budget ("ten nodes including the fixed-point pass") is read as counting PLAN §6's nodes A, B and D (D limited to D1, D2) and the fixed-point pass: five nodes. Read instead as counting sub-questions, the budget would end before D1. This reading is for the owner to confirm.

**PUR.** PUR's result exists (`pur-sourcing-914-20261205/RESULT.md`, branch `research/pur-plan-914-20261205` at `1b1b5e94`; [O], unreviewed [A]; its control C2 unrun). RC-P2(E) and B2 use only its §0 verdicts and its §2.6, are conditional on PUR N1–N2 and G1(ii) **as unreviewed and with C2 unrun**, and carry **reserved pending PUR review**: no physical verdict is given for them.

## Summary

| # | Finding | Status | Layer |
|---|---|---|---|
| H1 | (A1(b)) In the linear instance with symmetric coupling and arbitrary neighbourhood, the record of carrier $c$ in meter $m$ at the next tick is readable iff the functional $g=-v_m+\sum_{l\ne c}A_{ml}u_l$ is known (modulo $O$'s other reads); the kick on the carrier is $k\,u_m$; $\omega(g,u_m)=-1$ for every neighbourhood. Knowing $v_m$ alone suffices only when $m$'s other neighbours are known (E-iso). | proved | [A] |
| H2 | (A2 ⇒) For coset ready laws with carrier-free knowledge $K$, if $D=V=1$ for a carrier pair with $\omega(c_z,c_x)=\beta\ne0$, with $O$ and $R_V$ disjoint and read at one common tick, then $K$ contains $\kappa_1=c_z-r$, $\kappa_2=c_x-v$ with $\omega(\kappa_1,\kappa_2)=-\beta$. Every horizon, layout and prime $q$; no E-iso, terminality or arming. | proved | [A] |
| H3 | (A2 ⇐) At one tick, $g\in K$ and $k u_m+\sum_{l\ne m}A_{cl}u_l\in K$ give $D=V=1$. An arbitrary $\omega$-conjugate pair of meter functionals in $K$ does not (counterexample). | proved; the plan's literal (⇐) fails | [A] |
| H4 | (A3) RC-A: JSB refuted at ring layouts $n\ge4$, $q\in\{2,3\}$, horizon 1, with inputs ledger and D1-forced only; the refutation uses the reading that a class-A setting may condition the full (xiii) site state of $O$. RC-P2(O): refuted on the same reading, or with selection on current-slice records at two consecutive ticks. RC-A′: JSB holds conditional on declared current-slice access. RC-E: JSB holds (null class). RC-P2(E): reserved pending PUR review. | per class | [A], [O] |
| H5 | (A4) On RC-A, JSB ⇔ (DA) declared current-slice access for the setting. On RC-P2(O), JSB ⇔ (DA) ∧ (NR) no retained earlier record in the selection. Each conjunct is chosen. Behaviour under a history convention (MP-0b) for the read records is open. | proved per direction | [A] |
| H6 | (B0) Natively there are no separate z and x reads of one persistent carrier quantity: an x read at tick $t$ is a z read at $t-1$; adjacent meters are coupled at every tick; the carrier's current value after two ticks is $u_c(t)$ plus the backgrounds of both neighbours. B0 fails; every B row is conditional on SA-1(a′) and E-iso. | B0 fails | [A], [C] |
| H7 | (B1, B3) Under SA-1(a′) and E-iso: a class-A meter conditioned on $v_m$ only restores randomness (native disturbance); a class-A meter conditioned on both slots gives $r_3=r_1$ after a known offset, a read without disturbance; SA-1(c) restores (supplied-meter disturbance; restates A1-law). Repeatability holds; comparing $r_1$ with $r_3$ needs a record held beyond S-C4a's bound, so SA-1(b) or E-iso decoupling. | conditional | [A], [C] |
| H8 | (D1) No universal growth of the branch difference: on $\mathbb Z$ and on rings, at unit coefficient for every $q$, a two-site difference travels as a pulse of width 2 below recurrence and passes every fixed observer; a single-site current difference over $\mathbb F_2$ has width $2t+1$. Local carriers on $\mathbb Z^d$, $d\ge2$: open. | counterexample; open for $d\ge2$ | [A] |
| H9 | (D2) No spreading property separates record carriers from path carriers: the branch difference is $\varphi^t(\iota_\Sigma\delta)$ whatever the marker holds (S-C4a). K9 closes the route. | closed route | [C], [A] |

## Node A. The joint-spread bound

**Notation [A].** Functionals on the phase space of (xiii) are rows $f=(f_1\,|\,f_2)$ on (previous | current); $\omega(f,f')=f_1\cdot f'_2-f_2\cdot f'_1$, preserved by pullback under $\varphi^t$ when $A=A^{\mathsf T}$ (AW-MR5; S-L7). One step: $v_j(t+1)=u_j(t)$, $u_j(t+1)=\sum_lA_{jl}u_l(t)-v_j(t)$. Carrier site $c$, $c_z=(0|e_c)$, $c_x=(e_c|0)$, $\beta=\omega(c_z,c_x)=-1$. A coset ready law has knowledge $K$ (functionals with determined values). For coset laws, $D=1$ iff $c_z\in K+R$ and $V=1$ iff $c_x\in K+V$, where $R$ and $V$ are the pullbacks of the functionals of $O$ and of $R_V$ at the read tick ($q$ prime). $K$ is carrier-free if no element has a component on $c$; then $\omega(\kappa,c_z)=\omega(\kappa,c_x)=0$ for $\kappa\in K$.

**Input table (all of node A).**

| Input | Class |
|---|---|
| linear (xiii), symmetric $A$, no self-term (xi), finite ring | ledger; $n$, $q$ fix the §5 layout |
| measure: uniform, conditioned | ledger (iv) |
| setting mechanism | class A: condition on $O$'s initial configuration (D1-forced, [O]); P2 selection on records (D1-forced, [O]); $h_0\le2$ chosen |
| contact mechanism | native always-on coupling (S-C1); no SA-1(a′), no E-iso, no terminality |
| access to $R_V$ | both slices at one tick; single-slice variant reported |
| declared current-slice access (RC-A′), retention conventions | chosen |

**A1(b). Native contact identity (gate). Check: exact algebra [A].** At tick 1, $u_m(1)=k\,u_c(0)+g$ with $g=(-e_m\,|\,\sum_{l\ne c}A_{ml}e_l)$, $k=A_{mc}=A_{cm}$ a unit. If $K$ is carrier-free, $c_z\in K+P_O(1)$ forces the coefficient of $u_m(1)$ to be $k^{-1}$ (only $u_m(1)$ among $O$'s tick-1 functionals involves $c_z$, when $m$ is $O$'s only site adjacent to $c$), hence $D=1$ iff $g\in K+P'_O$, $P'_O$ the span of $O$'s other tick-1 functionals. The carrier's update $u_c(1)=k\,u_m(0)+\sum_{l\ne m}A_{cl}u_l(0)-v_c(0)$: the kick from the meter is $k\,u_m$. $\omega(g,(0|e_m))=(-e_m)\cdot e_m=-1$; the neighbour terms of $g$ lie in the current slice and commute with $u_m$. Verdict: **proved**, in the form with neighbour contributions carried: the record needs the combination $g$, not $v_m$ alone. The gate passes; A and B proceed.

**A1(a). Fixture translation (analogy). Check: written comparison [A].** In the action–angle contact (WP; first unit N3) the marker angle records $I_R$ and is readable iff its initial angle is narrow (the role of $g$); the marker action $I_M$ sets the kick (the role of $u_m$); $\{\theta,I\}=1$ corresponds to $\omega(g,u_m)=-1$. The fixture's contact is conditional and nonlinear, excluded natively by S-C1. Verdict: the correspondence holds as an analogy; no verdict transfers (K8).

**A2 (⇒). Check: proof [A].** Let $c_z=\kappa_1+r$, $c_x=\kappa_2+v$ with $\kappa_i\in K$, $r\in R$, $v\in V$, and $O\cap R_V=\emptyset$ at the common read tick, so $\omega(r,v)=0$. Then $\beta=\omega(\kappa_1,c_x)+\omega(r,c_x)=\omega(r,c_x)=\omega(r,\kappa_2)$, and $\omega(\kappa_1,\kappa_2)=\omega(c_z,\kappa_2)-\omega(r,\kappa_2)=0-\beta$. So $K$ is not isotropic, with the explicit pair. The proof uses symplecticity (for $\omega(r,v)=0$), carrier-freeness, and records equal to each party's configuration at one tick. It uses no E-iso, terminality or armed contact. At one tick, $\kappa_1$ and $\kappa_2$ are $g$ and $k u_m+\sum_{l\ne m}A_{cl}u_l$, each corrected by the other party's reads (and scaled). Status: **proved**.

**A2 (⇐). Check: proof and counterexample [A].** If $g\in K$ and $h:=k u_m(0)+\sum_{l\ne m}A_{cl}u_l(0)\in K$, $m\in O$, $c\in R_V$, then $O$ reads $u_m(1)$ and obtains $c_z=k^{-1}(u_m(1)-g)$; $R_V$ reads $u_c(1)=h-c_x$. So $D=V=1$. Counterexample to the plan's wording ("an $\omega$-conjugate pair among the meter functionals"): $K=\{u_m,v_m\}$ with an unknown neighbour $l\ne c$ of $m$ leaves $g$ unknown, so $D=0$ at tick 1. Status: **proved for the pair $(g,h)$; false for an arbitrary conjugate pair.** Later nodes use (⇒) in general and (⇐) for $(g,h)$.

*Postdictions, reproduced without adjustment [A from C].* A1-law: SA-1 meters have $K$ isotropic (A1 Lemma 3); by (⇒) $D=V=1$ is excluded and, values being in $\{0,1\}$, $D=1$ gives $V=0$; with E-iso, meter $(w,0)$ has $g=-v_m$ known and $h=k w$ unknown, so the z record is readable and $x$ is shifted by the uniform $w$: the rows (0,0) $[r_2=r_1]$ and (0,1) uniform. A1-C C4: both slots known with E-iso puts $g$ and $h$ in $K$, so $D=V=1$ and the four sharp points are distinguishable. A1-C C9 concerns $O$'s own sharpening of the post-read carrier, outside the plan's $V$ (separate reader); it is consistent with (⇒).

*Controls (paper).* K1: arithmetic in $\mathbb Z_q$; symplecticity from AW-MR5, A1 §4.1. K3 required: copy-only ($u_m'=k u_c-v_m$, $u_c'=-v_c$) with $K=\{v_m\}$, isotropic, gives $D=V=1$, so (⇒) fails there (green). K3 supplementary: for $A\ne A^{\mathsf T}$, $\omega(r,v)=0$ is not available and the proof does not go through (green). K4: as C4 above. K5: $D$, $V$ in A3 are computed from the update, not from the isotropy criterion. K6: the tick is invariant under $c\leftrightarrow m$, which exchanges $g$ (with $v_c$ in place of $v_m$) and the kick $k u_c$ (green).

**A3. Native ready classes. Check: exhibited instances and proofs [A].**

*RC-A.* Ring $n\ge4$, Main's update ($q=2$) or unit coefficients at $q=3$; carrier $c=0$, meter $m=1$, $O=\{1,2\}$, $R_V=\{n-1,0\}$ fixed before evaluation; the class-A setting fixes $O$'s initial site states $(v_1,u_1,v_2,u_2)$. Under (iv) the carrier is then uniform and independent. Tick 1: $u_1(1)=u_0(0)+u_2(0)-v_1(0)$, so $D=1$; $u_0(1)=u_{n-1}(0)+u_1(0)-v_0(0)$ and $v_{n-1}(1)=u_{n-1}(0)$, so $V=1$ with $O$'s setting. A2 check: $\kappa_1=(e_1|-e_2)$, $\kappa_2=(0|e_1)$, $\omega=1=-\beta$. Single-slice variant: with $O=\{n-1,1,2\}$ and $R_V=\{0\}$ read on the current slice, $D=V=1$ as well. Verdict: **non-isotropic reachable; JSB refuted** at these layouts, horizon 1. Every input is ledger or D1-forced. The refutation **depends on reading class A as admitting conditions on both slices**: D1 states "a setting is a condition on $O$'s initial configuration", and under (xiii) a site's configuration is its (previous, current) pair; restricting conditions to current slices is the declared access of S-L7, a chosen item. Theorem S route (as the plan requires): H-AR, MP-0b or (V-ii-H), heralds and C-PM are chosen (OA-2 §1.5 calls H-AR "a named restriction on the class of observers"; MP-0b is an interface convention), so by that route alone the class is "non-isotropic reachable conditional on H-AR, MP-0b or (V-ii-H), heralds, C-PM". The direct instance does not use them.

*RC-P2(O).* Selection on $O$'s configuration at tick $h\le2$: the uniform measure is invariant, so the tick-$h$ state is uniform and conditioning on $O$'s tick-$h$ site states leaves the carrier uniform and independent. The RC-A instance shifted by $h$ gives $D=V=1$. On current-slice records, selection at ticks $h-1$ and $h$ jointly is the same event ($v(h)=u(h-1)$). Verdict: **refuted**, on the both-slices reading or with a retained earlier current-slice record.

*RC-A′ (conditional class).* Current-slice conditions at tick 0 give isotropic $K$ (S-L7). By A2(⇒) $D=V=1$ is excluded for every horizon and layout. Verdict: **isotropic conditional on declared access** (never "forced").

*RC-E.* $K$ contains nothing on the meter, so $g$ is unknown and $D=0$ via that meter (A1(b)). Verdict: **isotropic** (null class). Pressure test: no E-iso, no terminality, neighbours carried; under a history convention $O$'s initial configuration becomes a record and the class becomes RC-A, so the verdict holds for records equal to the configuration at one tick.

*RC-P2(E) (reserved pending PUR review; conditional on PUR N1–N2, G1(ii) unreviewed, C2 unrun).* PUR §2.6: conditioning on the present configuration alone gives no knowledge of $E$ when $A_t$ is invertible. With records equal to the present configuration (no retention), RC-P2(E) is then the null class RC-E: JSB holds. With a retained record of the initial $s$ (H-PREP or a decoupled memory, both outside ledger and D1), PUR N2 gives isotropic $E$-knowledge on its class $K$ (single site, simple-cubic, $q\in\{2,3\}$, $t\in\{2,\dots,5\}$) and generically non-isotropic knowledge elsewhere. A2(⇒) does not then give JSB, because $K$ also holds $O$'s present configuration and the retained $s$, both slices of $O$, and $D=V=1$ is reachable through $O$'s own cells (RC-P2(O)). For meters in $E$ with reads outside $O$'s cone, the conditional reading is: isotropic $E$-knowledge excludes $D=V=1$ only if $O$'s own known functionals are $\omega$-orthogonal to both parties' reads, which is not shown; non-isotropic $E$-knowledge refutes JSB only if it contains $(g,h)$ for an adjacent meter–carrier pair (A2 ⇐), which PUR does not compute. The plan's rule "if PUR confirms the forecast, JSB is refuted directly" is stronger than A2 supports. No verdict.

**A4. Which items carry isotropy. Check: sufficiency and necessity on one layout [A].** On RC-A: (DA) gives isotropic $K$, so JSB holds by A2(⇒) (sufficiency); without (DA), the RC-A instance violates JSB on the same layout (necessity). Retention is automatic absent for class A (tick-0 conditions). On RC-P2(O): (DA) ∧ (NR) gives isotropic $K$ (sufficiency); without (DA), the full-configuration selection violates JSB; without (NR), selection on $u_O(1),u_O(2)$ violates it (necessity, same ring). Other candidates: SA-1(b), E-iso and SA-1(a′) are not used by A2(⇒), so they are not conjuncts; SA-1(c) is an alternative sufficient condition, not necessary; Theorem S's hypotheses produce non-isotropy; the PREP-R budget prices a fully held cell at $2\log_2q$ bits and excludes nothing. Verdict: **JSB ⇔ (DA)** on RC-A and **JSB ⇔ (DA) ∧ (NR)** on RC-P2(O), at rings $n\ge4$, $q\in\{2,3\}$; (DA) and (NR) are chosen. Remaining gap: A2(⇒) assumes each party's records are its configuration at one tick; whether JSB survives under (DA) ∧ (NR) with a history convention for the read records (MP-0b) is open.

**Verdict of node A.**

| Row | Recorded as |
|---|---|
| Definiteness | fixed background; not decided |
| Knowledge | RC-A, RC-P2(O): non-isotropic reachable (ledger and D1, on the both-slices reading); RC-A′: isotropic conditional on (DA); RC-E: isotropic (null); RC-P2(E): reserved pending PUR review |
| Capability | RC-A ready classes exist as class-A conditions, RC-P2(O) as selections at $h\le2$; renewability: B2 (reserved) |
| Quantum uncertainty | not decided; JSB where it holds is of Spekkens type |

**Classical distinction (A).** JSB refuted for RC-A and RC-P2(O) places these native classes with ordinary classical HIR: native complementarity is a closed route there unless the setting and selection classes are restricted. "JSB conditional on (DA) [∧ (NR)]" states what H-ARCH would have to posit: settings and selections restricted to current-slice conditions at one tick, S-L7's access transferred to preparation. That posit is not proposed; it would be judged under §A.29.

## Node B. Stern–Gerlach

**B0. Check: exact algebra [A], with S-C1, S-C4b [C].** With the always-on coupling, $x$ read at tick $t$ ($v_c(t)=u_c(t-1)$) is a z read at $t-1$, so the two reads differ only by a one-tick shift. A meter adjacent to the carrier records and kicks at every tick; a ring site has two neighbours, so three separate single-contact meters cannot be realized. Between reads the carrier's z value is not conserved: $u_c(t+2)=((A^2)_{cc}-1)u_c(t)+\sum_{l\in N(c)}\big(\sum_{j\ne c}A_{lj}u_j(t)-v_l(t)\big)$; on a ring $(A^2)_{cc}-1=1$, so $u_c(t+2)=u_c(t)+$ the backgrounds of both neighbours, and with one neighbour of coefficient $k$, $k^2-1=0$ at $q=2$. No local linear quantity is conserved (S-C4b). The three-read protocol on one persistent carrier pair is therefore not defined natively. Verdict: **B0 fails**; every B row below is **conditional on SA-1(a′) and E-iso** (A1-set). Input table: setting = tick parity of an armed contact (SA-1(a′), chosen); contact = armed single tick with E-iso (chosen); meters as labelled per row.

**B1. Check: derivation from the armed E-iso tick (A1 §4.1–4.2) with A2 [A].** The z read at an even tick with a meter whose $v_m$ is known records $z$ and shifts $x$ by the meter's $u_m$; the x read shifts $z$ by the middle meter's $u_{m'}$; $r_3=z+u_{m'}$.

| Meter class (middle read) | Law at the third read | Label |
|---|---|---|
| class A, condition on $v_m$ only ($u_m$ uniform under (iv)) | $P(r_3=r_1)=1/q$: restored | native disturbance (meter: ledger, D1); conditional on SA-1(a′), E-iso |
| class A, condition on both slots | $r_3=r_1+u_{m'}$, $u_{m'}$ known: not restored, a read without disturbance | native meter; conditional on SA-1(a′), E-iso |
| RC-P2(O) | as class A, both members | as class A |
| RC-A′, condition one tick earlier ($v_m(t)=u_m(t-1)$) | restored | supplied-meter disturbance (meter class rests on chosen access) |
| SA-1(c) | restored; restates A1-law | supplied-meter disturbance |
| RC-E | middle read has $D=0$; protocol condition unmet | — |
| RC-P2(E) | reserved pending PUR review | — |

Postdictions: A1-law rows (0,0), (0,1) and OA-1 T-M (Z then X uniform) are reproduced by the SA-1(c) and $v_m$-only rows. K7: the Spekkens toy bit gives "restored", the epistemically restricted classical case. RC-A contains a class whose sequential read at $D=1$ leaves the earlier z value intact, which quantum theory excludes for every apparatus, conditional on SA-1(a′) and E-iso.

**B2. Renewability (reserved pending PUR review; conditional on PUR G1(ii) unreviewed, C2 unrun).** Each restoring read consumes one meter with $g$ known and $u_m$ unknown. PUR G1(ii): the per-cell form of SA-1(c) is impossible at $t=2$ for every coupled layout and at every $t$ for a centred single site; open for multi-site observers at $t\ge3$. Conditionally, complement conditioning does not renew per-cell half-known meters on those classes. Restoration needs only $g$ known and $h$ unknown for the meter used, not the per-cell form; whether non-per-cell knowledge supplies that is not computed. Class-A meters in $O$ are renewable only up to $O$'s finite capacity (xv), and P2 reselection costs $\log_2 q$ bits per meter (PREP-R), a price. With E-iso and SA-1(a′) carried from B0. No verdict.

**B3. Check: exact algebra under SA-1(a′), E-iso [A].** z then z: the kick enters $x$ only, so $r_2=r_1$ with certainty for every meter with readable record (A1-law row (0,0)). The $r_1$–$r_3$ comparison spans at least two ticks; a single-cell record in the free field is not confined beyond $2w+1=3$ slices (S-C4a), so holding it needs SA-1(b) or E-iso decoupling. Verdict: **holds only under SA-1(a′) and E-iso, with SA-1(b) or E-iso decoupling for the held record**.

**Classical distinction (B).** Class A with both slots known gives "not restored", with ordinary classical HIR; "restored" with the $v_m$-only class-A meter distinguishes the native class from unrestricted HIR only as a member of a class that also contains disturbance-free reads. All B rows carry SA-1(a′) and E-iso.

## C. Wigner's friend: deferred. Not run.

## Node D (bounded)

**D1. Check: exact algebra on $\mathbb Z$ and rings [A].** At unit coefficient ($u_{t+1}(i)=u_t(i-1)+u_t(i+1)-u_{t-1}(i)$, any $q$), $u_t=\delta_t$ is a solution: at $i=t+1$ the right side is $1$, at $i=t-1$ it is $1-1=0$. So the branch difference from $\Sigma=\{-1,0\}$ with $\delta=$ (previous at $-1$, current at $0$) has support $\{t-1,t\}$ at every $t$: width 2, below recurrence (S-L6) on rings. It is consistent with S-L4 (it leaves every fixed slab) and passes every fixed observer of width 2 within $n$ ticks on a ring, where it is fully readable. Over $\mathbb F_2$, the single-site current difference has $u_t=\sum_{|j|\le t,\,j\equiv t}\delta_j$ (induction), width $2t+1$. Over $\mathbb F_2$ on tori of any $d$ and side $\ge3$, a transverse plane front travels without spreading (the $2(d-1)$ transverse terms vanish mod 2); its carrier is a whole plane, not local. Verdict: **counterexample** to growth of the minimal width as a property of the rule on the §5 ring layouts; growth depends on $\delta$; for local carriers on $\mathbb Z^d$, $d\ge2$, **open**. Dispersal does not supply non-erasability on rings.

**D2. Check: S-L1, S-C4a [C].** Two branches differing by $\delta$ in $\Sigma$ differ at $t$ by $\varphi^t(\iota_\Sigma\delta)$, whatever every other region holds; marked and unmarked runs have the same difference vector, and record and path carriers are components of one vector on different regions. K9: any spreading property evaluates identically on the particle's own path difference, so it is non-discriminating. K10: the D1 pulse and a single-carrier marker read by an adjacent observer are erasable (green). Verdict: **closed route**, as stated in advance.

## Fixed-point pass

Re-examined A1–D2. Candidate: class A conditioned on $v_m$ alone yields a half-known cell under (iv), the existence part of SA-1(c), while class A also yields sharp cells, contradicting SA-1(c)'s exclusion clause; this restates H4 and H7. No further NEW finding. Stop.

## Productivity classification

| Finding | Class | Gem? | Reason |
|---|---|---|---|
| H4 RC-A, RC-P2(O) | NEW (negative) | yes | Decides the first unit's decisive gap (N13) on two native classes by exact instances using ledger and D1 inputs only, without E-iso, arming or supplied sharp cells (stronger than A1-C C4, which uses them, and than OA-3 S, whose hypotheses are chosen). Depends on the both-slices reading. Borderline with C4 plus LA for a reviewer. |
| H2, H3 (A2) | ELABORATING | yes | Extends A1 Lemma 3 and S-L7 to the native always-on contact at every horizon and layout; exposes that the plan's (⇐) needs the specific pair $(g,h)$ and that record readability needs E-iso or known neighbours. Parallels the closure of epistricted theories under symplectic maps [L]. |
| H5 (A4) | ELABORATING | yes | Identifies the minimal chosen items (DA, NR) with each direction shown on one layout. |
| H8 (D1) | ELABORATING | yes, borderline | No confinement (S-L4) does not imply dispersal; closes dispersal as a mechanism for non-erasability on rings (bears on first unit F8's reach candidate). |
| H6, H7, H9 | CONFIRMING | no | B0's failure restates A1-set; B1 and B3 restate A1-law and C4 for class-A meters under the same chosen items; D2 restates S-C4a. |
| H1 | CONFIRMING | no | A1-tick with neighbours carried. |

**Assumption-watch.** (AW-3) Any native complementarity claim states whether its setting or selection class admits conditions on both slices; class A as worded in D1 does. (AW-4) A three-read or sequential-read claim on the native rule states its contact (switched or always-on) and how the read quantity is conserved between reads. (AW-5) PUR §2.6's retained record of $s$ and this record's (NR) are one item: retention is what makes complement knowledge (PUR) and own-cell non-isotropy (RC-P2(O)) available.

## Invariant checkpoints

| Invariant | Checkpoint |
|---|---|
| No premise adopted | input table at node A and B0; DA, NR, SA-1(a′), E-iso, SA-1(b), H-PREP listed as chosen or open |
| No computation | none run; authority above |
| Decision rules unchanged | `git diff e36d3f335 45277fb35 -- PLAN.md` empty |
| Postdictions before verdicts | A2 (A1-law, C4, C9), B1 (A1-law, T-M) |
| Native and supplied disturbance apart | B1 label column |
| PUR-dependent reserved | RC-P2(E), B2 |
| No C-MENU overlap | no regime, POM, LP or T3 output; C-MENU N3(d) not available, both slice branches evaluated |
| §A.34 | A2 directions carry separate statuses |
| Diff scope | this file only |

## Off-`main` references (§A.42 item 8)

| Ref | Used by | Classification |
|---|---|---|
| D1 (`regime-selection-914-20261205/01-R-SEL-RESULT.md`, `251c85b0`, #1757): class A and P2 forced | A3 RC-A, RC-P2(O); A4; B1 | support off `main` (gap until #1757 lands or the classification is restated with its argument) |
| CA (`c-menu-and-native-mechanism-914-20261204/01-C-MENU-PLAN.md`, `789e684a`) | class A wording | provenance (D1 carries the classification used) |
| PUR result (`pur-sourcing-914-20261205/RESULT.md`, `1b1b5e94`) and PUR-P (`27657ed6`) | RC-P2(E), B2 | support off `main` for reserved branches only |
| H-ARCH statement (`purification-914-20261205/RESULT.md`, `3e089db6`, #1758) | goal context | provenance |
| Owner comment #914 7435271057 | authority | provenance; verbatim quotation to be inserted |

## Not established

- Every [A] item, pending independent review.
- RC-P2(E) and B2: reserved pending PUR review and PUR's C2.
- JSB under a history convention for read records; local carriers in D1 for $d\ge2$; a native formulation of sequential reads that does not use SA-1(a′) and E-iso.
- Whether D1's class A is meant to admit conditions on both slices; the RC-A and RC-P2(O) refutations depend on it.
