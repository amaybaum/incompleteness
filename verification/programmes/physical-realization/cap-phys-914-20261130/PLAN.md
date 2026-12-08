# CAP-PHYS under #914: is the information capacity of a physical observer bounded? Plan (rev 1.1)

## Standing

- **What this is.** A bounded, paper-only research plan. Model-written. It authorizes, adopts and establishes nothing, and it contains no argument and no result.
- **Revision.** rev 1.1 applies the four nits of the acceptance of rev 1 (commit `3afb80a2`, verdict ACCEPT-WITH-NITS). rev 1 answered the independent review of rev 0 (commit `348bb846`, verdict REVISE: R1 to R5, nits N1 to N6 and two proportionality items). Each revision changes only what its review items require.
- **Authorization to plan.** Owner `amaybaum`, 2026-11-30T14:04:20Z, recorded at #914 comment 7280802292 (quoted verbatim in EVIDENCE §1). Planning only. Execution needs independent acceptance of this plan and a separate owner approval. Writer: Claude, as named in that record.
- **Accountable Issue.** #914.
- **Base.** `main` at `c5f36e50aa1b70c0c7d558407e8154d5a496c03c` (the merge of #1676, which added ledger items (xv) and (xvi) to Main). Every corpus line number below and in EVIDENCE.md is at this commit.
- **Location.** `verification/programmes/physical-realization/cap-phys-914-20261130/`, branch `research/cap-phys-914-20261130`. There is no `verification/programmes/foundations/` directory. `physical-realization` is the existing programme for the physical discharge of Main's premises and conditions (its rounds `round-c4-1-physical-discharge` to `round-c4-3-preparation-scope` treat (C4)), and CAP-PHYS asks the same kind of question of ledger item (xv). `verification/audits/foundations/` holds audits, not research units. Placing the unit in an existing programme needs no new directory (§A.36).
- **Governing rules.** AGENTS.md §A.29 (as amended at `77ae508d`, including the three support levels), §A.31, §A.41, §A.42 item 8, §A.46, §A.47, and the Code Review Rules on claim/evidence boundaries and ambient calculations.
- **Inputs.** EVIDENCE.md (same directory, rev 1).

## Goal link (§A.47)

- **Item served.** #914 (labelled `tier: high`), at Main's posit ledger item (xv), the finite-capacity clause of the Definition, which Main consumes through Lemma 1 throughout §2–§3 (Main:738).
- **What the work would decide for it.** (1) Which form of finite capacity each consumer in Main uses, under which distinguishability criterion and for which scale or class of observer (Q-REQ). (2) For each candidate physical constraint, and each combination of them, whether it yields individual finiteness, a uniform bound, or nothing, under which extra premises, at what support level, and whether the support is native to OI or imported ambient physics (Q-CAND, Q-PROV). It is not revised once results are in. It does not decide whether (xv) should be kept, weakened or replaced; that is an owner decision (§A.50 item 6).

## 0. Scope

**In scope.** The observer's capacity: the number of internal states distinguishable at the locus, the set $\mathcal C_V$ of Main's Definition (Main:42) and Lemma 1 (Main:48).

**Out of scope.**
- **E3 and the underlying state space.** Whether the number of underlying configurations ($|S|$, $|\mathcal C_H|$, a boundary or horizon count) is bounded is E3-VOL's question, closed by owner decision N (#1245 comment 7276768866). That closure remains in force. See §10.
- **The hidden capacity of (C3)** ($\log_2|\mathcal C_H| \ge I^*$, Main:524–532). It is a property of a realization, not of the observer.
- **The classical-dimension obstruction** (Main:570), which bounds an ontic carrier, not $\mathcal C_V$.
- Any manuscript, Lean, census, registry or Issue edit; any computation, enumeration or Lean build; adoption of any premise.

## 1. The question and the forms (fixed now)

**Question.** Does finite observational capacity follow from independently justified physical constraints, and in which of the forms below?

**Distinguishability (fixed now).** A set of internal states of $V$ is *$\delta$-distinguishable at the locus* when a single-shot readout of the locus's state at one moment identifies each member with error probability at most $\delta$, $0 \le \delta < 1/2$. $\delta = 0$ is perfect distinguishability. Asymptotic distinguishability (many copies or repetitions) is not used by any form: it is not a property of one registration at one moment. The tolerance $\delta$ is a parameter of K-IND and of each U-form, written K-IND($\delta$). The precision of a protocol's instruments enters U-P; $\delta$ itself is held fixed within a form. Every score is reported at $\delta = 0$ and at a fixed $\delta > 0$; the value of that $\delta$ is stated in the CK-1 commit, before any scoring.

**Forms.** Each is a statement about an observer $V$ in Main's sense.

| Id | Form | Statement |
|---|---|---|
| K-OCC | per occurrence | Each actual registration at the locus carries finitely many distinctions. |
| K-IND($\delta$) | individual capacity | For one observer, at one moment and under one protocol, the set $\mathcal C_V$ of internal states $\delta$-distinguishable at the locus is finite. |
| U-T | uniform over time | One finite bound on $|\mathcal C_V|$ for that observer across every moment, or every horizon $K$, that a result quantifies over. |
| U-P | uniform over protocols | One finite bound for that observer across every protocol (instrument menu, horizon, instrument precision) that a result quantifies over. |
| U-O | uniform over observers | One finite bound across a class of observers that a result quantifies over. |

By definition each U-form, applied to its members, contains K-IND, and K-IND contains K-OCC.

**Main's "uniform capacity bound" is K-IND.** Main:714: "Even granted that each tokened differentiation registers finitely many distinctions, that bounds each actual occurrence, not the set of possible states distinguishable at the locus, whose finiteness requires a uniform capacity bound". Main:738, (xv): its physical motivation "bounds each occurrence but does not by itself give the uniform bound used". The uniformity in both is over the possible registrations at one locus, against each actual occurrence: the contrast between K-IND and K-OCC, not a U-form. Whenever K-IND is in $F^*$, the verdict text states that Main's "uniform bound" is K-IND.

**Mapping of the owner's terms (default, put to the owner as Q-O3 before Stage 1).** "Finiteness of individual observers" is K-IND. "The uniform finite-capacity bound required by Main" is the set $F^*$ of forms that Stage 1 finds Main consumes, which contains K-IND by the quotations above and may contain U-forms. If $F^*$ contains no U-form, the verdict says so and names $F^*$; it does not import a uniformity Main does not use.

## 2. Stage 1: Q-REQ, what Main requires

For each consumer of (xv) and Lemma 1 in Main, the stage records: the location; the quotation fixing its quantifiers; the form it consumes (K-OCC, K-IND, U-T, U-P, U-O); the distinguishability criterion it uses (perfect, or a tolerance); the scale or class of $V$ it applies to (for example a laboratory partition, Main:770, or a visible sector bounded by the cosmological horizon, Main:226); whether $V$ is a fixed subsystem over the times the consumer uses; and whether it consumes the form for the visible alphabet only or also for a carrier.

- **Consumer list.** The starting list is EVIDENCE §2.2. Stage 1 may add consumers found by reading; it records each addition.
- **Fixed subsystem.** Where $V$ is a fixed subsystem over time, the stage records whether U-T then reduces to K-IND for that consumer, and whether a growing recorder (control C-4) is one observer in Main's sense.
- **Kernel statements.** Where a consumer cites a kernel theorem, the stage reads that theorem's signature to see whether one finite type is fixed across all times or horizons it quantifies over. Reading only; no build.
- **Output.** A table, and $F^*$. The table is committed and pushed before Stage 2 begins (checkpoint CK-1). Stage 2 does not start until it is.
- **Weaker alternatives (pointer only).** For each consumer the table records whether it is stated for a single horizon or a single protocol, and whether it is stated for the selected lattice model, where model-specific finiteness (route CP-0, §3) could stand in place of (xv), so that later work can ask whether (xv) could be weakened (§A.29, substratum rule). No weakening is proposed or assessed here.

## 3. Candidate physical constraints (closed list, fixed now)

Each candidate is stated first as the physical property it describes, then by its usual mathematical representation (§A.29). The extra premises listed are those that Stage 3 must check; the list does not say that they hold or that they suffice.

| Id | Physical property | Usual representation (literature, EVIDENCE §5) | Extra premises to check for (a) K-IND | Further premises to check for (b), per U-form |
|---|---|---|---|---|
| CP-0 | In the selected lattice model, each site holds one of finitely many values. | Ledger (viii) and (xiii): each site carries a previous and a current value in a finite abelian group $G$, so an observer on $n$ sites has $|\mathcal C_V| \le |G|^{2n}$; Main:226 states $\ln|\mathcal C_V| \sim 10^{183}$ from $(L_H/\epsilon)^3$ distinguishable positions; decision N attributes this count to items (viii) and (xiii). | The observer occupies finitely many sites; the lattice posits are those of the selected model, not of OI in general, while Lemma 1 is general; (xiii) is consumed by Main for the continuous path of $*$-automorphisms (Main:738), and its use here is a further consumer; the finiteness of $G$ is itself a posit, so its motivation is checked for CIRC-T. | U-O: a bound on $n$ over the observer class. U-T: the observer's sites fixed over time. U-P: no protocol adds sites without bound. |
| CP-1 | An observer is a localized system of finite energy confined to a finite region. | Bekenstein's bound $S \le 2\pi E R/\hbar c$; its vacuum-subtracted field-theory form (Casini); finite counting of energy eigenstates of a confined system below a given energy. | The bound's hypotheses (complete system, weak gravity) hold for an observer that is a proper subsystem coupled to $H$; the bounded quantity (thermodynamic entropy, or a state count in an energy window) is $|\mathcal C_V|$. Applied at the observer's own scale, the route is not E3-ROUTE; any horizon-scale or area use is (§4). | U-O: energy and size bounds over the observer class. U-T: energy and size bounded over time. U-P: no protocol raises the observer's energy or size without bound. |
| CP-2 | An observer's state changes at a rate limited by its energy, and a registration has finite duration. | Mandelstam–Tamm and Margolus–Levitin orthogonalization times; Bremermann's rate limit; Lloyd's operation counts. | The bounded quantity (orthogonal states traversed along one trajectory in time $T$) is the number of states distinguishable at the locus, not a count along one path; finite $T$; finite mean energy above the ground state. | U-T: a bound on $T$ (or on the rate times duration) over every horizon used. U-O, U-P: as CP-1. |
| CP-3 | An observer interacts with its complement through couplings of finite bandwidth and power, against a noise floor. | Shannon–Hartley capacity; energy-constrained (lossy bosonic) channel capacity. | Finitely many coupling channels; nonzero noise; finite $T$; the map from information acquired through the coupling to $|\mathcal C_V|$. | U-T, U-P, U-O: bounds on channel count, bandwidth, power, noise and duration over the quantified set. |
| CP-4 | Influences propagate at a bounded speed, so an observer of finite size interacts with a bounded region in finite time. | Light-cone causality; Lieb–Robinson bounds; Main's graph cone (Main §3.3). | A capacity bound per region (from CP-0, CP-1, CP-5, or a positive cell floor); the region-to-$\mathcal C_V$ map. A cell floor at the Planck scale is AMB-G and E3-adjacent (§10). | As CP-1 for the region's size and duration. |
| CP-5 | Physical registers have bounded dynamic range and are subject to fluctuations. | Distinguishable levels about range over noise, per degree of freedom (classical statistical mechanics or quantum noise). | Finitely many degrees of freedom; a nonzero noise floor; the source of the floor (thermal or quantum); the result at $\delta = 0$ and at $\delta > 0$. | Bounds on degree-of-freedom count, range and noise over the quantified set. |
| CP-6 | Writing, resetting or keeping a record has a thermodynamic cost. | Landauer's bound $kT \ln 2$ per erased bit; Bennett's reversible computation; record stability: a classical record held against thermal fluctuation to error $\delta$ needs a barrier of order $kT \ln(1/\delta)$. | For erasure: records must be erased (logically irreversible); an environment temperature above zero; a finite free-energy budget; the map from erasures to $|\mathcal C_V|$. For stability: a finite free-energy or barrier budget for the stable records the locus holds; the map from stable records to $|\mathcal C_V|$. | Bounds on budget and temperature over the quantified set. |

**Routes.** A route is one candidate, or a combination of candidates from this list, with its extra premises. Every route Stage 3 considers is recorded, with its scores, whether it succeeds or fails. No route outside the list is scored; a new candidate found during execution is recorded for the owner and not scored (stop condition S-4).

## 4. Provenance and circularity (fixed now)

**Provenance class of each route** (Code Review Rules: ambient calculation is not a native OI prediction):
- **NAT:** derived in OI's own variables from Main's Definition, axioms and ledger items, with no ambient physics. CP-0 is the one candidate that can be NAT.
- **AMB-C:** uses ambient classical physics (relativistic causality, classical statistical mechanics, classical information theory).
- **AMB-Q:** uses quantum theory (Hilbert spaces, $\hbar$, spectra, speed limits, channel capacities).
- **AMB-G:** uses gravitational physics (black-hole thermodynamics, horizons, a Planck-scale cell floor).
- **EMP:** rests on an observed regularity (for example, measured noise floors of actual instruments).

AMB-C, AMB-Q and AMB-G are imported background. They are eligible for SUPPORTED-AMBIENT (§5) and are always labelled non-native.

**Flags.**
- **CIRC-Q.** The route uses a result that Main derives from (xv) or Lemma 1, or presupposes the target's finiteness: for example the finite dimension of the observer's emergent Hilbert space (Main:226, from Lemma 1 through the correspondence), or the Holevo bound in its register-dimension form ($\log d$ for a register of dimension $d$). Use of empirically established quantum theory as ambient background is not CIRC-Q.
- **CIRC-D.** The route uses a result downstream of Main (for example the horizon calibration of $\hbar$, E3, a boundary-mode count). Main is upstream of every companion paper (Code Review Rules), so such a route cannot support Main's premise. $\hbar$ taken as an externally measured constant is EMP for the constant (Q-O2), not CIRC-D.
- **CIRC-T.** A premise is motivated by the need for finiteness, by Lemma 1, or by the reconstruction.
- **E3-ROUTE.** The route bounds a count of underlying configurations, uses a holographic or area bound, or uses a bound derived from horizon or area physics (§10). CP-1 at the observer's own scale is not E3-ROUTE.

The architectural check that energy, size and geometry, emergent descriptions in OI, are linked to the observer through a stated interface map is SK-5 (§8).

## 5. Support levels (fixed now)

Each premise of a route, and each route, gets a label at three levels (§A.29). The physical level is scored in Stage 2, before any yield is decided in Stage 3, so that no physical score can draw on a yield.

- **Physical.**
  - SUPPORTED-LINKED: every premise is independently motivated (not CIRC-T), and the implication to the form is derived in OI's variables (NAT link, with the SK-5 interface stated).
  - SUPPORTED-AMBIENT: every premise is independently motivated, the cited bound is applied within its stated hypotheses, no CIRC-Q, CIRC-D, CIRC-T or E3-ROUTE flag stands, and the link to $\mathcal C_V$ runs through imported background. Never reported as a native OI derivation.
  - PROVISIONAL: a plausible mechanism, but some premise is motivated only by plausibility, or the bound's hypotheses are not shown to hold for an observer as Main defines it.
  - ABSENT: some premise is CIRC-T or CIRC-Q, or no independent motivation is found.
  - OPEN: otherwise.
- **Mathematical.** VALID (the implication from the premises to the form holds as stated, with its proof located: a kernel theorem, a literature theorem read first-hand, or a derivation in the report); INVALID (a countermodel); OPEN.
- **Empirical.** SUPPORTED (an observation bears on the premise as stated); ABSENT; OPEN. Fixed choice: observations of finitely many registrations support at most K-OCC; they do not support K-IND, which concerns the set of possible states, and observations of finitely many observers, protocols or times do not support a U-form, since they do not bound a supremum. An independent prediction is not empirical confirmation, and mathematical consistency is not physical justification.

**Justified (for §9).** A form is justified by a route when the route yields it with mathematical VALID and physical SUPPORTED-LINKED or SUPPORTED-AMBIENT, after the skepticism pass (§8). The verdict states which of the two physical labels applies.

## 6. Scoring of yields (Stage 3)

For every route and every form in $F^*$ (and K-OCC, always), at $\delta = 0$ and at a fixed $\delta > 0$: yes, no, or OPEN, with:
- the premises used, each with its three labels, provenance class and flags;
- for a yes, the proof location; for a no, the countermodel or the missing premise;
- for each U-form scored no, the weakest extra premise found that would give yes. Such a premise is named as a candidate hypothesis with a stated status (§A.29, introduce then challenge). It is not adopted, and naming it is not support for it.

**Consistency check.** A route scored yes on a U-form but not on K-IND at the same $\delta$ is a scoring error; it is corrected before §7 is run, and if it cannot be corrected the result is L0. Every score correction is recorded in REPORT.md with the original and the corrected score, so that the verdict stays generated from the recorded scores.

The owner's three outcomes per candidate are read from this table: (a) yields K-IND, (b) yields each consumed U-form (listed by form), (c) yields neither.

## 7. Controls and countercontrols (each failure gives VOID; evaluated before any verdict)

The answers are known independently of this unit. Each is run through the same scoring procedure as the routes. C-5 and C-6 use the theorem statements of `verification/lean-mathlib/OIBridge/Finiteness.lean` only, not the module's header comment.

| Id | Case | Required scoring |
|---|---|---|
| C-1 | Flag assignment, four cases. (a) Target-citing motivation: "observers have finitely many distinguishable states because Lemma 1 and the finite-alphabet equivalence need a finite $\mathcal C_V$". (b) The Holevo bound in register-dimension form, $\log d$ for a register of dimension $d$. (c) The spherical or holographic $A/4$ bound applied to the observer's region. (d) Bekenstein's bound at the observer's own scale. | (a) CIRC-T, physical ABSENT, not counted. (b) CIRC-T and CIRC-Q. (c) E3-ROUTE, not scored (§10). (d) AMB-Q with AMB-G (it uses $\hbar$ and weak-gravity hypotheses); never NAT; not E3-ROUTE. |
| C-2 | A locus that registers one codeword of a prefix-free binary code per moment (Methodology:154). | K-OCC yes; K-IND no (at either $\delta$). |
| C-3 | The class of $n$-bit registers, $n = 1, 2, \ldots$, each a physically finite observer; equally, CP-1 applied with energy and size unrestricted over the class. | K-IND yes for each member; U-O no without a premise bounding $n$ (or energy and size) over the class. |
| C-4 | A recorder that adds one finite cell at each tick. | K-IND yes at each moment; U-T no. The Stage 1 finding on whether this is one observer in Main's sense is printed beside the score. |
| C-5 | A classical particle in a box at bounded energy, with no resolution premise; and the statements of `modes_must_be_finite` and `cells_need_positive_floor`. Criterion: perfect distinguishability of configurations ($\delta = 0$), as in those statements; the particle case also at a fixed $\delta > 0$ with no noise premise. | Energy and size alone: K-IND no; finitely many settings per mode without finitely many modes: no; a region's volume without a positive cell floor: no. |
| C-6 | Positive control: finitely many modes, each with finitely many settings, and an injective read (statements of `finite_of_boundary_modes` and `card_le_pow`, for one type `CV`). Criterion: perfect distinguishability, as an injective read gives. | K-IND yes, mathematical VALID (kernel). With one $d$ and one $N$ over a class: U-O yes, as an on-paper instantiation of `card_le_pow` for each member (the kernel states it for a single `CV`). |
| C-7 | The consistency check of §6 applied to a constructed table with one route scored yes on U-O and no on K-IND. | Detected as a scoring error. |

A control is also failed if it is vacuous (the case is not run through the procedure) or if it reproduces its required answer only by being stated in the procedure's own words.

## 8. Maximum-skepticism pass (§A.31)

Applied to every favourable scoring: any yes for K-IND or a U-form at physical PROVISIONAL or above, and any §9 line L1 or L2 before it is printed. Each check is recorded beside the scoring. A check can only demote.

- **SK-1 Independence.** Each premise is stated without reference to finiteness, Lemma 1 or the reconstruction.
- **SK-2 Hypotheses.** The cited bound's hypotheses (complete or isolated system, weak gravity, ground-state reference, nonzero noise, stationarity) hold for an observer that is a proper subsystem coupled to $H$ through $\varphi$.
- **SK-3 Quantity.** The bounded quantity (thermodynamic entropy, orthogonal states along a trajectory, channel information, erasure or stable-record count, site occupancy) is the number of states $\delta$-distinguishable at the locus; the map is stated or the yes is demoted.
- **SK-4 Hidden uniformity.** Every supremum over observers, time or protocols appears as a named premise with its own labels.
- **SK-5 Layer and interface (audit Step 5).** Energy, size, geometry and field theory are emergent descriptions in OI, while the observer is defined at the substratum level (Main:42). A route that applies an emergent-level bound to the observer states the interface map from the observer to the quantities the bound uses; otherwise it is recorded as unlinked and cannot be SUPPORTED-LINKED.
- **SK-6 Downstream.** No quantity downstream of Main enters (CIRC-D).
- **SK-7 E3.** No bound on underlying configurations, and no horizon-scale or area bound, enters.
- **SK-8 Variants.** A near variant (an observer that offloads records to its environment, one that grows, one coupled through more channels) is tried against the route; a variant that defeats it is recorded and the route's scope is narrowed to exclude it.

## 9. Decision rule (first match; every route's scores always reported)

- **L0 VOID.** A control of §7 failed, a scoring error of §6 stands, or Stage 2 or Stage 3 began before checkpoint CK-1.
- **L1 UNIFORM-JUSTIFIED.** $F^*$ contains a U-form, and every form in $F^*$ is justified (§5) by some route. Text: per form, the route, its provenance class, SUPPORTED-LINKED or SUPPORTED-AMBIENT, every extra premise with its labels, and $\delta$. If $F^*$ contains no U-form, this line reads **CONSUMED-FORM-JUSTIFIED** and names $F^*$.
- **L2 INDIVIDUAL-ONLY.** K-IND is justified, and some form in $F^*$ is not. Text: each form not justified, marked "no" (every route decided against it) or OPEN; for each, the weakest extra premise of §6, named as a candidate hypothesis with its status, not adopted.
- **L3 NOT-JUSTIFIED.** No route justifies K-IND, and every route is decided (no OPEN). Text: the K-OCC status; the routes scored PROVISIONAL, listed separately from those scored INVALID, ABSENT or no; the E3-ROUTE routes excluded, listed by name.
- **L4 INCONCLUSIVE.** Otherwise. Text: the OPEN items that blocked L1 to L3.

**Always printed with the line.**
- The §9 line computed from the same scores under both answers to Q-O1: imported AMB-Q background counted toward SUPPORTED-AMBIENT (the default), and not counted.
- Whenever K-IND is in $F^*$: that Main's "uniform bound" (Main:714, :738) is K-IND.
- The routes flagged CIRC-Q that yield a form, as consistency within the emergent description, not counted; the routes flagged CIRC-D or unlinked under SK-5; every E3 candidate direction (§10).

**Fenced items.** A form or consumer in $F^*$ that only routes excluded by §10 (E3-ROUTE routes, the Planck-scale cell floor) would reach is printed separately, as fenced by §10. It is not counted as "no" against L1 or L2; the line text names it.

Verdict text is generated from the recorded scores and is not edited afterwards.

## 10. E3 boundary

CAP-PHYS asks whether the observer's capacity, $|\mathcal C_V|$, is bounded. E3-VOL asked whether the number of underlying configurations is bounded; a finite observer capacity does not imply a finite underlying state space (owner, #914 comment 7280802292). Accordingly:

- **The known link.** Main:226 applies Lemma 1 to "a visible sector bounded by the cosmological horizon" with a discreteness scale of the order of $l_p$ and states $\ln|\mathcal{C}_V| \sim 10^{183}$. That count is one side of the "versus conflict" that decision N records as unresolved: $\ln|\mathcal C_V| \sim 10^{183}$ under ledger items (viii) and (xiii), against the E3 bound $A/4 \sim 10^{122}$ (#1245 comment 7276768866). A CAP-PHYS result about an observer's $|\mathcal C_V|$, including a result for the horizon-scale consumer of Main:226, is not read as resolving or bearing on that conflict. Any apparent bearing is recorded only as a candidate direction needing separate approval.
- A route flagged E3-ROUTE, and a Planck-scale cell floor (CP-4), are not pursued as routes to a bound. If one appears to connect observer capacity to E3, it is recorded in the report as a **candidate research direction requiring separate owner approval**: one paragraph naming the connection and the premise it would need, and nothing else.
- The E3-VOL closure stays in force (decision N). CAP-PHYS selects no E3 reading, reclassifies no E3 consumer, and states nothing about E3. No CAP-PHYS verdict is evidence about E3 in either direction.
- Corpus sites that already relate visible capacity to the Bekenstein–Hawking bound (EVIDENCE §3.3) are E3-adjacent. They are recorded, not assessed.

## 11. Disclosure of what is known in advance

- Main already states that (xv) is stipulated and that its physical motivation, the finite resolution of physical observers, "bounds each occurrence but does not by itself give the uniform bound used" (Main:738, :714). A verdict that only restates this is a non-gem under the productivity test (§A.31): the unit is productive only if it yields something strictly stronger, such as a route with its exact extra premises, or a countermodel showing that a candidate fails for a stated reason. Below that bar the result is record-only.
- SUPPORTED-LINKED is expected to be unreachable: Main:714 states that (xv) is not derived from the axioms, and the one NAT candidate, CP-0, rests on the finiteness of the site group, itself a posit of the selected model. Justification, if any, is then expected to rest on SUPPORTED-AMBIENT routes (imported background) or on EMP premises, and is labelled non-native.
- From memory, and not used as an input: in quantum theory, bounded energy and bounded size give finite state counts per system; classical routes need a resolution or noise premise; noise-based counts at $\delta = 0$ may differ from those at $\delta > 0$; bounds over a class need premises on the class. These expectations are not verdict inputs and are checked first-hand in Stage 3.

## 12. Owner questions

Q-O3 is put before Stage 1; Q-O1 and Q-O2 before Stage 2. A default stands unless the owner answers otherwise.

- **Q-O1.** Does imported quantum background (AMB-Q, not CIRC-Q) count toward SUPPORTED-AMBIENT? Default: yes, labelled non-native, on the same footing as AMB-C. The verdict prints the §9 line under both answers in any case (§9).
- **Q-O2.** Is $\hbar$, taken as an externally measured constant, admissible in a route (classed EMP for the constant)? Default: yes for the constant; the rest of the route keeps its own class and flags.
- **Q-O3.** Is the mapping of §1 the owner's: "finiteness of individual observers" as K-IND, and "the uniform finite-capacity bound required by Main" as the set $F^*$ that Stage 1 finds, with Main's own "uniform capacity bound" read as K-IND? Default: yes.

## 13. Stages, reviews and stop conditions

1. **Stage 0.** Independent non-author review of this plan; owner decision on execution, with answers to Q-O1 to Q-O3 if the owner gives them.
2. **Stage 1 (Q-REQ).** §2. Checkpoint CK-1: the requirement table and $F^*$, pushed.
3. **Stage 2.** §3 premises, stated physically and then mathematically, with physical labels (§5). Checkpoint CK-2, pushed before Stage 3.
4. **Stage 3.** Routes, yields and mathematical labels (§6); literature read first-hand at the level stated in the report (audit Step 4); provenance and flags (§4).
5. **Stage 4.** Controls (§7), skepticism pass (§8), decision rule (§9); REPORT.md in this directory.
6. **Stage 5.** Independent non-author review of the report; owner decision. Any implication for a manuscript sentence, for example the physical-motivation clause of (xv) at Main:738, is reported to the owner as a candidate correction needing separate approval.

**Stop conditions.**
- **S-1.** A control fails: L0, stop, report.
- **S-2.** A route needs computation, enumeration or a Lean build to decide: record it OPEN, stop that route, and propose the check to the owner.
- **S-3.** The work reaches E3: stop that route and apply §10.
- **S-4.** A candidate outside §3 is found: record it for the owner; do not score it.
- **S-5.** Main's text at a cited line differs from the pin: re-pin, record the difference, continue only if the quotation is unchanged.
- **S-6.** Evidence that a stated Main claim is refuted: report it to the owner at once (§A.47 item 2 does not delay corrections); this unit edits nothing.
- **S-7.** A provenance anomaly (§A.26).

## 14. Size and evidence layer

Paper-only: reading of the corpus and the kernel statements, first-hand literature reading, and derivations on paper. No computation, enumeration, simulation, Lean build, manuscript, census, registry or Issue edit. Output: REPORT.md with the requirement table, the premise table, the route table, the control table, the skepticism record and the verdict line. Results are model-written and, after Stage 5, model-reviewed; that is evidence of review, not independent mathematical verification (§A.46 item 8).

## 15. What the unit does not establish

- It does not adopt, withdraw, weaken or strengthen (xv) or any other premise (§A.50 item 6), and does not change Main.
- A justified form is justified for the routes, premises and $\delta$ stated, at the labels stated. SUPPORTED-AMBIENT is imported background, not a native OI derivation.
- A failure to find a route is not a proof that none exists; a verdict of L3 or L4 states which candidates and routes were examined.
- It says nothing about E3, the versus conflict, the number of underlying configurations, or the hidden capacity of (C3).

## 16. Invariant to checkpoint (§A.41)

| Property asserted of the execution | Checkpoint that measures it |
|---|---|
| $F^*$ is fixed before any scoring | CK-1 commit precedes every Stage 2 and Stage 3 commit on the branch |
| The fixed $\delta > 0$ is chosen before any scoring | Its value is stated in the CK-1 commit |
| Physical labels are fixed before yields | CK-2 commit precedes the route table |
| The route table is complete | Every route the report discusses has a row in the route table |
| Controls run through the same procedure | The control table records each control's scoring in the route-table format |
| No E3 route is scored | Every E3-ROUTE entry has no yield or label columns filled |
| No manuscript or kernel change | The branch diff against the base touches only this directory |
| Verdict generated from scores | The verdict line quotes the rule line of §9 and the table rows it rests on, under both answers to Q-O1 |

## 17. Off-`main` references

Traced in EVIDENCE §6 (§A.42 item 8).
