# OI-GAUGE-UNIFICATION (#1694), step S5: bridge conditions, descent maps and the unification class

## 0. Standing

- **Status.** WIP / UNVERIFIED. Paper-only, model-written. Synthesis note of plan step S5
  (`GAUGE-PLAN.md`, revision 2, at `e708e850`, as amended by owner decisions 7309633108 and
  7310007289), on `GAUGE-S1.md` (reviewed), `GAUGE-S2.md`, `GAUGE-S3.md` (reviewed, corrections
  applied) and `GAUGE-S4.md`. S5 rests on S2 and S4, which are unreviewed (the plan requires reviews
  of S1 and S5 only); the S2 and S4 items S5 uses were spot-checked in the S5 review
  (`GAUGE-S5-REVIEW.md`) and hold. Plan §6 requires one independent review of this synthesis
  (done: `GAUGE-S5-REVIEW.md`, ACCEPT WITH NITS; corrections applied, §10). Nothing here
  changes a manuscript statement or a status, adopts a premise, or is a premise of an established
  claim (AGENTS.md §A.46 item 7).
- **Authorization.** #1694 comment 7309074522 (`amaybaum`, 2026-12-01T11:02:06Z), "Proceed with the
  approved #1694 … plans"; S4 onwards under #1694 comment 7310007289 (`amaybaum`,
  2026-12-01T11:42:01Z), "Proceed with S4 under the existing authorization." On `P`: #1694 comment
  7309633108 (`amaybaum`, 2026-12-01T11:25:53Z), "Allow principle P to be introduced after S1,
  provided its independent physical justification, extra consequence and evaluation criteria are
  fixed before testing against material not used to formulate it." No computation, manuscript change,
  framework premise, commit, push or GitHub write. The correction proposal is a separate file
  (`GAUGE-CORRECTIONS-PROPOSAL.md`) and edits nothing.
- **Goal link (§A.47).** Serves #1694 (objective 5). S5 assigns the top-level class (a), (b) or (c)
  of plan §1.2 by its fixed criteria and records the question-level results. It does not decide
  #914's, #873's or #1049's questions.
- **Pin and notation.** As in `GAUGE-S1.md` §0. Step notes are cited "S1 …" to "S4 …".

## 1. Outcomes

| Question | Outcome |
| --- | --- |
| Q5a | Seven candidate descent maps tested (§2). Each is well defined on its stated datum and compatible with composition, with kernel and image identified. None maps substratum morphisms onto a gravitational-level or SM-level freedom. The QM-level map `F_dil` is faithful onto S1's hidden permutations inside `𝔅`; Proposition 9.5's map and every observer-level map are trivial (kernel everything). |
| Q5b | Methodology §19, level by level (§3). Substratum: holds in the soundness direction; fails in the completeness direction at `D^coh`. QM: holds in the soundness direction; the completeness direction holds on stated classes, conditionally, and fails at S1's discrete datum. Gravitational: no instance in the constructions tested beyond substratum relabellings. SM: not instantiated at S1's data (no factorization of the SM gauge freedom through S1's data is proved; its observer-level classification is open); holds only for hidden `A6-cov` transformations, which carry no SM content. |
| Q5c | Bridge conditions listed with status (§4). The conditions a map needs in order to reach G1ₛ, the completion fibre, the gravitational level or the SM level are all open, posited or excluded. Time-indexed descriptions would have been introduced to make a gravitational local-gauge map exist; the owner kept (xvi) unchanged. H-ATT is withdrawn; its consequence is empty or contradicted for every record datum the plan defines. |
| `P` | None is proposed (§5). |
| Q5d | **Class (c), no substantive unification.** Neither (a) nor (b) is met. The plan's reading of "levels" (QM, gravitational and SM) was applied; under the other reading the class would be (b), resting only on the pre-existing Proposition 9.5 (§6). |
| Negative results | Ten proved obstructions recorded at question level (§7). |
| Findings | F1–F7 listed for the consolidated correction proposal (§8). |

## 2. Q5a: descent maps

| Map | Datum | Well defined | Composition | Kernel | Image | Controls |
| --- | --- | --- | --- | --- | --- | --- |
| M1 `F_dil`: S1 carrier-map morphisms → dilation conjugations (S2 Prop. 4.2) | `D^coh`; `D^pop` | yes (A) | functor (A) | trivial on (i), (i′) (faithful); undefined on (J) | hidden permutations, `1⊗Sym(C_H)` at `D^coh` and `⊕_v Sym(C_H)` at `D^pop`, inside `𝔅`, meeting the visible diagonal and scalars only in `1`; and, for (iii), removal of a decoupled tensor factor, which is not an element of `𝔅` (S2 Prop. 4.2) | K1 yes; K2 yes; K3: no extension to `D^coh` classes (`ST3_pairC`); K4: transpose branch has no preimage; K5: global phase has no preimage but `1`; K6: shrinks with hidden preparations; K8: R at coordinate datum, not triggered |
| M2 data-factoring assignments (S2 Prop. 4.1) | any | yes | yes | everything | identity | K5 trivially |
| M3 Proposition 9.5: (i), (iii) → `∼_obs` with `θ = id` (`Str:629`) | `D^coh` → one channel | yes (S1 Prop. 4.3 with restriction) | yes | everything (every morphism maps to `θ = id`) | `{id}` | K1 yes; K3: `∼_obs` is coarser still (S1 E7) |
| M4 nested restriction `r_{I,I'}` (`GR:743`; S1 Prop. 6.1) | `D_{I'} → D_I` | yes, under S1's compatibility conditions | `r_{I,I'} ∘ r_{I',I''} = r_{I,I''}` (A, associativity of partial trace) | pairs equal at `I`, unequal at `I'` exist (S1 Prop. 6.2) | — (a map of data; induces `≈_{I'} ⊆ ≈_I`) | K6: requires the preparation compatibility |
| M5 symmetry descent `S_V ⊗ S_H ↦ Ad_{S_V}` (`Main:264`; E2.10) | uniform hidden prior | yes, as a map into `PU` (A): `S_V` itself is defined only up to a scalar, since `S_V ⊗ S_H = λS_V ⊗ λ^{-1}S_H` | homomorphism into `PU` (A) | `U(1)·1 ⊗ S_H` | `Ad` of the visible parts of factorized symmetries | kind Y, not gauge (S2 §3.4); finding F4 |
| M6 hidden `A6-cov` → family (i), `g ↦ siteAct g` (S4 Prop. 3.2) | all S1 data | yes (K, A) | homomorphism; transported couplings compose (A) | trivial (injective) | additive site-wise hidden bijections ⊂ (i) | K1 yes; K7: identity not counted as a constraint |
| M7 S1 morphisms → stabilizer of `Σ` in `U(6)`, or a local version (S4 Prop. 5.1) | observer-level objects built from `D_I`, and the canonical dilation; objects built from the rule rather than the data are not covered (hidden-supported transformations change the visible–hidden link data, S4 Prop. 3.2) | yes | yes | everything | `{1}` | carries H-link, H-cust, `O`-equivariance, the charged action and the complex structure |

No map from S1's structure to a gravitational-level freedom exists to test. S3 found no
diffeomorphism-type class on the realization class (S3 Prop. 4.1, corrected) and none on the
observer's region (S3 §6). The time-indexed hidden class is a conditional mathematical observation
without established physical consequences, outside the realization class (owner decision
7310007289).

## 3. Q5b: Methodology §19, level by level

§19's identification (E5.1, `Meth:459–475`): gauge freedom is "surplus constituted by
indistinguishability at a stated interface". The **soundness** direction: each freedom found is
invisible at a stated interface. The **completeness** direction: every indistinguishable pair is
related by an exhibited freedom.

| Level | Soundness | Completeness | Verdict |
| --- | --- | --- | --- |
| Substratum (G3ₛ; S1) | holds at every S1 datum for the generated relation (S1 Prop. 4.3) | fails at `D^coh` on finite bijective realizations (S1 Prop. 4.4, K inputs); holds for hidden unitaries at `D^bw` on a fixed spanning carrier (`Sub:280`, K), which are not realization morphisms; not examined at `D^pop`, `D^comb`, `D^pas` | holds (soundness); fails (completeness at `D^coh`) |
| QM (S2) | holds for every C freedom at its own datum (S2 §3.4) | holds conditionally on stated classes: G1ₛ at continuous-time strict form (K from H-BG, or under (G4)); completion fibre (K, on existing completions); `𝔅` locally and generically. Fails at S1's discrete-time `D^pop` for Hamiltonian models (S2 Prop. 3.2) | partially holding, at representation data; the freedoms are fibres of representation maps, not substratum surplus (S2 Prop. 4.1, 4.2) |
| Gravitational (S3) | the only datum-preserving relabellings at fixed interface are hidden-supported (substratum-level); relabellings moving the observer's sites are L, invisible only at `D_I^rel` by construction (K8 non-gem) | not addressed: no gravitational freedom is exhibited to be complete | no instance in the constructions tested beyond the substratum's own |
| SM (S4) | not instantiated at S1's data. S4 classifies the substratum `A6` transformations (visible-supported: L with transport, Y as global symmetries; hidden-supported: R, with no SM content). The SM gauge freedom proper, local transformations of the observer-level complex lift with link transport (`cx2_unitary_gaugeLink`), lies outside S1's realization class, and no map from that lift to `D_I` is constructed | — | not instantiated at S1's data; observer-level classification open |

Finding F6 bears directly on this table: Methodology's statements that Theorem 24 "classifies
transformations that preserve every observable" (`Meth:473`) are contradicted at `D^coh` by S1
Proposition 4.4. The proposal file carries the correction.

## 4. Q5c: bridge conditions

| Map or target | Condition | Status | Independently motivated, or introduced only to make the map exist? |
| --- | --- | --- | --- |
| M1 | canonical dilation `U_φ`; uniform hidden prior | justified (definition; `Main:86`, `Sub:249`) | independent |
| QM: G1ₛ from realizations | a continuous-time interpolation `U(t) = e^{-iĤt}` with distinct gaps (S2 Prop. 3.3) | not supplied; sourcing belongs to #914 | would be introduced to make the map exist; not introduced |
| QM: G1ₛ completeness | H-BG, or (G4) | posited (open) | independent of this investigation (`GR:174`) |
| QM: completion fibre from realizations | existence of an OI-compatible coherent completion; menus | open (`GR:190`); #914 | not introduced |
| Gravitational | time-indexed descriptions as realizations | excluded: posit (xvi) unchanged (owner, 7310007289) | would be introduced to make a local-gauge map exist |
| Gravitational (observer's region) | a relational-interface hypothesis (H-ATT) | withdrawn (owner, 7310007289; S3 §6) | its consequence is empty or contradicted for every record datum the plan defines (S3 §6) |
| SM (M6, M7) | link-coupled form, `A6-cov` interface | posited (`Main:740` item (xii); `Sub:102`) | independent |
| SM (Theorem 5) | H-link, H-cust, `O`-equivariant `Σ`, complex structure, charged action | posited or conditional (`SM:340`; #1217) | independent of this investigation; observer-level |

## 5. Principle `P`

The owner's decision admits a `P` introduced after S1 when its independent physical justification,
extra consequence and evaluation criteria are fixed before testing, and it is tested only on material
not used to formulate it. No `P` is introduced here; none is proposed:
- Methodology §19 is the one candidate in the corpus. In the soundness direction its consequences
  follow from the definitions; in the completeness direction it is refuted at `D^coh` (S1 §11, §3
  above).
- Any principle formulated now is formulated with S1–S4 in view, so none of that material may test it.
  No untested material is identified that could serve as an independent test.
- Class (a) also needs descent maps from `P` that pass Q5a at two or more levels. For the
  constructions tested, S3 and S4 found no descent to a gravitational-level or SM-level freedom
  (§2). A `P` would have to supply new maps there.

No principle is constructed to reach class (a). Class (a) stays reachable under the owner's decision
for any future `P` that meets those conditions; it is not met here.

## 6. Q5d: the top-level class

**Reading of "levels".** Plan §1.2 classifies "the gauge freedoms of at least two of the QM,
gravitational and SM levels" for (a) and "the freedoms of at least two levels" for (b). The plan's
goal link (§0), Q5b ("level by level") and Q5d all refer to these three levels. If the substratum
level (G3ₛ) and the universality level (G4ₛ) also counted, the existing Proposition 9.5 (M3:
generators (i), (iii) included in `∼_obs` through the proved restriction `D^coh → one channel`) would
meet (b) before any step ran. Class (c) would then be unreachable, contrary to the plan's statement
that each class is reachable (and the re-review's check of it). This note therefore reads "levels" as
the QM, gravitational and SM levels; the S5 review confirmed that the plan's text, read whole, fixes
this reading. **The plan's reading of "levels" was applied; under the other reading the class would be
(b), resting only on the pre-existing Proposition 9.5.**

**(a).** Not met: no `P` (§5), and no descent maps at two levels (§2).

**(b).** Not met. It needs two of the three levels whose freedoms are fibre or orbit structures of
maps into one S1 datum, with a proved factorization or comparison map and a transferred property.
- **QM.** The QM freedoms are fibre symmetries of representation maps into S1's data (`Rep^dil_pop`
  into `D^pop`, factorization `Rep^dil_pop ∘ M_dil = D^pop` proved; S2 §2).
- **Gravitational.** It contributes no freedom beyond substratum relabellings (S3). Its only local
  class is excluded with posit (xvi) unchanged.
- **SM.** No factorization of the SM gauge freedom through S1's data is proved. S4 classifies the
  substratum `A6` transformations: visible-supported ones are L at the coordinate datum (R at
  `D_I^rel` only as an L-quotient, K8) or Y as global symmetries, and the hidden-supported ones that
  are R carry no SM content (S4 Prop. 3.2). The observer-level local transformations (the complex
  lift with link transport) lie outside S1's realization class, and no map from them to `D_I` is
  constructed (S4 §5). Their kind relative to S1's data is therefore not established either way;
  class (b) needs a proved structure, so it is not met at this level.
- **Common group `𝔅`.** `𝔅` contains S1's hidden permutations and G1ₛ's dilated diagonal part (S2).
  That relates the substratum level to the QM level, not two of the three levels, and the inclusion
  of the permutations is definitional (S2 §4).

**(c). Assigned.** Neither (a) nor (b) is met. This is not evidence for or against a common physical
origin beyond the constructions tested (plan §1.2). The question-level negatives of §7 keep their
value whatever the class.

## 7. Negative results recorded at question level

1. Equality of the coherent channel family is not exhausted by the relation generated by (i), (iii),
   their inverses and visible relabellings (S1 Prop. 4.4; Pair C; K inputs, A closure).
2. The GR site injections preserve population data on their window, and do not in general preserve coherent data (S1 E1).
3. Family (ii) is not a map of data on interfaces with resolved readouts (S1 Prop. 5.1).
4. The G1ₛ orbit is strictly smaller than the Hamiltonian fibre at S1's discrete-time datum (S2 Prop.
   3.2, aliasing).
5. Every permutation dilation on three or more states lies outside the genericity class of E2.2 and
   E2.4 (S2 Prop. 3.3).
6. G1ₛ's visible diagonal part, the global phase and the transpose branch are not induced by S1
   morphisms on finite permutation realizations (S2 Prop. 4.2(e)).
7. On S1's realization class no relabelling class meets the local-gauge criterion; every
   datum-preserving relabelling between single-map realizations is fixed by its initial element (S3
   Prop. 4.1, corrected).
8. H-ATT's consequence is empty or contradicted for every record datum the plan defines (S3 §6).
9. No S1 morphism maps nontrivially to Theorem 5's stabilizer or a local version of it, for observer-level objects built from `D_I` and through the canonical dilation; objects built from the rule are not covered (S4 Prop. 5.1).
10. Methodology §19's completeness direction fails at `D^coh` on finite bijective realizations (§3;
    from item 1).

Each is stated for the construction or class tested, not for every observer-level extension.

## 8. Findings for the consolidated correction proposal

The owner's instruction is to "prepare a consolidated correction proposal". The proposal is drafted
in `GAUGE-CORRECTIONS-PROPOSAL.md`, with no manuscript edit:
- F1 book Level-2 wording;
- F2 Substratum §5.3 Level-2 conditions;
- F3 the emergent analogue of family (i);
- F4 symmetry versus redundancy in Main §3.1;
- F5 "group" and the quotient (S1 Q1b);
- F6 completeness read as classification (bearing on §3 and S1 Prop. 4.4);
- F7 the level-numbering collision.

## 9. Reports and carry-forward

- **#914:**
  - row 19: S1 Proposition 4.4 and the datum-dependence of completeness;
  - O-PHASE and LIFT: S2 Proposition 3.3 and Example S2-1, where an interpolation enters;
  - `Main:660`'s time-dependent lift freedom, the representation-side counterpart of S3 Proposition
    4.3.
- **#1049:** S3 §8 and S4 §4 classifications (no admissibility decision).
- **#873:** none.
- **Review.** Plan §6: one independent review of this synthesis. The reading of "levels" in §6 is the
  point the review is asked to confirm.

## 10. Review disposition

Review `GAUGE-S5-REVIEW.md` (S5: ACCEPT WITH NITS) of the note at `3ac76818`.

| Finding | Change |
| --- | --- |
| 1 (required) | SM row of §3 and §6(b): "no factorization of the SM gauge freedom through S1's data is proved"; the observer-level classification recorded as open; "fails" and "is not a fibre structure" removed; class (c) unchanged |
| 2 | §0: S5 rests on the unreviewed S2 and S4, spot-checked in the review |
| 3 | §1 Q5d row and §6: the plan's reading of "levels" applied; the other reading gives (b) resting only on Prop. 9.5 |
| 6 | M1 image adds removal of a decoupled tensor factor for (iii), not an element of `𝔅` |
| 7 | M5 stated as `S_V ⊗ S_H ↦ Ad_{S_V}`, into `PU` |
| 8 | M7 and §7 item 9 carry S4 Prop. 5.1's scope; `GAUGE-S4.md` Prop. 5.1 states it |
| 9 | gravitational row "no instance in the constructions tested"; §1 and §4 H-ATT wording "empty or contradicted for every record datum the plan defines"; §5 "none is proposed"; §7 item 2 "do not in general preserve coherent data" |
