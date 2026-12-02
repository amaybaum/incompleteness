# A state-dependent coupling candidate under a fixed reversible update

This is a paper-only research plan under H-Bell #1060, coordinated under #914 and #868. It executes nothing, adopts nothing and changes no posit. The authority is the owner decision recorded at #914 comment 7359862656. The owner's instruction (`amaybaum`, coordinating session, 2026-12-02 about 21:50Z) approved "decisions 1–5 as proposed"; the proposal text of decision 4, so approved, reads: "One state-dependent coupling candidate under a fixed reversible update is planned as a named conditional hypothesis under §A.29. It is not adopted as an OI premise. The formation, persistence, removal, causal-response, no-signalling, quantum-correlation and geometry requirements stay separate. The candidate needs independent plan acceptance and a separate execution approval, and O-K2 and QX-6 apply." Decision 4 resolves the owner question Q-1 of the [accepted plan][p-q1] for planning only. Repository links to `main` are pinned to `0907679d79ab0dea95e8c17fb87e4632b206ce94`; links to the accepted H-Bell plan and result are pinned to `e1c193181340d2f0f3c8e64b88feea0ff82e62bc` on this branch.

**Goal link (§A.47).** The item served is H-Bell (#1060, sub-question 1), under #914 decision 4. The plan decides, for one named candidate H-SDC (§3), one designed pair, one separation schedule and one response window, each of the following on its own line: whether a long edge forms by local interaction, persists during separation, carries a later remote setting's influence at fixed state, and is removed by local contact; whether the resulting observer-level law is operationally no-signalling, violates CHSH and satisfies the quantum bound; whether the geometry diagnostics hold; how the law compares with the Barandes–Hasan–Kagan (BHK) hypotheses; and what H-SDC gives for four postdictions fixed in advance. §5 proves on paper that part of the Bell chain is decided before execution, and §12 puts a direct route beside the full plan for the owner. Native preparation and physical probability selection keep their higher priority under the same decision. Physical measurement sourcing remains **NOT PASSED**.

## 0. The physical property, and the support for H-SDC (§A.29, "Introduce, then challenge")

**Physical property.** Two systems that interact locally acquire a connection. The connection persists while the systems move apart, carries the influence of a later local setting on one system to the other, and is removed by a later local contact of one system with a third system.

**Mathematical representation.** H-SDC (§3): a fixed reversible update in which each site carries moving registers that may hold a pointer to a partner register; a pointer reassigns one neighbour slot of rule Q to the partner's site.

**Support.**

- *Mathematical:* consistent, in that the update is a bijection (O-rev, §3.2, proved on paper here and to be checked at execution; as review evidence, not verification, the independent plan review found no counterexample, exhaustively on the \(1^3\) box and on 5,600 random states). Productivity is what this plan tests.
- *Physical:* no independent motivation. That H-SDC could produce a Bell route is not physical justification. The state-dependent-geometry principle of [SM L104][sm104] motivates state dependence in general, not this mechanism.
- *Empirical:* none. IP-3 (§3.3) is in tension with observation from the rule text.

H-SDC is investigated provisionally, as a mathematical exploration of the four requirements below, and is not presented as physically established.

## 1. Question and decision rule

**Question.** The accepted unit found comparison (2) REFUTED-AT-formation under rule Q, because every dependency graph \(G_\varphi^K\) of Q is the nearest-neighbour graph ([RESULT L3][r-3], [L157][r-157]). The [Main L424–L428][main424] Corollary leaves one route open: preparation-indexed edges present at some states and absent at others, in a non-linear update ([Main L370][main370]), with the reference graph \(G_\varphi^{\rm ref}\) kept nearest-neighbour. The question is whether the one candidate selected in §2, by a criterion fixed before the choice, with the fundamental rule deterministic and fixed and the operative coupling structure set by the state, meets each requirement listed in the Goal link, and what it gives where it is confronted with observations it was not built to fit.

**Decision rule, fixed before execution.**

- Each question of §6 is decided by its own criterion and reported on its own verdict line. No verdict is inferred from another's, except where a proved lemma (§5) decides it, which is then cited as the basis.
- A verdict is printed only after the controls of §8 that protect it are recorded and green; over a failed control the verdicts it protects are void.
- A reused result (§4) is cited only after each of its hypotheses carries a recorded check.
- The Bell-route chain Q0 → F → P → D → NS → B → QB is classified by one function (§10): the first gate that does not pass decides the class, and every downstream gate is NOT EVALUATED. N, G, E, the BHK comparison (§7) and the postdictions IP-1 to IP-4 (§3.3) are side lines, each evaluated whenever its own stated prerequisite holds, whatever the chain's outcome.
- Every verdict line is generated by the execution from measured booleans and exact values. No numerical outcome is expected or preregistered.
- Every parameter the execution uses is fixed in this plan (§3.2, §3.4). Code-level details that do not change any computed quantity (file layout, function names) are recorded in a commit that precedes every joint-record computation (C7).

## 2. Selection criterion, stated before the choice

**Corpus search (§A.19).** `papers/`, `book/` and `verification/` were searched for state-dependent graphs, dynamical adjacency, operative couplings, link or pointer registers and preparation-indexed edges. Found and reused:

- the state-dependent-geometry principle and the automatic bijectivity of the second-order form when the graph is read from the current slice ([SM L104–L106][sm104]);
- the three constraints under which the reference derivation chain survives, and the statement that prepared states may carry additional bounded-degree, preparation-indexed edges ([SM L108–L110][sm108]);
- the explicit neighbour-reassignment construction \(R(i,x)\) ([SM L112][sm112]), which replaces one neighbour slot and keeps the number of terms each update reads;
- the sparse-edge contamination diagnostic ([SM L152–L156][sm152]);
- H-Bell's three compatibility requirements ([Substratum L131–L133][sub131]);
- the classification of state dependence as an independently motivated proposal, with no preparation-indexed long edge constructed ([MECH-2 L209][mech2-209]), and the need for a non-additive update ([INTERVENE-1 L462–L466][nr2]).

The state-dependent link matrix \(M(\mathbf n,\hat e_j)\) of [SM L681][sm681] lives on nearest-neighbour links and cannot supply an edge outside \(G_\varphi^{\rm ref}\) (R1), so it is not a candidate here. No source found constructs a long edge that forms locally and survives separation. That negative is scoped to the sources found.

**Requirements the candidate must address structurally** (the physical property of §0): the rule text must contain a mechanism for (R-form) formation of a connection by local interaction, (R-pers) its persistence while the connected systems separate, (R-carry) a later remote setting's influence through it, and (R-rem) its removal by local contact. Addressing a requirement structurally does not pass its gate.

**Most-basic criterion (applied lexicographically, before the choice).**

1. *Fixed and reversible.* One map, iterated (ledger (xvi)), deterministic, a bijection with an explicit inverse.
2. *Reduction.* On the class \(K_0\) of states with every register slot empty, the update is rule Q on the field and the identity on the slots, and \(K_0\) is invariant, so the accepted unit's results are recovered.
3. *Reference graph kept.* On \(K_0\), \(G_\varphi^{K_0}\) is the simple-cubic graph (ledger (x)); translation covariance and center independence (ledger (xi)) hold.
4. *No new parameter.* No coupling constant, threshold, speed, range cut-off or clock is introduced; every quantity is fixed by the reference lattice or by Q.
5. *Locality of formation.* Every rule that writes or removes a link reads one site.
6. *Reuse.* Where the corpus already supplies a construction for a component, it is reused.
7. *Fewest additions.* Fewest new state components per site, then fewest case rules.

Observations other than those behind R-form to R-rem are not selection constraints. They are reserved as independent tests (§3.3), listed before execution.

**Applied to the alternatives.**

| Component | Alternatives considered | Selected, and the deciding clause |
| --- | --- | --- |
| Where a link is held | label matching (a site reads the other site carrying its label: the reading set is a search over the box, clause 7); a static pointer (cannot separate without non-local formation, R-pers with clause 5); a pointer held in a register that moves | a pointer in a moving register (clauses 5, 7) |
| Register motion | a rest slot with lattice-gas stop and start collisions (HPP/FHP-style collision rules supply these without a parameter); the obstacles are that a link held in a rest slot has no direction whose neighbour it could reassign, so it needs a further coupling form, and the added slot and collision rules (clause 7) | one reference edge per tick in the register's own direction, six slots per site, one per lattice direction: a permutation of slots (clauses 1, 4, 7) |
| How the update follows a link | an added term with a coefficient (clause 4; changes Q's normalisation, clause 2); neighbour reassignment | reassignment of the neighbour slot of the link's direction, as in [SM L112][sm112] (clauses 2, 6) |
| Formation | a field-triggered rule that writes links into empty slots (fires on states of \(K_0\), clause 2; a predicate such as SM L112's \(x=0\) has no tunable constant, so clause 4 is not the obstacle); a head-on meeting of two free registers on one site | head-on meeting, one site (clauses 2, 5) |
| Removal | none (R-rem unaddressed); recombination of the two partners; transfer to a co-located free register | recombination and transfer, as branches of one local involution (clauses 1, 5, 7) |

## 3. The candidate H-SDC (named conditional hypothesis; investigated provisionally; not adopted)

### 3.1 State and update

On the finite periodic box \(V\) of the accepted unit (Main L370, finite-\(V\) form), each site \(i\) carries:

- the field pair \((\phi_i(t-1),\phi_i(t))\in(\mathbb Z/2^{16})^2\) of rule Q;
- six slots \((i,d)\), \(d\in\{\pm\hat x,\pm\hat y,\pm\hat z\}\), each empty (\(\bot\)), free (\(\mathsf F\)), or linked, \(\mathsf L(o,d')\): partner slot \((i+o,d')\) with offset \(o\in V\) (box arithmetic) and \((i+o,d')\neq(i,d)\).

Links are symmetric: \((i,d)\) holds \(\mathsf L(o,d')\) exactly when \((i+o,d')\) holds \(\mathsf L(-o,d)\).

One tick is \(U=T\circ X\circ W\):

- **W (field step).** \(\phi_i(t+1)=\lfloor(\sum_{d}\phi_{n_d(i)}(t)+1)/3\rfloor-\phi_i(t-1)\bmod 2^{16}\), where \(n_d(i)=i+o\) if slot \((i,d)\) holds \(\mathsf L(o,d')\) with \(o\neq0\), and \(n_d(i)=i+d\) otherwise. Slots are unchanged.
- **X (local exchange).** At every site and every axis, the pair of opposite slots \((+d,-d)\) is acted on by one involution \(\sigma\): \(\mathsf F\mathsf F\leftrightarrow\mathsf M\mathsf M\), where \(\mathsf M\mathsf M\) is the co-located mutual pair \(\mathsf L(0,-d),\mathsf L(0,+d)\) (formation, and recombination when partners meet head-on again); \(\mathsf L\mathsf F\leftrightarrow\mathsf F\mathsf L\) for a link whose partner is not the other slot of the pair (transfer); the identity otherwise, including two links not to each other, a link with \(\bot\), and \(\mathsf F\bot\). Every pointer to a slot whose content \(\sigma\) moved is rewritten to the slot that now holds it. The rewrite at the far partner reads the partner's site, which is in its reading set through the link. Field values are unchanged.
- **T (transport).** The content of slot \((i,d)\) moves to \((i+d,d)\), and each stored offset changes as \(o\mapsto o+d'-d\). Field values are unchanged.

**Property of the coupling, stated plainly.** Through a link, W sends the partner's current field value into the endpoint's update in one tick, with the monotone and nearly additive dependence of \(\lfloor(\Sigma+1)/3\rfloor\) on one summand. H-SDC's graph is state-dependent, so the update is non-additive as [INTERVENE-1 L462–L466][nr2] requires of any update with preparation-indexed edges; but the transmission through a formed link is nearly additive, and Lemma L-MON (§5) shows what that implies for no-signalling.

### 3.2 Proof obligations, set before execution

- **O-rev (reversibility).** W is a bijection with inverse \(\phi_i(t-1)=\lfloor(\sum_d\phi_{n_d(i)}(t)+1)/3\rfloor-\phi_i(t+1)\), since \(n_d\) reads only slots, which W leaves fixed ([SM L106][sm106]). X is an involution. Its case conditions (the pattern of a pair lies in \(\{\mathsf F\mathsf F,\mathsf M\mathsf M\}\); the pattern lies in \(\{\mathsf L\mathsf F,\mathsf F\mathsf L\}\) with a partner outside the pair) are invariant under all of X applied jointly, not only under that pair's \(\sigma\): each transposition moves content only within its own pair, so a partner moved by another pair's transposition stays in that other pair and cannot enter this one, and a mutual pair's pointers stay inside the pair. The pointer rewrite is by the slot permutation the transpositions induce, whose square is the identity. T is a slot permutation with an offset shift that the moved content determines. Hence \(U^{-1}=W^{-1}\circ X\circ T^{-1}\). The execution writes this proof out in full; checks that each factor preserves link symmetry; checks bijectivity exhaustively on the \(1\times1\times1\) box with field alphabet \(\mathbb Z/2\), over all slot assignments that satisfy link symmetry (499 slot states \(\times\) 4 field states \(=1{,}996\) states); on that box every offset is 0, T fixes positions, W reassigns nothing and each site reads itself six times, so this check exercises only the case logic of X; checks \(U^{-1}\circ U=\mathrm{id}\) on \(2^{14}\) random link-symmetric states of the \(4\times2\times2\) box with field alphabet \(\mathbb Z/2^{16}\), drawn by Python's `random.Random(20261202)`, which exercises reassignment in W and transport in T; and checks \(U^{-1}\circ U=\mathrm{id}\) on every state it uses.
- **O-red (reduction).** On \(K_0\), \(U\) is Q on the field and the identity on slots, and \(K_0\) is invariant. States with free registers but no link are not in \(K_0\): they evolve by Q on the field until X forms a link.
- **O-cov (ledger (x), (xi)).** \(U\) commutes with lattice translations; \(G_\varphi^{K_0}=G_\varphi^{\rm ref}\) is the simple-cubic graph; no \(\phi_i(t+1)\) contains a copy of \(\phi_i(t)\), which holds because a zero offset reassigns nothing.
- **O-inv (cone on an invariant class).** Main L370 defines \(G_\varphi^K\) through single-component changes whose intermediate states may leave \(K\), so the cone in \(G_\varphi^K\) is not given by L370 for an arbitrary class. The execution proves the restricted form used here: if a class \(K\) is invariant under \(U\) and under every admitted setting operation, and on \(K\) each output component is a fixed function of the components in a fixed finite reading set, then the finite-reading-set induction of L370 holds on orbits in \(K\). If it is not proved, the verdicts listed in §10 as O-inv-dependent are OPEN.

**Relation to the posit ledger ([Main L740][main740]).** Nothing in the ledger changes. Relative to it:

- the field sector keeps the second-order form of item (xiii); the slot sector is first-order and not of item (xiii)'s form;
- item (viii): the per-site carrier gains slot components whose alphabet depends on \(|V|\), so there is no fixed local alphabet across the family of finite representatives, and the infinite-site form of Main L370 (fixed finite reading sets) is not available for H-SDC;
- item (ix): \(G_\varphi\) over all states is the complete graph on \(V\), since a slot can point anywhere. The dependency degree is bounded only state by state (at most six reassigned slots per site at each state), so the family-form degree bound of item (ix), which the cone of Main §3.3 and the observer selection of Main §4.6 use, fails for \(G_\varphi\);
- item (x) holds on \(K_0\);
- item (xi): clause 1 (translation covariance) holds. Clause 2 holds for the field (O-cov). For the slot sector, the new content of slot \((i,d)\) under the full tick \(U\) is the X-image of slot \((i-d,d)\)'s content, transported, so it contains no copy of slot \((i,d)\)'s own present content; the X factor alone does read a site's own slots;
- linearity A5 fails, as Main L370 requires of any graph that differs between state classes.

Whether the results that consume item (xiii) (the continuous path of Main §3.2 and §3.4) hold for H-SDC is not claimed; Q0 records it as OPEN unless proved.

### 3.3 Hard-to-vary block (§A.29)

**Existing results the candidate must preserve, each a control.**

| Preserved result | Control |
| --- | --- |
| Reversibility of the fixed update | H1: O-rev and the countercontrol K9 |
| Rule Q and the accepted unit's records when no register exists | H2: the accepted script's W2 pair orbit and K1 records, rerun under H-SDC on \(K_0\), are byte-identical to those of the accepted execution ([RESULT L10–L25][r-10]) |
| The screened ceiling \(\lvert S\rvert\le2\) for screened configurations | H3: K1 (the accepted screened nearest-neighbour model, \(S=2\)) and K6 (formation sham inside H-SDC); R2–R3 with O-inv |
| Operational no-signalling, as observed | H4: gate NS, with the countercontrols K7 and K7b. By L-MON, H4 cannot hold at this construction whenever D holds through the link |
| Reference graph, translation covariance, center independence on \(K_0\) | H5: O-cov |
| Sparse-edge contamination diagnostic and H-Bell requirement (iii) | H6: gate G, [SM L152–L156][sm152], [Substratum L133][sub131] |

**Independent postdictions, fixed before execution.** Each is computed from the rule text or by exact computation on a designed configuration fixed in §3.4, then compared with the observation named. Verdict per item: AGREES, DISAGREES or UNDETERMINED. The plan reviewer checks the citations against the sources, and the execution again (audit Step 4).

- **IP-1 Disentanglement by measurement.** The readout of §3.4 writes nothing (its write set is empty; reading is the identity on the state) and touches no slot (I3), so a link's survival through a readout is fixed by the rule text. The execution computes a second CHSH round on the same link after the first round's readouts, with fresh settings, at the tick fixed in §3.4. Observation: after a projective measurement on one half of a maximally entangled pair, a later measurement on that half does not violate CHSH with the partner; the sequential-measurement analysis of Silva et al., Phys. Rev. Lett. 114, 250401 (2015), treats weak first measurements and several sequential observers, of which this strong-readout case is the simpler limiting case. AGREES if the second-round law has \(\lvert S\rvert\le2\); DISAGREES if it has \(\lvert S\rvert>2\). Prerequisite: D passes.
- **IP-2 Entanglement swapping.** Two links \(a\!-\!a'\) and \(b\!-\!b'\), formed by two P\* launches fixed in §3.4, have \(a\) and \(b\) meet head-on on one site, where the fixed readout is applied (the middle record). Two links not to each other fall in \(\sigma\)'s identity case, so the rule text contains no swap of partners; a dependence of \(a'\) on \(b'\) through field paths would be signalling, not swapping. Observation: entanglement swapping (Pan et al., Phys. Rev. Lett. 80, 3891 (1998)). A correlation conditioned on the middle record alone does not suffice, since a middle record that depends on both launches' fair bits correlates them classically. AGREES if \(a'\) and \(b'\), never within each other's \(G_\varphi^{\rm ref}\) cone, have \(\lvert S_{a'b'}\rvert>2\) within some class of the middle record, with the settings and score fixed for \(a'\) and \(b'\) in §3.4, and \(a'\)'s marginal is independent of \(b'\)'s setting within that class; DISAGREES otherwise. Prerequisite: F passes.
- **IP-3 Stationary endpoints — DISAGREES, recorded at plan time from the rule text.** T moves every occupied slot one edge per tick, so no link has both endpoints at fixed sites over any window. Observation: entanglement between systems at rest across 1.3 km (Hensen et al., Nature 526, 682 (2015)). In that experiment the two NV spins never meet: each is entangled with a photon and the spins are entangled by swapping on the photons, which bears on R-form (the observed connection between the stationary systems does not form by their meeting) and on IP-2. Confinement of an endpoint by opposing free-register streams would count only under a criterion and a stream source fixed in this plan; none is fixed, so it is not evaluated. This is a scoped negative for H-SDC as a physical hypothesis, known before execution.
- **IP-4 Monogamy, at observer level.** One wing region holds endpoints of two links, to two separated partners B and C, in one run (configuration fixed in §3.4). Observation: monogamy of CHSH violation (Toner, Proc. R. Soc. A 465, 59 (2009): for quantum correlations, a party using the same measurements cannot violate CHSH with each of two others). AGREES if \(S_{AB}\) and \(S_{AC}\) are not both greater than 2 in absolute value on the same run law; DISAGREES if both are. Whether A's readout shows D from both B and C is reported as a field. Prerequisite: F passes.

**Excluded variants (adjustable to fit).** Within this plan the following are excluded, and each would be a separate candidate under a new plan and a new owner decision: a carrier speed other than one edge per tick, or a rest slot; a formation or transfer predicate on field values; a coupling coefficient or an added term in place of reassignment; an offset cut-off that breaks links at a chosen range; a scoring map, window, setting operation, preparation, box or medium chosen after any joint record; any rule added after an outcome is known, in particular one that suppresses a detected signal or restores a failed postdiction.

### 3.4 Designed construction (fixed here)

- **Box.** The accepted box \(128\times16\times16\), periodic; faithfulness rerun on \(160\times18\times18\) (Q0). Coordinates: launch centre \(c_X=40\), \(y=z=0\).
- **Field background.** The uniform reference value \(c=2^{15}\) on both slices.
- **Pair preparation P\*.** At \(t_p=0\), free registers in slots \((c_X-1,+\hat x)\) and \((c_X+1,-\hat x)\), every other slot empty. T brings them to \(c_X\) at the end of tick 0; X forms \(\mathsf M\mathsf M\) at tick 1; they then separate along \(\hat x\). A fair bit \(\sigma\), kept in the preparation record, is added at \(t_p\) to \(\phi(t_p)\) at \(c_X\). The input is designed; physical production of free registers is unsourced (STOP link L-prod).
- **Formation sham (K6).** The same, with the \(-\hat x\) register launched from \(c_X+2\), so the registers cross without meeting on one site.
- **Wings, settings and readout.** Wing A is the endpoint moving \(-\hat x\), wing B the endpoint moving \(+\hat x\). The setting tick \(t_s\) is the first tick after \(t_p+1\) at which \(d_{G_\varphi^{\rm ref}}\) between each wing's setting region and the other wing's readout region exceeds \(k\). The setting region is the endpoint's site at \(t_s\); setting 0 is the identity, setting 1 adds 1 to \(\phi(t_s)\) there. Settings touch no slot. The window is \(k=1\); the readout region is the endpoint site at \(t_s\) and its six reference neighbours, read at \(t_s+1\); the score is \((-1)^{\phi(t_s+1)\bmod 2}\) at the endpoint site, with the raw region kept for D and NS.
- **Law.** \(\sigma\) fair; settings supplied independently, each pair with probability \(1/4\).
- **Removal arm (N).** At tick \(t_s+2\), one free register is supplied in slot \(+\hat x\) at distance 2 ahead of the A endpoint on its path; the two meet on one site after one T, and X transfers the link at the next tick. Removal sham: the same register at distance 3, so they cross without meeting. A second setting round, with the same settings, window, readout and score, is taken at the first tick \(t_s'\) after the transfer tick at which §3.4's separation condition holds for the A wing region and the B endpoint. At that round, in both the removal arm and the removal sham, the A wing region is defined as the site the A endpoint occupies at \(t_s'\) under the removal sham, together with its six reference neighbours; its setting region is that site; N and K10 compare these matched regions.
- **IP-1 second round.** The same second setting round as in the removal arm, on the P\* orbit with no removal register.
- **IP-2 configuration.** Two P\* launches on the line \(y=z=0\), centred at \(c_X\) and \(c_X+2m\) with \(m=12\); the \(+\hat x\) endpoint of the first and the \(-\hat x\) endpoint of the second meet head-on at \(c_X+m\), where the readout is applied at that tick; each launch carries its own fair bit, added at its centre as in P\*. \(a'\) and \(b'\) are the outer endpoints; their settings and readouts follow the wing rule above at the first tick after the meeting at which the separation condition holds.
- **IP-4 configuration.** P\* along \(\hat x\) as above, and a second P\* along \(\hat y\) centred at the site \((c_X-t_s+1,\,t_s-1,\,0)\), so that its \(-\hat y\) endpoint occupies the A endpoint's site at \(t_s\) (both positions follow from T and are not chosen), with its own fair bit added at its centre as in P\*. C is the second pair's \(+\hat y\) endpoint; C's setting and readout follow the wing rule.
- **Medium for G.** Free registers in all six slots at the sites of \(m\mathbb Z^3\cap V\), for \(m\in\{4,8,16\}\), added to P\* at \(t_p\). At the first X step each such site forms three co-located mutual pairs, so this is a medium of links that then separate, and G measures contamination by those links.
- **Separation.** Measured in \(G_\varphi^{\rm ref}\), and reported in the wave-cone and packet-cone candidate metrics of the accepted plan's E(a), each labelled as a candidate ([PLAN L51][p-51]). Screening in \(G_\varphi\) over all states is not used for comparison (2): for H-SDC every pair of sites is joined at some state. Registers move one edge per tick along the axes, the speed of the graph cone along the axes; the long-wavelength wave speed is \(1/\sqrt3\) ([Main L428][main424]). Which, if either, is the physical \(c\) is not derived; if it is the wave speed, the registers move faster than \(c\). This is reported under E and G.

## 4. Reused results and the hypotheses checked

Rows R1–R13 of the [accepted plan §2][p-23] are reused at their stated scope with the same hypothesis checks, now applied to H-SDC where they are cited: R1 (with O-inv for a class graph), R2 and R3 for the screened controls only, R5 for K1 and the record and scoring conventions, R6 and R10 as countercontrols, R7–R9 and R11 for §7, R12 for Q inside W, R13 as the upstream stop for pair production. Added:

| Reused result | Source | Hypotheses checked |
| --- | --- | --- |
| R14. Bijectivity of the second-order form with a graph read from the current slice | [SM L106][sm106] | W reads slots, which W does not change |
| R15. Neighbour reassignment keeping the number of terms read | [SM L112][sm112] | Used as the coupling form only; its ring example is not reused |
| R16. Sparse-edge contamination diagnostic | [SM L152–L156][sm152] | Added degree per state; \(L_N\) and \(m_N\) counted on P\* and on each medium |
| R17. H-Bell compatibility requirements (i)–(iii) | [Substratum L131–L133][sub131] | Used to name gates D/NS and G |

## 5. Lemma L-MON: dependence through the link implies signalling at this construction

**Statement.** Take H-SDC with the construction of §3.4: window \(k=1\), setting 1 adds 1 to \(\phi(t_s)\) at the remote endpoint site \(b\), and \(b\) is the partner of the A endpoint site \(a\) through a slot \(d\) of \(a\) at \(t_s\). Assume *no wrap*: along every orbit used, the representatives in \([0,2^{16})\) of the field values that enter \(\phi_a(t_s+1)\) satisfy \(\phi_b(t_s)\le2^{16}-2\), so that setting 1 adds 1 without wrapping and replaces \(\Sigma\) by \(\Sigma+1\), and keep \(\sum_{d'}\phi_{n_{d'}(a)}(t_s)+2<3\cdot2^{16}\) and \(\lfloor(\Sigma+2)/3\rfloor-\phi_a(t_s-1)\) in \([0,2^{16})\) under both settings (on the background \(2^{15}\) with small perturbations this holds; it is checked, C14). Then for every pre-setting law \(\mu\): if D holds from B to A, the complete local record of A under remote setting 1 has a different law from that under setting 0, so NS fails on A. Symmetrically for B. Hence the chain cannot pass NS once D holds at this construction, and H4 cannot hold whenever D holds.

**Proof.** With \(d_{G_\varphi^{\rm ref}}(b,R_A)>1\), the only site of \(R_A\) whose update at \(t_s\) reads \(b\) is \(a\), through the reassigned slot (P\* has one link, so no other site of \(R_A\) is linked to \(b\)). All other entries of A's record are equal under both remote settings. At \(a\), setting 1 replaces \(\Sigma\) by \(\Sigma+1\), and \(\lfloor(\Sigma+2)/3\rfloor-\lfloor(\Sigma+1)/3\rfloor=\delta(\lambda)\in\{0,1\}\). Under no wrap, the raw value at \(a\) under remote setting 1 is the integer \(v(\lambda)+\delta(\lambda)\), where \(v(\lambda)\) is the value under setting 0. D from B to A at some \(\lambda\in\operatorname{supp}\mu\) means \(\delta(\lambda)=1\) there, an event of positive probability since the support is finite. For the bounded integer variables \(v\) and \(Y=v+\delta\), \(E[Y]=E[v]+P(\delta=1)>E[v]\), so the laws of \(v\) and \(Y\) differ. The settings are independent of \(\lambda\) (C2), so A's record law differs between the two remote settings. \(\square\)

**Status in the plan.** L-MON is a paper lemma with an exact checkpoint (C14: no wrap recorded on every orbit used, including at the setting site; the shift \(\delta\in\{0,1\}\) recorded at every \(\lambda\)). It decides that, if D passes, the chain ends at NS with class DEPENDENCE-SIGNALLING, and that B, QB and the no-signalling branch of §7 are then not reached in the chain. It does not decide F, P, D, N, G, E or the postdictions, nor any other window, setting operation or candidate. §12 sets out the routes this gives.

## 6. Separate questions, each with its own verdict line

| Question | Criterion | Evidence layer |
| --- | --- | --- |
| Q0. Well-posedness | O-rev, O-red, O-cov proved and checked; O-inv proved or recorded OPEN; H2 byte-identity; box faithfulness for every window's cone; P\* meets on one site and the sham does not; \(t_s\) exists; C14 no wrap. The status of the Main §3.2/§3.4 continuous path for H-SDC is recorded (proved or OPEN), not a gate. Failure of any other clause: INCONCLUSIVE at Q0 | Paper proof; exact computation |
| F. Formation by local interaction | Some state on the P\* orbit has an edge of \(G_\varphi^K\) (\(K\) the P\* orbit class), absent from \(G_\varphi^{\rm ref}\), between the two wing regions; the edge is produced by X from free registers after \(t_p\) (absent at \(t_p\), absent in K6, and not credited on the supplied separated link of K8) | Exact; dependence computed by single-component changes |
| P. Persistence during separation | The formed edge is present at every tick from formation to \(t_s+k\), with its endpoints in the wing regions, while the \(G_\varphi^{\rm ref}\) separation exceeds \(k\) at \(t_s\) | Exact |
| D. Remote causal response at fixed state | Some \(\lambda\in\operatorname{supp}\mu\) and local setting give different raw records in one wing's readout region under the two settings of the other wing, with the chain through the edge named; each direction reported | Exact, pointwise |
| NS. Operational no-signalling | The complete local record law of each wing, over the full cohort and before any selection, is equal for both remote settings at \(t_s+k\); recorded separately from D, and cross-checked against L-MON | Exact |
| B. Bell violation | \(S>2\) on the full cohort with the fixed score | Exact |
| QB. Quantum bound and its selection | \(\lvert S\rvert\le2\sqrt2\) is credited only through R11 on a representation verified in §7 (H4 and H5 verified), and then only conditional on O-K2(P), which is unsourced; positive semidefiniteness or a maximal cone is not taken as holding by definition. Selection: the maximum \(\lvert S\rvert\) over the finite family fixed here (\(\sigma\) law, settings, score) is reported; Tsirelson selection is credited only by a proof covering every admissible law of H-SDC, otherwise OPEN. BELL-QSET stays open | Conditional on §7 and O-K2(P) |
| N. Native removal by disentanglement | After the removal arm, at the second setting round: no edge of \(G_\varphi^K\) joins the A wing region and the B wing region, and A's record shows no D from B, while under the removal sham the edge and D are both present at the same separation. Reported separately: the transfer (the supplied register now linked to B, and whether a later local read of it shows D from B) and the link count (a transfer leaves it unchanged; only recombination lowers it, and recombination of separated partners needs their endpoints brought back head-on, which this construction does not do) | Exact on the matched pair |
| G. Geometry and contamination | Link count; added degree per state; the R16 diagnostic for P\* alone and for each medium of §3.4; change to a W2 packet's speed, shape and background phase when it crosses a link endpoint, relative to the K0 reference of R12; register speed against the candidate cones (§3.4); endpoint curvature and the continuum step reported as open | Exact for propagation; paper |
| E. Separations | As the accepted plan's E: the three candidate metrics, \(G_\varphi^K\), and NS, none inferred from another; the register-speed statement of §3.4 | Paper; exact where computed |

Prerequisites of the side lines: N and G need F; IP-1 needs D; IP-2 and IP-4 need F; IP-3 is recorded (§3.3).

## 7. Barandes–Hasan–Kagan comparison

Steps 1–6 of the [accepted plan §5][p-75] are applied without change to the observer-level law of comparison (2) under H-SDC, at the cuts \(t_p\) and \(t_s\) and conditioned on \(c_1(\Psi)\), with \(\sigma\) part of \(\Psi\) as in RESULT reading R-12. H1–H5 are each reported VERIFIED, FAILED or OPEN, and step 5.4 VERIFIED, EXCLUDED or OPEN, with EXCLUDED only by remote-setting dependence of a wing marginal or \(S>2\sqrt2\). The comparison runs whenever F and P pass, whatever NS gives; a remote-setting dependence of a marginal is recorded as H3 FAILED and step 5.4 EXCLUDED (where D holds, L-MON gives this). Causal independence, factorized setting operations, unistochasticity, Bell violation and Tsirelson selection stay separate lines.

## 8. Controls and countercontrols

Each has a stated failure condition; a failure voids the verdicts it protects.

| Control | Construction | Required result | Fails when | Protects |
| --- | --- | --- | --- | --- |
| K1. Classical screened control | The accepted K1 (R5's law in Q), run under H-SDC on \(K_0\) | \(S=2\), NS holds, D equality, records byte-identical to the accepted run | Any difference | H2, H3; all |
| K2. PR countercontrol | The PR law of R10 | NS passes; step 5.4 EXCLUDED; QB credits nothing | Step 5.4 accepts it, or QB credits \(2\sqrt2\) from a CHSH value alone | §7, QB |
| K3–K5 | The accepted lift, pointwise-dependence and matched-law countercontrols, unchanged | As in the accepted plan | As in the accepted plan | §7, D, NS, C2 |
| K6. Formation sham | §3.4 sham under H-SDC | No edge outside \(G_\varphi^{\rm ref}\); D equality; \(\lvert S\rvert\le2\) | An edge or a dependence appears | F, H3 |
| K7. Signalling countercontrol | A supplied law with \(a=y\), \(b=\sigma\) | NS FAILS on wing A; D detects | NS passes, which shows a defective NS check | NS |
| K7b. Dependence without signalling | A supplied law with \(a=\sigma\oplus y\), \(b=\sigma\), \(\sigma\) fair | D detects at fixed \(\sigma\); NS holds | D misses it or NS fails, which shows D and NS merged | D, NS |
| K8. Supplied separated link | P\* replaced by a link supplied by hand at separation at \(t_p\), labelled supplied | F does not pass on it; downstream values may be computed and are labelled SUPPLIED | F credits the supplied link | F |
| K9. Reversibility countercontrol | X replaced by \(\sigma'\) with \(\mathsf F\mathsf F\to\mathsf M\mathsf M\) and \(\mathsf M\mathsf M\to\mathsf M\mathsf M\) | The exhaustive check reports non-injectivity | It passes \(\sigma'\) | Q0 |
| K10. Removal sham | §3.4 removal sham | The A–B edge and D present at the second round | Either absent in the sham | N |

## 9. Invariant→checkpoint table (§A.41)

| Invariant asserted of the execution | Checkpoint |
| --- | --- |
| I1. One update H-SDC, as written in §3.1, for every arm, setting and control except K1's \(K_0\) embedding and K9's named variant | C1: the implementation is compared with §3.1 clause by clause; \(U^{-1}\circ U=\mathrm{id}\) on every state used; K9 |
| I2. Matched pre-setting law across setting pairs | C2: exact comparison of the law of the complete pre-setting state, slots and records included; K5 |
| I3. Settings and readouts are local, settings one-step, and neither touches a slot | C3: read and write sets checked on the definitions and on every pre-setting state |
| I4. Separation measured in \(G_\varphi^{\rm ref}\) at \(t_s\) | C4: distances computed for every region read or written in the window |
| I5. All attempts and raw records kept | C5: ledger count equals cohort count per setting pair |
| I6. Eligibility upstream of settings | C6: the eligibility function takes pre-\(t_s\) fields only |
| I7. Nothing chosen after a joint record | C7: every parameter is fixed in §3.2 and §3.4; the code-level commit precedes any joint-record computation, and the result cites it |
| I8. Reuse only on checked hypotheses | C8: each R-row's checks recorded before citation |
| I9. Verdicts over green controls | C9: K1–K10 and K7b recorded before any verdict |
| I10. D, per-configuration marginals and averaged NS kept apart | C10: separate result fields; K4, K7b |
| I11. Exact claims rest on exact arithmetic | C11: integers mod \(2^{16}\), integer offsets, Fractions and \(\mathbb Q(\sqrt2)\); no floating point |
| I12. Formation is produced, not supplied | C12: the slot record at \(t_p\) holds no link on the P\* arm; K8 |
| I13. Link symmetry along every orbit | C13: checked after each factor W, X, T at every tick used |
| I14. L-MON's hypothesis holds where it is applied | C14: no wrap recorded on every orbit used, including \(\phi_b(t_s)\le2^{16}-2\) at the setting site, and \(\delta\in\{0,1\}\) recorded at every \(\lambda\) |

## 10. Outcome classes and reporting

Per question: PASS, FAIL (mathematical refutation within the construction), UNSOURCED (missing physical source), NOT EVALUATED, OPEN or INCONCLUSIVE.

**Chain class, one function.** A failed control or a failed Q0 clause gives INCONCLUSIVE, whatever else holds. Otherwise the first gate of Q0 → F → P → D → NS → B → QB that does not pass decides:

| First gate not passing | Class |
| --- | --- |
| F, P or D, by a missing physical source | STOP-AT-\(\langle\)link\(\rangle\) (L-prod; the setting loader; persistent detection; selection of the pre-setting law) |
| F, P or D, by a mathematical refutation | REFUTED-AT-\(\langle\)gate\(\rangle\); no physical link reached |
| NS | DEPENDENCE-SIGNALLING |
| B | REFUTED-AT-B (dependence without signalling, no CHSH violation) |
| QB, by \(\lvert S\rvert>2\sqrt2\) on a verified representation | REFUTED-AT-QB |
| QB, OPEN | BELL-QB-OPEN |
| none | BELL-WITHIN-QB, conditional on O-K2(P) |

**O-inv-dependent verdicts.** If O-inv is OPEN, the following are OPEN: the general screened ceiling \(\lvert S\rvert\le2\) for every pre-setting law on the classes of K6 and of the removal arm after transfer (H3's theorem form); E(b) for those classes. K6's and K10's measured values on their own laws stand, being exact computations.

Side lines: N, G, E and the §7 hypotheses on their own lines; IP-1, IP-2 and IP-4 each AGREES, DISAGREES or UNDETERMINED; IP-3 DISAGREES as recorded. A DISAGREES on a postdiction is a scoped negative for H-SDC as a physical hypothesis. Every report names the first unsupported link of each chain.

Every negative is stated for H-SDC, P\*, this schedule and this window. It is not a no-go for state-dependent coupling in general, nor for an observer-level extension. A positive verdict establishes the property for this designed configuration only; it adopts nothing and moves no claim outside this record.

## 11. Scope, sources and gates

**Out of scope.** Any other candidate, including the excluded variants of §3.3; adoption of H-SDC or any ledger change (§A.50 items 2 and 6); BELL-QSET; the continuum curvature step; the frozen H-Bell round 1 record; edits to the accepted `PLAN.md`, `RESULT.md` or `PLAN-REVIEWS.md`; manuscripts, Lean and registries.

**Source obligations that remain.** Physical production of free registers and of the pair precursor (R13, L-prod); a physical setting operation and its loader; persistent local detection and the complete event law; physical selection of the pre-setting law; O-K2 joint-test validity and composition (#868), including O-K2(P), on which any QB credit rests.

**QX-6.** QX-6 (#1210) is recorded there as blocked on QX-1 and not authorized. An execution of this plan is not a QX-6 run. H-SDC is a change to the substratum update, not a principle of QX-6's "B" kind. Under #1210 requirement 1, its effect on QX-0 to QX-5 and QX-7 is evaluated before any use of an H-SDC result in quantum-phenomenology work.

## 12. Owner questions

- **Q-2 (IP-3 as test or as constraint).** §2 reserves stationary endpoints as the test IP-3, recorded at plan time as DISAGREES. Making it a selection constraint instead would need a rest slot with lattice-gas stop and start collisions, which can be parameter-free, and a coupling form for a link held in a rest slot, which has no direction whose neighbour it could reassign; the candidate would change, and clause 7 would weigh against it. The plan reviewer recommends keeping IP-3 as a test recorded as DISAGREES, with H-SDC treated as a mathematical exploration of R-form to R-rem in known tension with observation, and any rest-slot successor under its own plan and owner decision. Keep IP-3 as a test, or make it a constraint before acceptance?
- **Q-3 (full plan or direct route, §A.41).** L-MON (§5) decides on paper that, at this construction, the chain cannot pass NS once D holds. Two routes are set out for the owner; the plan does not choose between them:
  - *Full route:* this plan as written, with B, QB and the §7 comparison evaluated wherever the chain or their prerequisites reach them.
  - *Direct route:* L-MON written out on paper with C14; Q0, F, P, D, N, G and E; the postdictions IP-1, IP-2 and IP-4, with IP-3 as recorded; controls K1, K4, K5, K6–K10 and K7b (K5 protects the matched pre-setting law C2 that NS and L-MON's proof use; K4 and K7b protect C10); B, QB and the §7 comparison dropped, together with K2 and K3, which protect only those.

## 13. Review and execution

One independent non-author reviewer, uninvolved in this plan, in the accepted H-Bell plan and its execution, reviews this exact file. The review checks O-rev, O-inv and L-MON as stated, the selection table against the criterion, that each control can fail, the BHK reuse against the accepted §5, and the postdiction citations against their sources. Narrow corrections are re-checked by the same reviewer for the change only. Acceptance is recorded in this directory's review record with the file's SHA-256. Execution requires a separate owner approval of the accepted file and of the route chosen under Q-3; O-K2 (#868), the QX-6 statement of §11 and the existing gates govern it. An approved execution is a paper derivation with small exact checks retained beside a result note; no new gate, tool or simulation campaign is added. Physical measurement sourcing remains **NOT PASSED**, and H-SDC is not adopted.

[p-q1]: https://github.com/amaybaum/incompleteness/blob/e1c193181340d2f0f3c8e64b88feea0ff82e62bc/verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/PLAN.md#L132-L134
[p-23]: https://github.com/amaybaum/incompleteness/blob/e1c193181340d2f0f3c8e64b88feea0ff82e62bc/verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/PLAN.md#L23-L43
[p-51]: https://github.com/amaybaum/incompleteness/blob/e1c193181340d2f0f3c8e64b88feea0ff82e62bc/verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/PLAN.md#L51
[p-75]: https://github.com/amaybaum/incompleteness/blob/e1c193181340d2f0f3c8e64b88feea0ff82e62bc/verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/PLAN.md#L75-L82
[r-3]: https://github.com/amaybaum/incompleteness/blob/e1c193181340d2f0f3c8e64b88feea0ff82e62bc/verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/RESULT.md#L3
[r-10]: https://github.com/amaybaum/incompleteness/blob/e1c193181340d2f0f3c8e64b88feea0ff82e62bc/verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/RESULT.md#L10-L25
[r-157]: https://github.com/amaybaum/incompleteness/blob/e1c193181340d2f0f3c8e64b88feea0ff82e62bc/verification/programmes/oi-qm/reconstruction/hbell-persistent-adjacency-914-20261202/RESULT.md#L157
[main370]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L370
[main424]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L424-L428
[main740]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L740
[sm104]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L104-L106
[sm106]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L106
[sm108]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L108-L110
[sm112]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L112
[sm152]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L152-L156
[sm681]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L681
[sub131]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Substratum.md#L131-L133
[mech2-209]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/mechanism-2-20261108/DESIGN.md#L209
[nr2]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/intervene-substate-results-20261113/NEW-RESULTS.md#L462-L466
