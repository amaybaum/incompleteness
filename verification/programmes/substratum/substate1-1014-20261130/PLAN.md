# SUBSTATE-1 (#1014): finite observational and boundary capacity over an infinite substratum. Plan rev 1

## 0. Standing

- **What this is.** A plan for a research unit, written by a model. Rev 1 answers the independent review of
  rev 0 (`778aff64`, PR #1684, verdict REVISE). EVIDENCE §6 maps each review item to its change.
- **Authorization.** Owner `amaybaum`, #1014 comment 7285203480 (2026-11-30T16:46:24Z), quoted:
  "Confirmed. Authorize lightweight planning for OI-QM-APPROX-2, SUBSTATE-1 and GRAV-PHYS." and
  "SUBSTATE-1 (#1014): Investigate finite observational and boundary capacity without restoring A1 or
  reopening E3." and "Apply the amended §A.29 physical-first methodology to all three. Independent plan
  acceptance and separate execution approval remain required."
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. All line numbers are at this commit.
- **Not authorized.** Execution; freezing this plan (§A.50 item 5, owner's act); any premise adopted or changed
  (§A.50 item 6); manuscript edits; theorem regrades; workflow dispatch; F/E; merge. #1014: "No manuscript edits
  or theorem regrades here."
- **Goal link (§A.47).** Item served: #1014, under #1007 and #914. This plan decides whether the finite
  capacities that Main and GR consume can hold over an unbounded or continuum substratum under a stated
  hypothesis that is neither A1 nor E3, and which capacities cannot. It names no expected outcome.

## 1. Fixed boundaries

- **A1 (retired; restoring it is not allowed).** "(A1) Finiteness. The configuration space S is finite." (Sub:92 at
  `feca0cd4`; Main ledger item (ii), absent at the pin.) GR:58/:88's H-count keeps a finite total system as a
  condition scoped to its own conclusion (A1-EXIT row X-71).
- **E3 and E3-ADM (closed under decision N).** Sub:82. Decision N (#1245 c.7276768866, quoted at #914):
  - E3 is a named, unjustified posit;
  - no count, entropy or admissibility reading is privileged;
  - the conflict between `ln|C_V| ~ 10^183` (Main:226) and `A/4 ~ 10^122` is unresolved.

  "E3-ADM | Remain closed under decision N" (#914 c.7282543616). The bound shared by all observers (U-O) is out
  of scope.
- **GRAV-PHYS (#873, #1245)** owns the following, each classed 𝓘2 in G3 PLAN:96–99:
  - the first law;
  - β_E = ∂s_H/∂E as identified through it;
  - T_cl, ε and s_H = σA/ε²;
  - GR:58's sub-clause "by the choice of energy zero, no energy".

  SUBSTATE-1 uses an abstract conserved shell only (Q-HC).
- **OI-QM-BRIDGE-2 (#1211)** integrates the survival ledger. SUBSTATE-1 edits no integration record.
- **Not duplicated.** CAP-PHYS (deriving K-IND), FACT-PHYS (factorization uniqueness), MIX-PHYS (mixing axes),
  P7B (the decoupled shell count, cited in §5). No diffusivity work.

## 2. Target

**Infinite substratum classes** (test classes, none adopted):
- **Σ-Z.** ℤ^d with a finite alphabet per site.
- **Σ-C.** A continuum carrier per site with Haar measure. Two named instances come from #1009's carrier
  (`85c20ea4`), both the 1-D lattice wave map:
  - Σ-C(R): site values in R/Z;
  - Σ-C(p): site values in the p-adic integers Z_p.
- **Σ-H.** A hidden sector of any cardinality beyond a finite collar.

Σ-Z and at least one Σ-C instance are required for COEXIST (§6). Σ-H is required only for the consumers stated
on deep sectors (GR:132).

**𝒞_V in Σ-C.** 𝒞_V is the image of the observer's finite partition π_V of the carrier of V (as in #1009: an integer
linear form read through finitely many cells). It is not the carrier of V.

**Capacities and what consumes each.**

| Id | Capacity | Consumers at the pin |
|---|---|---|
| K1 | Finite 𝒞_V per observer; scored for consistency only, since ledger (xv) is in L | Main:42, :48, :738 (xv); finite-horizon equivalence (Main:548, :554); Main:608 |
| K2 | Finite boundary-mode count and per-mode entropy σ ≤ ln q (GR:98) | GR:90; Boundary-only Lemma (GR:112–130); deep-sector gauge Corollary (GR:132, :138); T_cl and gap equation (GR:150), pre-marked IMP-𝓘2 |
| K3 | `I(V;V^c) ≤ |∂V| log₂ q`, uniform class under H-µ(φ,Θ) (SM:122, :124) | SM:150 area-law step |
| K4 | Finite records over an accessible window, with no all-time cumulative bound | readback lemma; (C4) at an accessible order; finite-horizon equivalence |

**All-time consumers** (named by Main line; re-derived at CK-1): Main:548/554; Main:115, :139, :145 (on a finite
representative); Main:652.

**Target statement.** For each candidate, each class and each capacity: are the capacity and its consumers' proofs
consistent with |S| unbounded? #1014's own question, #1009's carrier with a finite observer boundary, is answered
through Σ-C(R) and Σ-C(p) only. Any part of #1009 beyond those two instances stays open, and the verdict says so.

## 3. Candidates (named, provisional, not adopted)

Dossiers, predictions and rejection criteria are frozen at CK-1.

**Weaker-is-preferred ordering.** It is fixed now and decides between surviving candidates.
- C is weaker than C′ when every model of C′ is a model of C.
- If two candidates are incomparable, the one with fewer primitive clauses is preferred.
- A remaining tie is reported as such.

**Non-restatement test (R7).** A prediction passes only if all three hold:
- it concerns a quantity absent from the candidate's definition and from K1–K4;
- it does not follow from them by data processing or monotonicity alone;
- it is stated at CK-1 and not revised afterwards.

None of the tentative predictions below is yet known to pass. COEXIST may be unreachable for every candidate.

**H-BW (finite coupling bandwidth; observer boundary as FACT-PHYS's H-OBS).**
- *Statement.* "b bits" is a combinatorial notion:
  - for each link ℓ into an observer's collar B, the receiving site's update depends on the sending site's value
    only through a map g_ℓ onto a set of at most 2^b values, at every tick;
  - b = ∞ means no such factoring exists;
  - V is a region of bounded coupling-graph diameter (H-OBS, cited from `a919890e` and not re-scored; Main:760
    restricts one theorem to such V).

  No law enters the definition.
- *Observational motivation.* Interactions exchange quantized charges and quanta, so each elementary exchange has
  a finite outcome alphabet.
- *Preserved results* (claimed for Σ-Z and Σ-H; "needs new proof" in Σ-C, §5). K1, K4. The K2 boundary count.
- *Tentative prediction.* Where the factoring maps close into a finite quotient of the collar and V dynamics, the
  readouts that factor through it return exactly (Γ_L = I), which gives P-indivisibility by the stochastic-inverse
  lemma. In Σ-C(p) this is #1009's finding for the lowest digit. To be tested under the non-restatement test.
  The quotient is a finite factor. T-DEP checks that no result is applied to S itself.
- *Rejection.* Reject if any of these holds:
  - (a) the prediction or a claimed capacity also holds at b = ∞;
  - (b) b is fixed from σ, ħ or σ = 1 nat (CIRC-FIT);
  - (c) the candidate is consistent with every outcome of the Q1 tests.

**H-DEC (hidden-state decoupling).**
- *Statement.* Beyond a collar, the deep sector carries one normalized law ν, fixed independently of the shell
  energy. Either the dynamics is a product of the collar map and a ν-preserving bijection of the deep sector, or
  the deep sector is coupled only through the cone.

  In Σ-Z and Σ-H this is P7B's H4 together with its decoupled product dynamics. H-DEC is new only in Σ-C.
- *Observational motivation.* Cluster decomposition: laboratory statistics do not depend on distant unobserved
  matter.
- *Preserved results.* The deep-sector gauge Corollary under (D1)–(D5) in Σ-Z and Σ-H. Q-HC (§5).
- *Tentative prediction.* None known beyond P7B. Recorded as "none" unless one passes at CK-1.
- *Rejection.* Reject if any of these holds:
  - (a) the witness model's ν has finite support or is unnormalized;
  - (b) the candidate uses H-BD's E3-coupled U* clauses (#914 T6);
  - (c) in every Σ-C instance, decoupling leaves V with no hidden influence at any accessible step (C1 fails).

**H-ACC (accessibility limits).**
- *Statement.* Records and bounds are needed only on accessible horizons K.
- *Observational motivation.* Finite observer lifetime and finite signal speed.
- *Preserved results.* K4; the finite-horizon equivalence. The all-time consumers are rechecked with K finite.
- *Tentative prediction.* None known.
- *Rejection.* Reject if restricting to accessible horizons changes the statement of a Main theorem that is not
  already horizon-scoped. That would be a theorem regrade, outside #1014.

**Scored combination.** H-BW + H-DEC, for Q-HC in Σ-C only. No other combination is scored.

## 4. A1 / E3 guard and the restatement detector

**Definitions.** L is Main's posit ledger at the pin. A *sector* is an infinite set of sites, or the whole hidden
complement. A bound on a single site's alphabet or a single link's alphabet is never flagged.

**A1-RESTORE** holds if any of:
- (a) L ∧ C ⊢ |S| < ∞;
- (b) C bounds the configuration space of a sector;
- (c) C selects the counting measure on all of S;
- (d) H-count's finite-total clause is used as a premise of any result other than GR:58's own conclusion, or is
  stated without GR:58's scope;
- (e) C, or a law that C selects, has finite support on S or on any sector beyond V ∪ B.

**E3-REOPEN** holds if C, as a premise, does any of:
- (a) posits a bound on a region's bulk count or entropy as a function of its boundary measure;
- (b) selects an E3 reading (E3-C or E3-S);
- (c) supplies a law or criterion whose role is to bound the count or entropy of a region's fundamental
  configurations;
- (d) takes a bound from holographic or Bekenstein bounds (Main:714), or uses E3 in any step;
- (e) fixes a per-area coefficient κ for area scaling;
- (f) addresses the ln|C_V| versus A/4 conflict.

Not flagged under E3-REOPEN:
- a local per-link or per-site property that can be stated on one link independently of region geometry;
- K2 at GR:90's existing status;
- K3 (a mutual-information statement);
- a normalized law that enters only as the hypothesis of a named result ((D5); Theorem 24(iii), Sub:251/:268).

**E3-ADJ** is a derived area-order bulk count or entropy bound, or U-O at horizon scale. It is recorded, not
pursued and put to the owner. It does not exclude the candidate from scoring.

**Tests.**
- **T-MOD.** Outcomes:
  - *witness*: one model of L ∧ C with |S| infinite exists, so the candidate is not A1;
  - *proved obstruction*: A1-RESTORE (a);
  - *undetermined*: recorded as an item of the unit summary; the candidate is not scored.
- **T-TXT.** C is compared clause by clause with Sub:92 at `feca0cd4`, Sub:82 and decision N's three reading
  classes. A clause whose content is an item of A1-RESTORE or E3-REOPEN flags.
- **T-DEP.** Each proof is checked for:
  - a finite-representative result applied beyond its scope (CIRC-A1);
  - any E3 or holographic step (part of E3-REOPEN (d)).

A flagged candidate is EXCLUDED, with its evidence recorded.

## 5. Questions

- **Q1 Consistency.** For each candidate and each required class, one explicit model satisfies L, the candidate
  and K1–K4. For K2, GR's named conditions apply with the finite-total clause replaced by Q-HC's collar clause.
  Alternatively: a proved obstruction, scoped to the class.
- **Q2 Preservation (survival ledger, #1014 item 5).** One label per §2 consumer:
  - survives unchanged;
  - needs new proof (with a recovery note);
  - fails in candidate;
  - not applicable (finite-representative scope unchanged).

  K2 labels are conditional on Q-HC. Pre-labels in Σ-C: the Boundary-only Lemma (stated "on a finite product …
  uniform hidden prior", GR:112) and GR:132 "need new proof". The steps to recover are (D4), finite alphabets on
  V ∪ B_n, and (D5), the uniform law on 𝒞_{B_n}, with Haar measure as the candidate for (D5).
- **Q3 Equivalence.** The detector verdict for each candidate and for H-BW + H-DEC.
- **Q-HC (decoupled branch only).** The question is stated for an abstract conserved shell, with
  β = s_H′(E): no first-law identification and no value of ε.
  - In Σ-Z and Σ-H it is already answered on `main` by the P7B Theorem (P7B:205–223), which assumes H1–H14 and
    decoupled product dynamics, with H2 and H4 posited. That theorem is cited and not re-derived.
  - SUBSTATE-1 asks only whether, in Σ-C, H-BW + H-DEC replace H2 (a finite boundary configuration set) with Haar
    measure in place of counting. Answer: yes with proof / no with countermodel / open.
  - The coupled branch is A1-EXIT X-71 / C1. It stays open and is not attempted (owner safeguard 3; no normalized
    invariant shell law for a single-ℤ-orbit coupled bijection, P7B 6.3(ii)).
- **K3 outside the uniform class.** Does H-BW give `I(V;V^c) ≤ b·|∂V|` for a hidden prior that is not uniform?
  This is a Q1 item, not a preserved result.
- **Leakage (#1014 item 2).** Per candidate, does it exclude C-LEAK in both forms, and under which extra
  conditions?

#1014 item 4 (d=3) is outside this capacity scope (OQ-1).

## 6. Outcome labels

The first match is taken for each candidate and for H-BW + H-DEC. Every proved obstruction is listed under every
label.

| Label | Condition |
|---|---|
| EXCLUDED | A1-RESTORE or E3-REOPEN flagged |
| GUARD-UNDETERMINED | T-MOD undetermined |
| REJECTED | A §3 rejection criterion is met |
| COEXIST | Q1 holds in Σ-Z and in at least one Σ-C instance, for K1–K4; every Q2 label is "survives unchanged", a completed new proof, or "not applicable"; a prediction passes the non-restatement test |
| PARTIAL | Proved for at least one item not delivered by L at the pin (K2 in Σ-C, K3 outside the uniform class, Q-HC in Σ-C, or a Q2 label that moves); otherwise as COEXIST short of it |
| NO-GO | A proved obstruction for the candidate in a named class only |
| INCONCLUSIVE | Otherwise; the open items are listed |

**Unit summary.**
- VOID if a §7 control fails, the detector misclassifies a control, or a §9 checkpoint ran out of order.
- Otherwise it lists:
  - the labels;
  - the E3-ADJ records;
  - the GUARD-UNDETERMINED items;
  - the #1009 residue;
  - the preferred survivor under §3's ordering.

Both answers to OQ-4 are printed. Nothing is adopted. At most a candidate is put to the owner (§A.29, §A.50
item 6).

## 7. Controls (run and committed at CK-2, before scoring; answers re-derived, none taken from off-`main`)

| Id | Object | Known answer |
|---|---|---|
| C-A1 | Sub:92 verbatim | A1-RESTORE |
| C-A1d | Global "counting measure on S"; "every sector finite"; a deep prior supported on finitely many configurations; one supported on periodic configurations only | A1-RESTORE ((c), (b), (e), (e)) |
| C-HC | H-count as stated at GR:58 | A1-RESTORE by (a); it is not a candidate |
| C-E3 | Sub:82; `|C_V×C_B| ≤ e^{A/4}`; "admissible iff region entropy ≤ A/4"; an E3-S selection | E3-REOPEN |
| C-NEG | (xv) per observer; GR:90's one-mode-per-area clause, detached from H-count's finite-total clause; Theorem 24(iii) (Sub:251); Σ-Z's per-site alphabet | not flagged |
| C-BWL | Local H-BW-type bandwidth (borderline) | not flagged |
| C-ADJ | A derived bulk bound of order the area | E3-ADJ, scored |
| C-DEC | #1016's decoupled shift | constant records |
| C-XOR | #1016's shift with XOR; m = n+1 hidden bits at horizon n | i.i.d. visible bits; record length n+1; history entropy n+1 bits |
| C-1009p | Σ-C(p), lowest-digit readout | factors through Z/p (b = log₂ p); Γ_{ord(F mod p)} = I |
| C-1009R | Σ-C(R), single-site readout | no finite factoring (b = ∞); Γ_t uniform for t ≥ 1 |
| C-LEAK | R/Z mode with Haar measure, read at resolution 2^-k | k bits; unbounded in k |
| C-LEAK-acc | A b-bit link into a continuum collar mode over t ticks | min(b·t, log₂ of the mode alphabet), unbounded for a continuum; kernel anchor `modes_must_be_finite` |
| C-AREA+ | q = 2, uniform on configurations of fixed global parity | I(V;V^c) = 1 bit |
| C-AREA− | A law copying V° into V^c | I = |V°| log₂ q > |∂V| log₂ q when |V°| > |∂V| |
| C-P7B5 | P7B node 5 (finite boundary count, ℕ-valued deep sector) | slope undetermined (a family of invariant laws) |
| C-P7B6 | P7B 6.3(ii) (single ℤ-orbit coupled bijection) | no normalized invariant shell law |
| C-SCORE | A flagged candidate scored COEXIST | detected |

Method: exact computations in the Python standard library, with exact rationals. C-1009p and C-1009R
re-derive #1009's facts; #1009's probes are provenance only.

## 8. Import and circularity flags (beyond §4)

| Flag | Meaning | Effect |
|---|---|---|
| CIRC-HC | H-count's finite-total clause is used to justify the boundary count that justifies H-count | the item is labelled "fails" |
| CIRC-UNIF | H-µ(φ,Θ) is used to derive K3, which then justifies the class (AW-3) | the item is labelled "fails" |
| CIRC-FIT | b, σ, ε or κ is chosen after ħ or the area scaling is seen | rejection |
| AMB-Q | An ambient quantum import | counted per OQ-4; labelled non-native |
| IMP-𝓘2 | A GRAV-PHYS item is used | marked; not resolved |

## 9. Stages, invariants and checkpoints

Each checkpoint is committed and pushed to the unit's research branch before the next stage starts.
- **CK-0.** The owner freezes the plan (§A.50 item 5).
- **CK-1.** The consumer map is re-derived from `main`, and the following are frozen together: the dossiers, the
  predictions, the non-restatement verdicts, the ordering and the detector.
- **CK-2.** The controls are run.
- **CK-3.** Q1–Q3, Q-HC, K3 and leakage are scored.
- **CK-4.** The §A.31 depth-first skepticism pass, then the generated labels.
- **CK-5.** Independent non-author review of the result.

| Invariant | Checkpoint |
|---|---|
| Consumer map read from `main`, not from CAP-PHYS | CK-1, with line citations |
| Predictions and criteria fixed before any score | CK-1 commit precedes CK-3 (git order) |
| Controls pass before scoring | CK-2 outputs; exit status 0 |
| No flagged candidate is scored | CK-3 table checked against the CK-2 detector record |
| Nothing adopted; only the unit directory changes | CK-4 diff |
| After CK-3, labels change only to correct a recorded scoring error, with evidence and the old value | CK-4 change log |
| Favourable branches get maximum skepticism | CK-4, one node per COEXIST or PARTIAL claim |
| Non-author review | CK-5 record on PR #1684 |

## 10. Resources and stops

Paper derivations plus the small exact computations of §7. No Lean build, dispatch or CI launch. Stop and tell the
owner on any of:
- a detector misfire or a control failure;
- a §A.26 anomaly;
- any step needing an E3 reading, a GRAV-PHYS item resolved, the coupled shell law, diffusivity, or a new premise
  adopted.

## 11. §A.42 item 8

EVIDENCE §3 classifies each off-`main` reference. None supports a claim. P7B and the A1-EXIT records are on `main`.

## 12. Owner questions (defaults apply if no answer is recorded)

- **OQ-1.** Scope is #1014 items 1, 2, 3 and 5; d=3 is deferred. The coordinator's stage checkpoints are CK-0 to
  CK-5. *Default: yes.*
- **OQ-2.** May execution run the §7 computations locally, with no CI launch? *Default: yes, under the execution
  approval.*
- **OQ-3.** Is the split right: abstract shell to SUBSTATE-1, the 𝓘2 items to GRAV-PHYS, the coupled branch left
  at X-71? *Default: yes.*
- **OQ-4.** Do ambient quantum imports count? *Default: as CAP-PHYS: counted, labelled non-native, both answers
  printed.*
- **OQ-5.** Is the merge of H-OBND into H-BW, with H-OBS cited from FACT-PHYS, acceptable? *Default: yes.*
- **OQ-6.** Does this Supporting (provisional) unit need a §A.47 item 2 reason while higher-tier items are ready?
  *Default: none recorded.*
- **OQ-7.** Confirm that the Main:226 versus A/4 conflict, U-O and E3-ADJ findings stay record-only. *Default: yes.*
