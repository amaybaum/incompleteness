# SUBSTATE-1 (#1014): checkpoint CK-4 (skepticism pass and final labels)

## 0. Standing

- **What this is.** Checkpoint CK-4 of the plan frozen at `3c1cc1befb1e8845b88e48a8a787251f646724c5`, after CK-3 at
  `c48071e074837b3b8fd0932558699b7329fd30d4`. It covers:
  - the §A.31 depth-first skepticism pass on the three items CK-3 flagged, and on every favourable branch;
  - the final labels;
  - the productivity test.

  No computation was run. The CK-3 output was reproduced independently by the coordinator (output sha256
  `d6bd4ab7…27d50`).
- **Authorization.** `amaybaum`, #914 c.7286622061 (2026-11-30T17:38:24Z).
- **Owner decision carried.** `amaybaum`, #873 c.7287260174 (2026-11-30T18:03:09Z): "Reconcile SUBSTATE-1 with
  GRAV-PHYS through a limited addendum after SUBSTATE-1 is accepted." and "E3 remains closed under decision N." The
  addendum is not written here. RESULT.md §3 states the boundary-capacity result for it to consume.
- **Writer.** Claude, as designated with the execution approval relayed by the coordinating session.
- **Result review.** The independent result review of `074cb7db` returned ACCEPT-WITH-NITS. Only its wording
  nits were applied here; no label, score or verdict changed.

## 1. Item 1: H-DEC's PARTIAL through row 26

- **Node 1.1. Is COR-132 correct?** Checked:
  - *The cone step.* Each component's update reads finitely many components (u_{t+1}(n) reads u_t(n±1) and
    u_{t−1}(n)). This is independent of the alphabet.
  - *The fixed marginal.* The y-marginal on V ∪ B_n is a fixed normalized law. The readout and the update are
    continuous, hence measurable.
  - *The transition data.* T_ij(t) is a ratio of measures with positive cell mass.

  Verdict: holds.
- **Node 1.2. Is it a restatement?** GR:132 claims its statements only under (D4), finite alphabets on V ∪ B_n. The
  continuum version is a scope extension proved by the same cone argument with measures in place of sums. Verdict:
  ELABORATING. It is strictly stronger than GR:132's stated scope, and modest.
- **Node 1.3. Attribution.**
  - H-DEC's frozen dossier (PLAN §4) lists exactly this consumer as its "Preserved results", so the upward move was
    preregistered for H-DEC, and the PARTIAL rule (PLAN §7) was applied as written. This is not a scoring error, and
    the label stands.
  - The proof uses only (D5)'s normalized product prior; it uses neither H-DEC's product dynamics nor invariance.
    It holds whether or not the dynamics couples beyond the cone. H-DEC is therefore not needed for row 26.
  - Under §A.29 this is an eliminability finding: the consumer survives in Σ-C without H-DEC. The PARTIAL label
    records that the item was proved in H-DEC's models. It does not record that H-DEC supplies the item.

## 2. Item 2: the scope of NG-R and NG-p

- **Node 2.1. The NG-R proof, step by step.** Re-checked:
  - the rational eigenvalues of F are ±1 (each Fourier block has char polynomial z² − 2cos(2πk/L) z + 1);
  - case (i) gives a deterministic visible cell almost everywhere;
  - c_{mF} = c_m follows from e∘F = e;
  - jv is not B-supported, since supp(v) ⊆ V;
  - P(h∘v) is constant, because no jv ≠ 0 lies in ℤw₀ when w ∉ Qv;
  - P(E_B) is continuous, because averaging over cosets of a closed subgroup preserves uniform continuity;
  - the decimation identity: the coefficient at k survives with weight 1 if g divides k, and is 0 otherwise;
  - a two-valued step function is not almost everywhere continuous.

  Verdict: holds for every L ≥ 3.
- **Node 2.2. Measure dependence.** NG-R and NG-p are statements about invariant functions. Fourier analysis is a
  tool. Verdict: the obstruction does not depend on Haar measure and holds equally under W1 and W2.
- **Node 2.3. Lemma AV and NG-p.** Re-checked:
  - the kernel p(Z/p^J)^{2L} is F-stable and a product over coordinates;
  - F maps each coset of the kernel bijectively, preserving normalized Haar measure, so averaging commutes with F;
  - π_V factors through mod p.

  The J = 1 elimination is exact over Q, and the solver's positive controls pass. Verdict: holds within its stated
  scope (p = 2; L = 3, 4, 5; the listed readouts and splits).
- **Node 2.4. Hidden assumption in 𝓔.** 𝓔 requires e_V to be constant on visible cells: the energy belongs to the
  visible configuration, transcribing P7B's e_i.
  - An energy that also depends on V's sub-cell coordinates is outside 𝓔. An example is e = Σ_{s<L} cos 2π(vF^s·x)
    for v ∈ Λ_fin, which is continuous and F-invariant.
  - For such an energy the shell weights would be p_i = ∫_{cell i} Ω_B(E − e_V(x_V)) dx_V, and this form is not
    tested.

  Verdict: the NO-GO is scoped to cell-constant visible energies. The sub-cell-resolved class is an untested escape,
  recorded as open. It is not a favourable result.
- **Node 2.5. Readout partitions.** Only half-interval cells (W-R) and lowest-digit cells (W-p) were tested. Another
  partition changes h in NG-R. The proof uses only that h is a nonconstant two-valued step function on intervals, so
  it extends to any two-cell partition into finite unions of intervals with distinct values. Partitions with more
  than two cells: open.

## 3. Item 3: H-ACC's rejection

- **Node 3.1.**
  - H-ACC's frozen dossier states that "the all-time consumers are rechecked with K finite".
  - Restricting Main:652 ("at every t ≥ 0"), or Main:115, :139 and :145 (recurrence time L, which need not be
    accessible), to t ≤ K changes their displayed statements.
  - The frozen rule (CK-1 §3) therefore fires.

  This is not a scoring error, and the label stands.
- **Node 3.2. What the rejection shows.** As frozen, the criterion fires for any candidate that rechecks all-time
  theorems on finite horizons, so it is near-automatic. It says nothing about whether accessibility limits are
  physically correct. It records that H-ACC, as formulated, would require regrading Main's all-time theorems, which
  is outside #1014. BORDERLINE.

## 4. Other favourable branches

- **K3 = 0 (combination).** It is trivial. The members of 𝓔 that exist condition only B coordinates, so X_V is
  independent of X_{V^c}. It yields no area-law form. Confirmed trivial; no upward credit, since the candidate is
  REJECTED.
- **HS-1 "motivated" (Haar = Liouville on W-R).**
  - Symplecticity holds for every symmetric A.
  - The microcanonical identification is a symmetry argument with no observational source read first-hand. It stays
    "motivated", not "supported".
  - W-p has no Liouville analogue.
- **HS-4 "W1 with a product reference measure".** The steps are re-run conditionally on an antecedent that fails
  in the instances tested. The finding that the group operation is not used stands for the conditional steps.
  Verdict: holds, as an assumption-reduction finding.

## 5. Final labels

No recorded scoring error was found. The CK-3 labels are final.

| Candidate | Label | Qualification printed with it |
|---|---|---|
| H-DEC | PARTIAL | The upward item (row 26, COR-132) is proved in H-DEC's models. Its proof uses only (D5)'s normalized product prior, neither H-DEC's product dynamics nor invariance. H-DEC is not needed for it |
| H-HAAR-SHELL | REJECTED (c), HS-4 = W1 with a product reference measure | Q-HC: no with countermodel (NG-R; NG-p in scope); K3 = 0, trivial |
| H-ACC | REJECTED | The criterion is near-automatic for all-time consumers |
| H-DEC + H-HAAR-SHELL | REJECTED (member) | Q-HC: no with countermodel |

**Unit summary.**
- Not VOID.
- No E3-ADJ record. No GUARD-UNDETERMINED item.
- Preferred survivor under the §4 ordering: H-DEC, the only candidate not rejected, with the qualification above.
  No result of this unit needs H-DEC, and nothing is put forward for adoption (§A.29).
- **#1009 residue (open):**
  - readouts and partitions beyond those tested;
  - interacting maps;
  - NG-p for other p and L.
- COEXIST is unreachable. Under the owner's instruction (#914 c.7286622061), this is a limit of the bounded plan, not
  a general physical impossibility.

## 6. Productivity test (§A.31)

The test: a gem is a fact strictly stronger than the obvious restatement that also constrains something or exposes a
hidden assumption.

| Finding | Class | Reason |
|---|---|---|
| NG-R | NEW | It constrains the decoupled shell-counting route in continuum wave carriers, and exposes the hidden assumption AW-E below |
| NG-p (in scope) | NEW | The same constraint for the p-adic carrier, p = 2, L = 3–5 |
| COR-132 | POSITIVE / ELABORATING | (D4) and (D5) are eliminable for GR:132's statements that do not use H-BD |
| HS-4 = W1 with a product reference measure | POSITIVE | The group structure of Haar measure is not used by the conditional shell steps |
| Leakage | CONFIRMING | No candidate bounds the readout resolution; finite boundary entropy needs a finite-partition condition (O-type) |
| H-ACC rejection | BORDERLINE | The criterion is near-automatic |
| K3 = 0 | CONFIRMING | Trivial |

**Verdict: productive (a gem).**

**Assumption-watch marker AW-E.** P7B's counting step presupposes a conserved, additive visible-plus-boundary energy
with a nonconstant visible part that coexists with hidden influence on V. Such an energy does not exist in this scope:
- the free linear wave map;
- the class 𝓔, with e_V constant on cells and E_B continuous or square-integrable;
- two-cell readouts (NG-R covers any two-cell interval partition);
- NG-p only within its listed scope (p = 2; L = 3, 4, 5; the listed readouts and splits).

Outside this scope it is not tested. Whether AW-E also bites for the exact mod-q rule is a cross-propagation
question. It bears on ENERGY-INV (#873 c.7287260174 scope), is recorded only, and no work was started.

**Fixed point.** Three passes (§1–§3; §4; a re-read of the detector and attribution) produced no further NEW
finding.
