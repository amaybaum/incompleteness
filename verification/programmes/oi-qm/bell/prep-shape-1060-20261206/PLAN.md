# Unit plan, lane 5: preparable response-table laws of an OI Bell pair (PREP-SHAPE-1060)

Planning only. Nothing here is executed, adopted or authorized. Read pin: `main` at `2f8544bb`.
Revision 4: the second re-check's two findings and its nit are applied in its own wording.

## 1. Goal link (§A.47)

Items served: #1060 (BELL-SEL sub-question 2, Tsirelson selection; BELL-QSET), with #868 (C-1,
the hidden prior) as composition source. Owner lane criterion: "Identify a physically justified
joint-system mechanism beyond classical shared information." What the unit decides: whether OI's own
preparations of a Bell pair can generate the non-polyhedral set of laws that the quantum set Q
requires, at what parameter dependence beyond the L-a minimum, or which named condition is
missing. #1060 reads "blocked: O-K2"; OQ-3 (c.7289372840) lets correlation mathematics proceed; the
unit uses no joint tests (§7 step 3).

## 2. Question

Objects from `papers/Main.md` §3.3 at the pin: a deterministic completion of a CHSH experiment,
response-relevant variable Ω, response table t(Ω) in the finite set T of pairs (q_a(b), r_b(a)),
measurement independence (iv), ledger item (xiv) (line 750), option (a) (line 432), Corollary (2)
for site sets of any cardinality (line 434).
Main fixes the hidden prior (line 60; (iii), line 566) and takes preparations as distributions over
ontic states (line 582), without bounding the preparation set (line 584). How preparations are
generated is introduced as H-PREP (§5).

Let 𝒫 ⊆ Δ(T) be the laws on response tables that OI's preparations of the pair generate.
- Remark (finite carrier): under H-PREP, 𝒫 and its linear image, the correlation set, are
  polytopes, never Q. This restates H-PREP; it is not a research target and is not formalized.
- T2 (the target): for an infinite site set with preparations on finite regions R
  (Corollary (2)), 𝒫_R the laws prepared on R, determine the shape of
  cl ∪_R 𝒫_R: polyhedral or curved; if curved, (a) whether it reaches points of Q outside the local
  set L, (b) the excess of p_dep at those points over the L-a minimum (S − 2)/2, (c) whether the
  curved family stays inside NS.

Conclusions hold for deterministic measurement-independent completions, under H-PREP where used;
H-FULL (all laws preparable) enters only L-b.

## 3. Starting point (reused, classified CONFIRMING now)

Paper and exact-arithmetic layer, not re-derived:
- L-a: |S_CHSH| ≤ 2 + 2 p_dep, p_dep = p{Ω : some response depends on the remote setting}
  (pointwise `chsh_pointwise` plus |s| ≤ 4); communication-fraction bounds of this form: Pironio,
  PRA 68, 062102 (2003), exact attribution to be confirmed. Hall, PRA 82, 062117 (2010) uses a
  supremum-type measure, not a weight.
- L-b: with all laws preparable (H-FULL), P_c ∩ NS = NS ∩ {all eight CHSH ≤ 2 + 2c}: one inclusion
  is L-a, the other the standard decomposition of a CHSH-scenario NS box into a local part and an
  (S − 2)/2 share of a PR box. Hence √2 − 1 is the least budget containing Q; c < 1 excludes PR
  points only as a fitted parameter.
- L-c: P_1 ∩ NS = NS (one-way setting dependence; K-OIPR of BELL-PHYS realizes the PR box).
- Rigidity: E00 = E01 = E10 = 1 forces E11 = 1 in Q (Tsirelson–Landau–Masanes boundary).
Corpus: Main §3.3 screened theorem (p_dep = 0), (b) bound (line 443), SIC remark (line 584);
COMPOSE-868 (`OIBridge.Compose868.chsh_le_two_of_bary`, `chsh_pointwise`, `chsh_countercontrol`; #868
c.7454365138); BELL-PHYS at `064bae74` (#1060 c.7290419657): OI_resp realizes PR; IC, IC-ENT,
REP-ML not supplied; ENT-0 given up by option (a). No ledger item states a joint-system
rule ((xvi) is temporal). The unexecuted persistent-adjacency plan (#1060 c.7356670434) asks
whether a dependence forms, not the shape of the prepared laws.

## 4. Preserved results (controls)

- C1: p_dep = 0 reproduces CHSH ≤ 2 for every 𝒫 (Main §3.3).
- C2: K-OIPR's PR box is in the option (a) class.
- C3: the SIC remark (Main line 584) stays true: a restricted convex set on a finite simplex can be
  curved; polyhedrality comes from H-PREP's finite-procedure clause, not carrier finiteness.
- C4 (tightness): some dependent table pair reaches |s| = 4.

## 5. Hypotheses

No premise is added or weakened; the posit ledger is untouched (§A.50 items 2, 6 not engaged).
- H-PREP (named, the decisive one). Physical property: an observer prepares by running finitely
  many available procedures on the fixed prior, mixing them with ancilla randomness. Math form:
  𝒫 = conv{π_*μ : π in the finite set of procedure maps}. Support: mathematical, consistent;
  physical, introduced; Main fixes the prior (lines 60, 566) but does not bound the preparation
  set (lines 582, 584); empirical, none. Rule (d) (line 586) belongs to the operational theory, not
  OI's substratum, and is not support.
- Admissible families, fixed in advance for T2: (R1) OI procedures on finite regions, finitely
  many per region, so each 𝒫_R is a polytope and curvature can appear only in the closure of the
  union; (R2) product or local preparation sets on the two wings; (R3) sets with a stated bound on
  |Ω|. R2 and R3 admit infinitely many procedures, a continuous parameter included, if the
  parameter indexes an OI procedure (substratum dynamics on the prior), not a freely chosen
  distribution; such a family lies outside H-PREP and is so marked. The preimage of Q is not
  admissible. Nor is a family whose procedure maps are built from supplied quantum states,
  instruments or CP maps, including the gluing and uniform-continuum constructions (Main lines 586,
  596).

## 6. Decision rule (preregistered)

The verdict is on the shape of cl ∪_R 𝒫_R (and of the closure of 𝒫 for R2, R3), whatever the limit
rests on.
- POLYHEDRAL: every admissible family has a polytope closure: these OI preparations give polytope
  correlation sets, never Q; the missing condition, a curvature-producing preparation rule, is
  recorded against #868 C-1.
- CURVED: some admissible family has a curved closure. Report (a)–(c) of §2: which Q points
  outside L it reaches, the p_dep excess over (S − 2)/2, and NS membership. A family that reaches
  points of Q outside L and stays inside NS is the candidate joint-system mechanism, reported with
  its support levels, not as established. A curved family inside L is recorded as such and is not
  a candidate.
- UNDECIDED: the corpus does not define 𝒫_R; the gap is the specification of OI preparations.
Either outcome is possible: increasing polytopes may close to a polytope or to a curved set (hulls
of growing finite subsets of a ball), and an R2 or R3 family is polyhedral or curved by its
procedure maps; no definition here fixes which. Each CURVED family separately records whether
OI's premises fix its limiting family (fixed, posited, open), without changing the shape verdict.
Verdict lines carry "for deterministic measurement-independent completions" (and "under H-PREP"
where used) and are generated from results and control statuses.

## 7. Method

1. First cheap check (paper): L-a to L-c and the rigidity witness in exact Q(√2) arithmetic
   (shared-sign mixture; E11 = 1 − 2p), and the literature attributions. Stop if any fails.
2. Lean (short): `chsh_le_two_add_two_pdep` on `chsh_pointwise`, the L-a bound every CURVED cost
   report uses. A sharp T2 statement's Lean form is a follow-on, not part of this unit.
3. T2 and mechanism classification (paper): classify preparation-indexed adjacency (Main §3.3),
   the gluing theorem's clause (4) joint branch register (line 596) and the #868 boundary-mode
   proposal by (i) beyond classical shared information, (ii) curved closure under R1–R3,
   (iii) p_dep excess and NS membership; clause (4) is classified under (i) only, as a
   representation control, not under (ii). Clause (4) applies supplied local instruments as
   I_a ⊗ I_b to a supplied state; the unit reads only the induced response-table laws per setting
   pair, uses no effect beyond products of local ones and places no joint-test structure in OI, so
   it is not a joint test in the sense of H-K2 (BELL-PHYS CK3, Q4 rule). Representation by
   construction is not derivation.
Stop: a failed control; the Lean step exceeding one short module; a case outside R1–R3.

## 8. Scope limits

CHSH scenario and response-table laws only; no joint state spaces (H-K2 not engaged); no claim
that OI realizes any dependence physically, or fixes a CURVED family's limit unless so recorded;
no no-go for every observer-level extension; no manuscript change.

## 9. Resources

One writer, one independent non-author reviewer; one short Lean module; ordinary CI; no numerical
runs. Execution needs owner authorization.

## 10. Open risks and the hidden assumption

Most likely wrong: H-PREP. Main does not state it. C3's curved escape uses freely chosen
distributions; R2 and R3 test whether OI procedures, which can carry a continuous parameter only
through a growing hidden carrier, reproduce it. Second risk: a curved R1
closure may rest on a limiting family OI's premises do not fix, leaving its physical support open.
