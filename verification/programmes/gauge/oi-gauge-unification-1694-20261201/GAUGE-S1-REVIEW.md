# Independent review: GAUGE-S1.md (#1694, plan step S1)

- **Object.** `verification/programmes/gauge/oi-gauge-unification-1694-20261201/GAUGE-S1.md` at
  `84d9b05b25adb84a888494c24d763c12f4496cdf`, on branch `research/gauge-unif-1694-20261201`.
  It executes S1 of `GAUGE-PLAN.md` at `e708e850`. Corpus references are to `main` `29e3f44b`.
- **Reviewer.** A non-author agent session. It is the same reviewer as for the plan and audit, and
  it did not write the S1 note. Work was read-only: no build, computation or GitHub write.
- **Owner records read.** #1694 comments 7307356625 (authorization) and 7309074522 (plan approval,
  `amaybaum`, 2026-12-01T11:02:06Z).

## Verdict: ACCEPT WITH NITS

**Condition.** Finding 1 must be corrected before S2–S4 cite Proposition 4.4. It is a
one-sentence restatement and does not change §1's outcome table.

**Owner decision.** Finding 2 needs one before S5 assigns a class. It does not affect S2–S4.

**What holds.**
- All seven worked examples are correct by hand.
- The Q1b decision follows the plan's rule: (γ) at `D^coh`, and at `D^pop` per horizon.
- Q1c, Q1d and Q1e are correctly scoped and directed.
- No unstated hypothesis is used, and no principle `P` is fitted.
- There is no overlap with #873 or #1049. The one result bearing on #914 is routed, not acted on.

## Check 1: verdicts, layers, scope, direction

### The examples (§10), checked by hand

Each example was checked with the coherence formula
`Φ_t(|b⟩⟨c|) = Σ_h ω(h)[K_t(b,h)=K_t(c,h)] |A_t(b,h)⟩⟨A_t(c,h)|`. That is `Main:338`, part (a);
the anchor is correct.

| Example | Check | Result |
| --- | --- | --- |
| E1 | `x` has a single hidden state, so `Φ_1 = id`. For `x'`: `K = y⊕v`, so `[y⊕b=y⊕c] = δ_bc`, giving complete Z-dephasing. `T = δ` for both, and `φ'^2 = id`. `e = id_{v}` satisfies `GR:132`'s injection conditions: `B_{n-1}(x) = ∅`, and the update at `v` reads only `v` in both systems. | correct |
| E2 | With `π = π^{-1}`: `πφπ(v,h) = π(h, h⊕v) = (h,v)`, the swap. Both maps square to the identity, `T(1)` is uniform for both and `T(2) = id`. `Φ_1 = (ρ+XρX)/2` for `φ`, and `Tr ρ·𝟙/2` for the swap. `π` is `σ_0 = id`, `σ_1 = flip`, a fibre-dependent relabelling. | correct |
| E3 | Fixed prior, support `(0,0)`, `(1,0)`. On `(0,0)`: `(v,(0,0))`. On `(1,0)`: `σ^{-1} = (0,1)`, `φ×id` gives `(v,(0,1))`, `σ` gives `(v,(1,0))`. So `v` is kept with a `v`-independent hidden part, and `Φ'' = id`. With the transported prior (support `(0,0)`, `(0,1)`), the `(0,1)` branch gives `(v⊕1,(0,1))`, so `Φ = (ρ+XρX)/2`. | correct |
| E4 | Conjugating by the hidden flip gives `(v⊕h⊕1, h)`. At `h = 0` that is `XρX`, against `id`. Under the uniform prior both are `(ρ+XρX)/2`. | correct |
| E5 | `φ'` is a bijection, and both maps give `Φ_1 = (ρ+XρX)/2` (hidden part independent of `v`). `φ'^2(v,h) = (v⊕1,h)`, so `Φ'_2 = XρX` while `Φ_2 = id`, and `T(2)` differs. | correct |
| E6 | At `V={a}`: channels `id`, `id`, `XρX`. At `V={b}`: `id`, `XρX`, `id`. At `{a,b}`: `id`, `𝟙⊗X`, `X⊗𝟙`, all distinct. This supports Prop. 6.2, and Prop. 6.3(a) with `V_1={a}`, `V_2={b}`. | correct |
| E7 | `θ = Ad_H` with `HXH = Z` gives `θ∘Φ_X* = Φ_Z*∘θ`, so the two are `∼_obs`. Of the visible relabellings, `Ad_X` fixes `Φ_Z` (since `XZX = −Z`) and the identity is trivial, so `Φ_X` is not reached. | correct |

### Other spot checks (all hold unless a finding says otherwise)

- **Kernel statements.** Read at the pin, the identifiers behind O6 and Proposition 4.4 state what
  the note uses:
  - `familyAt_single`;
  - `trace_wordEval_enlarge`, which requires a *balanced* word and unitary `δ`; the note says
    "balanced";
  - `trace_wordEval_hiddenConjugate`, valid for any hidden unitary on `C_H × A`;
  - `trace_wordEval_conj`;
  - `pairC_wordTraces`, with traces 1, 0, 0;
  - `ST3_pairC`;
  - `ST4_pairC`, the one-step form, as the note says.
- **Normalized trace.** `τ = Tr w/|C_H|` is invariant under enlargement:
  `|A|·Tr w(U)/(|C_H||A|) = τ_U`.
- **The orbit argument.** It is correct for `|C_V| = 2`. If `τ_{U'} = τ_U∘g`, then evaluating at
  `g^{-1}w_0 ∈ {w_0, w_1}` would require the value `1/3`, but both values are 0.
- **Lemma 4.2(a).** Closure under composition holds, as does datum preservation for every
  (i)(iii)-morphism: conjugation transports the prior, and a decoupled product factor traces out.
- **Lemma 4.2(b).** The induction is sound. Each edge of a path of length `≤ n−1` has both ends in
  `V ∪ B_{n-1}(x)`, where the reading relation is carried exactly. The composite's domain is
  covered because the second injection's domain includes the sites read by `V ∪ B_{n-1}(x')`.
- **Proposition 6.1.** `Tr_{V'∖V}Φ^{V'}_t(ρ⊗ρ_{V'∖V}) = Φ^V_t(ρ)` holds for the product prior
  `ρ_{V'∖V}⊗ω'`, by associativity of partial traces. `GR:743` is a correct cite.
- **Lemma 7.1** is correct. **Proposition 7.3** gives each direction separately, as §A.34 requires.
- **Anchors** are correct: `Sub:344` (de Bruijn pair), `Sub:300` (Remark),
  `Main:740` (xi) (A4 "up to gauge").
- **Proposition 5.1** follows from `|C_V| = q^{|V|}` and the non-isomorphism of full matrix algebras
  of different dimension. It is correctly confined to resolved readouts, with the coarse case
  inconclusive (O).
- **Layers.** Every result the note produces is labelled A, or D where it relies on `GR:132` or
  Appendix B. K appears only for existing kernel theorems. No witness → theorem or finite →
  universal step was found except in finding 1.

## Check 2: hypotheses and P

- No hypothesis beyond the cited theorems' own is used. H-OBS is correctly not named:
  Propositions 6.1–6.3 use only the definitions, `GR:743` and `Main:86`.
- H-ATT is correctly left to S3.
- No `P` is named or fitted. The §11 reasons for not offering Methodology §19 as `P` are drawn from
  S1's own results, and the note states that S5's Q5b test is left to S5.

## Check 3: the reading question on Q1b's (γ)

**The plan supports the list reading.** (γ) is decided by the defining properties the decision rule
enumerates: closure, identity, inverses where required, associativity, and well-definedness on
`D_I` per horizon. The clause "whose generated equivalence relation is `D_I`-equality on its image"
is not one of them. Three reasons:

1. The rule says "all of whose defining properties (…) are proved" and gives the list in
   parentheses. The rule governs the verdict (plan §1.3: "each verdict sentence is generated from
   the decision rule").
2. Read in the equality sense, the clause is the completeness of the generators. The plan excludes
   that as a target: §5 non-goal "No completeness proof for Theorem 24's generators (#914 row 19)",
   and audit G1.5. A reading that makes S1's type verdict depend on completeness contradicts the
   plan's own scope.
3. Read in the soundness sense ("the generated relation lies within `D_I`-equality"), the clause is
   already implied by the listed property "well-definedness on `D_I`".

**What the note did is correct.** It applied the list, reported the clause separately in both
directions (Proposition 4.3, containment; Proposition 4.4, non-exhaustion), and recorded the reading
for review.

**No owner decision is needed for S1.** The equality reading would leave `D^coh` with no outcome
class, but the plan does not adopt that reading. If the owner wants the equality sense to be part
of (γ), that is a plan amendment (§A.50 item 5 applies only if the plan is treated as frozen). It is
not a correction of S1.

**Recommendation.** S5 and any later text should describe the Q1b outcome as "(γ) in the plan's
list sense; the generated relation is sound for `D_I` and, at `D^coh`, not exhaustive
(Prop. 4.4)", so that "(γ)" is never read as completeness.

## Findings

**1. (Required correction.) Proposition 4.4's containment statement is false as written (§A.34).**

- **What the statement says.** The equivalence relation generated by hidden-unitary conjugation,
  (iii), their inverses *and visible relabellings* "is strictly contained in `D^coh`-equality".
- **Why that fails.** At a fixed interface, visible relabellings are L, not datum-preserving
  (§8, Lemma 7.1). So a relation that includes them is not contained in `D^coh`-equality: a
  realization and a visible relabelling of it with a different channel are related but not
  `D^coh`-equal. The two relations are then incomparable.
- **What the proof establishes.** `D^coh`-equality ⊄ the generated relation (non-exhaustion),
  witnessed by Pair C.
- **The fix.** Restate 4.4 as non-exhaustion. Alternatively, restrict the visible relabellings to
  those that preserve `D^coh` (as in `ST2_pairA`); containment then follows from Proposition 4.3,
  and strictness from Pair C.
- **What is unaffected.** §1's headline is correct as stated, because it uses the relation of
  Proposition 4.3, which has no visible relabellings. So are §4.3's last paragraph and the §11
  argument, which use only non-exhaustion.

**2. (Owner decision before S5.) "Class (a) cannot be reached in this investigation" conflicts with
the owner's instruction to "Preserve all three outcome classes".**

- **The conflict.** The instruction is in #1694 comment 7309074522 (`amaybaum`,
  2026-12-01T11:02:06Z). The note's conclusion follows correctly from the approved plan's rule
  (deliverable of S1 at `e708e850`: "a principle not named there cannot support class (a)") together
  with S1 naming no `P`. That rule entered the plan in answer to this reviewer's re-review finding
  R4, which proposed it as one of two options.
- **Why it matters.** S1 is not at fault, but the combined effect removes an outcome class the owner
  asked to keep. Before S5 prints "(a) unreachable", the owner should decide between two options:
  - accept that (a) is closed for this investigation, with any later `P` pursued under a new
    authorization; or
  - re-admit (a) under R4's other option, where `P` may be stated later and its consequence beyond
    the freedoms is checked on material not used to formulate it.
- **Effect on S2–S4.** None; they do not depend on this choice. Until the owner decides, the §12
  "S5 carries: class (a) unreachable" entry should read "class (a) unreachable under the plan's S1
  rule; owner decision pending".

**3. (Nit.) The authorization record is not quoted (§A.42 item 7, §A.51).** §0 says the approval
"is cited by the writer, not restated here". The record exists: #1694 comment 7309074522, quoting
"Approve the independently reviewed and revised plan for execution. Preserve all three outcome
classes …" and "Proceed with the approved #1694 … plans". Quote it with its author and time.

**4. (Nit.) Bearing on #914 row 19 (overlap check).**

- **What Proposition 4.4 shows.** At the `Sub:249` datum, on finite bijective realizations with
  uniform prior and finite unitary factors, the generators do not exhaust `∼`. That is a partial
  answer to the completeness question that `Sub:276` records as open and #914 row 19 owns.
- **What is missing from the routing.** The note routes it correctly, but should say explicitly that:
  - the result is unreviewed, at layer A over kernel inputs;
  - the measurable and infinite factors of Theorem 24(iii) (`Sub:262`) and family (ii) are outside
    its class;
  - it is not used as a change of status. Any change to `Sub:276`'s "open" is for row 19's owner
    and the consolidated correction proposal.

**5. (Nit.) Count in Q1a.** §1 says "four strictnesses are proved; three strictnesses are open".
Table 3.2 has four proved (O1, O2, O6, O8), two open (O3, O7) and two not examined (O4, O5).
§12 also lists O5 among "strict where marked", although O5's strictness is not examined.

**6. (Nit.) The groupoid refutation at `D^pop` via E1 holds only for horizon `n ≥ 2`.** At `n = 1`,
`B_0 = ∅` and the injection's domain in `x'` is `{v}`, so an inverse injection exists. Since (β) is
refuted anyway by (iii) (`p_A`), the verdict is unaffected. Scope the sentence.

**7. (Nit.) Proposition 7.4 needs a translation-invariant hidden prior** (for example uniform) for
`g·x = x` at the transported interface. Add it to the hypotheses.

**8. (Nit.) The base datum of §8's `D^rel` column is not stated.** The (J) row reads "R on hidden
sites" there, but (J) is out at `D^coh`. Name the underlying datum, either per row or as
`D^pop`-based, so that rows are not read at the coherent datum.

**9. (Nit.) K6 is checked on an analogue.** The plan's K6 concerns Corollary 9.8's off-reference
freedom; the note demonstrates the same behaviour on family (i) (E4). Say that it is an analogue, or
add the one-line off-reference case (`Str:668`), which needs no computation.

**10. (Nit.) Carry-forward gaps (check 4).**
- **S2** should also carry:
  - K6/E4 (family (i) becomes L when the hidden sector is preparable), which is Q2c's input;
  - O3 open (`D^comb` versus `D^coh`), because Q2's operational datum is above `D^coh`;
  - Proposition 4.4 (equal `D^coh` without conjugacy), for Q2b's question whether `F` is well
    defined on classes.
- **S4** should carry §8's visible-relabelling row (L at coordinate data), which is Q4b's starting
  point.

The rest of §12 is complete and correct: the datum per conclusion; `F` as a functor on a category
with non-invertible arrows; E2.4 at the population datum; injections population-only and per
horizon; `D_I^rel` and the K8 case; posit (xvi) left to S3; H-ATT's failure condition needing a
fixed identification of labels; S4's definition of (i).

**11. (Nit.) E1's notation.** "`x`: `C_H = {y}`" reads as a hidden bit named `y`. Write "a single
hidden state" for `x`, and `C_H = {0,1}` for `x'`.

## Check 5: overlap

- **#914.** S1 sources no phases, instruments or completions. Proposition 4.4 extends #914's
  `ST4_pairC` from one step to zigzags and is routed to row 19 (finding 4). No other #914 work is
  touched.
- **#873.** Nothing in S1 concerns field equations, coupling or curvature.
- **#1049.** Q1c concerns alphabet change (family (ii)), not affine relabelling or A5. Lemma 7.1's
  relabellings are bijections; none is classified as an admissible OI gauge transformation for
  #1049's question.

Register: S1 is a verification record, not paper prose, and contains no §A.32–§A.33 issue.
