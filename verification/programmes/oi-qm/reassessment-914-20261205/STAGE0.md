# P1′ Stage 0: candidate gate

**Standing.** Paper-only Stage 0 of the P1′–P2′ proposal, `verification/programmes/oi-qm/reassessment-914-20261205/P1P2-PROPOSAL.md` at `8a35ddbf72a0f8fcbe19793d8fc0171824169806` (§5, lines 105–115). Owner authorization: `amaybaum`, #914 comment 7438703897 (2026-12-05T13:24Z), quoted at P1P2-PROPOSAL.md@8a35ddbf72a0f8fcbe19793d8fc0171824169806:38: "I approve the condition-4 scoping and authorize Stage 0 of #1768 after one successful independent plan review. Stage 0 remains paper-only, with no computation, new premises or manuscript changes." No computation, no Lean, no manuscript, ledger or registry change. This record is model-written; one independent non-author review is recorded in §6. The arguments marked [here] are argued by hand in this record. It adopts no premise. Physical measurement sourcing remains NOT PASSED.

**Goal link (§A.47).** #914. Stage 0 decides which members of the proposal's closed candidate list may enter Stage 1 for P1′ obligations (a)–(c), and, where none may, which premise or principle each stops at. It does not decide any obligation.

**Reading of the outcomes** (owner, relayed by the coordinating session, 2026-12-05; consistent with P1P2-PROPOSAL.md@8a35ddbf72a0f8fcbe19793d8fc0171824169806:61–66):
- **pass:** a physically motivated candidate survives the preliminary conditions (1–3; 1–4 for Route B);
- **violation:** the candidate contradicts a required condition or is circular; it is rejected and not repaired;
- **conditional:** the candidate is viable only under an additional physical premise, which is named; it stops under stop 2;
- **gap:** existing evidence is insufficient to determine its viability; the missing item is named.

A candidate that reduces to an already-screened class (BORN-SEL X1–X13) is recorded as **rejected** under the plan's N0(ii) rule ([PROP]:66): a reduction to an already-screened class, not one of the four outcomes.

A pass would not establish the Born rule or quantum soundness. It would only identify a credible route for Stage 1, where conditions 5–6 and obligations (a)–(c) are tested.

**Sources.**
- [PROP] `verification/programmes/oi-qm/reassessment-914-20261205/P1P2-PROPOSAL.md` at `8a35ddbf72a0f8fcbe19793d8fc0171824169806`, branch `research/reassessment-914-20261205`; off `main`.
- [BSEL] `verification/programmes/oi-qm/born/bornsel-screen-1059-20261205/BLOCKER.md` at `e16b739855f62f98dcb6def66331fbe19a5f6abf`, branch `research/bornsel-plan-1059-20261205`; off `main`, lemmas N1–N4 argued by hand and unreviewed. Used as a candidate source and as context, not as a premise ([PROP]:9).
- [MAIN] `papers/Main.md` at `67ff9e606401057b846028fbb442fa91afbcc51c` (`main`).
- [BSM1] `verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md` at `67ff9e606401057b846028fbb442fa91afbcc51c` (`main`); its own standing is author argument awaiting result review ([BSM1]:3–10).
- [AG] `AGENTS.md` at `67ff9e606401057b846028fbb442fa91afbcc51c`, §A.29 (lines 21–61).

***

## 0. Common frame

**Record map** ([BSEL]:43–50, N1). For a controlled setting `c`, an attempt's record is `D_c(k) = R(Φ(k))` for `k` in the fibre `K_c` of joint hidden configurations (system, apparatus, environment) on the read's dependency cone compatible with `c`; `Φ = φ^t` is the deterministic bijective update over the `t` ticks from setting to read; `R` is the readout. The record law is the pushforward `(D_c)_#μ` of the joint law `μ` on `K_c`. A candidate therefore consists of (1) an eligible class `𝒞_c` of laws on `K_c`, (2) the data fixing `K_c`, `t` and `R`. Per condition 1 ([PROP]:54), every free choice in `R`, `t` or `K_c` is part of the candidate.

**Readout data common to all candidates.** `R` is a function from configurations on a finite readout region to a finite record alphabet, fixed by the apparatus as embedded. On present records no result derives `R` from the ledger and the embedding; it is taken from the experiment's apparatus specification. Every candidate below is defined with `R`, `t` and the window fixing `K_c` as given by that specification and frozen before any comparison with quantum data. Their physical justification under §A.29 is a shared open item; it is not used to separate the candidates, and it is carried into every Stage 1 verdict.

**N2, N3 as used here** ([BSEL]:53–65). An eligible class containing all flat laws of some size `m < |K_c|` (in particular all point masses, `m = 1`) has a common record law only if `D_c` is constant. A permutation-symmetric class with a common law, exact or approximate, has the counting (fibre-Haar) pushforward as that law. Both are hand-argued and unreviewed; [PROP]:9 states that the Route A/B split is revisited if N3 fails review.

***

## 1. Candidate A: Route A, extension of posit (iv) to fibre-Haar

**(i) Definition.**
- *Carrier and update:* the ledger carrier and update ([MAIN]:740, items (viii), (xiii), (xvi)), on a site set of any cardinality.
- *Law:* for each attempt with controlled setting `c`, the joint configuration on the read's dependency cone is drawn from fibre-Haar `μ_c`: product Haar (counting on a finite representative) conditioned on `K_c`. When `c` is an event on a finite window, `K_c` is a cylinder of positive Haar measure and `μ_c` is the uniform law on the finitely many cone configurations compatible with `c`; no disintegration choice arises. If `c` constrained infinitely many coordinates the conditioning would need a disintegration, which would be a free choice; the candidate excludes that case.
- *Eligible class:* `𝒞_c = {μ_c}`. Every preparation matching `c` carries `μ_c`.
- *Attempts:* successive attempts are independent draws from `μ_c`. Without this clause the across-attempt law is the single-history frequency of hidden resources, which is BORN-SEL class X2 ([BSEL]:20; [BSEL]:77–79, N5), and on finite representatives that frequency disagrees with counting ([BSM1]:281–293).
- *Record map:* `D_c = R∘φ^t` restricted to `K_c`, with `R`, `t` and the window as in §0. The update is the ledger's; a different update (for example the non-linear, preparation-indexed adjacency of H-Bell, [MAIN]:428) changes `D_c` but not the law, and remains inside this candidate as a dynamics variant, carrying H-Bell's own open status.
- *Record law:* `P(r | c) = |D_c^{-1}(r)| / |K_c|`, the preimage fraction. Route A's burden is that the dynamics produce the required preimage sizes ([PROP]:33–36).

**(ii) Conditions 1–3.**
- Condition 1: the class uses posit (iv)'s selection, the ledger dynamics and the embedding; `R` is fixed as in §0 and not chosen for the comparison. Met as to fixing before comparison; `R`'s physical justification under §A.29 open (§0).
- Condition 2: the conditioning is on the controlled setting and accessible records, not on outcome frequencies; (iv)'s phrase "compatible with the observer's records" is read as excluding them ([PROP]:55). Met.
- Condition 3: no Born weight, amplitude, Bloch-ball or `D² + V² ≤ 1` reference. Met.
- Condition 4 does not apply to Route A ([PROP]:38, 61).

**(iii) Premise check.** Posit (iv) is stated as "the maximal-entropy invariant measure compatible with the observer's records" on a finite representative, as the measure selection for constructed realizations, "not derived" ([MAIN]:740). Main treats the counting measure as "the default, not a constraint on representations"; a realization carries its own hidden prior `μ_H` ([MAIN]:60). Candidate A asserts more than this in three respects [here]:
1. it carries (iv) beyond the finite representative to fibre-Haar on an infinite carrier;
2. it turns (iv) from a default for constructed realizations into the law that governs every physical attempt matching `c`, which removes the realization-datum freedom Main keeps (and which [BSM1]:336 records as admissible);
3. it replaces (iv)'s invariance clause by conditioning on `K_c` (the conditioned law is not `φ`-invariant), and adds independence across attempts, which is not on the ledger ([BSM1]:235–255 records the related H-IND as fixed by no record on `main` for P4).

Each is a premise change under [PROP]:153 and §A.50 item 6. [BSM1]:294–296 records the uniform law as H-P (following from OI plus a named principle) wherever it is selected, and H-N (from the dynamics alone) as refuted.

**Skepticism (§A.31).** The commonality of the record law across preparations matching `c` is, under A, a consequence of the premise, not a derivation: the eligible class is a singleton by definition. N3 shows that fibre-Haar is the only common law any symmetric class can give, which explains why A is the unique symmetric candidate; it supplies no physical reason that attempts draw from it. Main's own description of (iv) is "a standard but substantive epistemic postulate" ([MAIN]:740); the epistemic reading is the one N5 rejects as a selection mechanism ([BSEL]:77–80). A physical motivation is therefore not yet established for the premise; the candidate is coherent and non-circular under it.

**Outcome: conditional** on the named premise **P-A**: *every attempt with controlled setting `c` draws its joint hidden configuration on the read's dependency cone from fibre-Haar on `K_c`, independently across attempts, on a carrier of any cardinality.* Stop 2 ([PROP]:173).

**Stage-1 obstacle (not decided here).** Under three hypotheses (the linear update A5, `R` affine over `ℤ_q`, and `K_c` a coset), `D_c` is affine on `K_c`, so its fibre-Haar pushforward is uniform on an affine coset (compare the uniform group mixture of Lemma 2, [MAIN]:308–312). The exits are: `R = g∘(affine)` with `g` non-injective, which reopens condition 1's freedom in `R`; `K_c` not a coset; or the non-linear H-Bell branch. The exponent question O1 ([BSEL]:31, 103; stated without the label at [MAIN]:290) remains in each case.

***

## 2. Candidate B1: derived relaxation class ([BSEL] items 1–2)

**(i) Definition.** [BSEL]:96–103 asks for a derivation, from the existing ledger and the observer's embedding, that every hidden-resource law an embedded attempt can carry on the read's dependency cone lies in a class excluding the small flat laws, fixed without reference to the target weights and not permutation-symmetric on the fibre. The candidate written from the ledger alone [here]:
- *Earlier law class:* `Λ`, the laws an earlier stage (the preparation's source, `τ` ticks before the setting) can carry.
- *Eligible class:* `𝒞_c = { marginal on the cone, conditioned on K_c, of (φ^τ)_#λ : λ ∈ Λ, τ ≥ τ_0 }`, with `τ_0` a relaxation time fixed by the dynamics.
- *Record map:* `D_c = R∘φ^t` on `K_c`, as in §0.

`Λ` and `τ_0` are the free data; condition 1 requires both to be fixed by the ledger and the embedding.

**(ii) Conditions 2–3.** The definition references no frequency, Born weight, amplitude or Bloch-ball datum. Met by reference, for any `Λ` stated without target data.

**(iii) Route B derivation attempt [here].**
1. *Deterministic relaxation preserves flat laws.* For a bijection, `(φ^τ)_#u_T = u_{φ^τ(T)}`, a flat law of the same size; in particular `(φ^τ)_#δ_x = δ_{φ^τ x}`. A marginal of a point mass is a point mass, and conditioning a flat law on `K_c` gives a flat law on the intersection. For any deterministic map, point masses go to point masses, and non-surjectivity only shrinks the set of configurations in `K_c` that are reached. This holds on an infinite carrier as well, since `K_c` is finite and cylinder sets have positive Haar measure.
2. *Hence point masses enter `𝒞_c` whenever they are in `Λ`.* If `Λ` contains every point mass of the carrier, then, since `φ^τ` is a bijection and the projection to the cone is onto, every point mass on `K_c` lies in `𝒞_c`; by N2 with `m = 1` the common law is degenerate ([BSEL]:53–58).
3. *The exclusion is inherited, not derived.* `𝒞_c` excludes the small flat laws only if `Λ` already does. The question moves to the earlier stage and becomes no weaker: the donor or source inheritance of X10–X11 ([BSEL]:28–29). Marginalization onto the cone can turn a size-2 flat law into a point mass, so excluding small flat laws at the source is necessary but not sufficient for excluding them on `K_c`.
4. *The listed exits are closed or not stated in the corpus.* Coarse-grained relaxation of window marginals is the diffusivity and mixing route X7, closed by owner ruling (#914 c.7284538982; [BSEL]:25, 99–100). Fresh randomness at each attempt is X5 with H-IND ([BSEL]:24). Observer formation is X12, not stated independently of its target ([BSEL]:30, 100). The finite-capacity restriction F1 is epistemic and reduces to X2/X5 ([BSEL]:75–80).
5. *Non-symmetry* cannot be assessed: without a stated `Λ` the class is not fixed. No `Λ` is fixed by the ledger as stated; step 3 shows the update cannot supply the exclusion.

The ledger hidden-sector mixing hypothesis (v) and the effective-mixing hypothesis (EM) do not change step 1: Main records (v) as "the same open dynamical question as the typicality selection in (iv)" ([MAIN]:740), and both concern mixing (X4/X7), which acts on coarse-grained marginals, not on the fine-grained law that N1 pushes forward.

**Outcome: gap.** Per [PROP]:66 a failure to derive condition 4 is a named gap. The missing item: *a physical principle, not stated in terms of target weights and acting at the preparation's source, that restricts the hidden-resource laws an embedded attempt can carry on the read's dependency cone to a class that excludes every point mass on `K_c` and contains no complete family of size-`m` flat laws for any `m < |K_c|` (N2), and whose convex hull does not contain `u_{K_c}` (N3)*. Step 1 shows the deterministic reversible dynamics cannot supply it: such a principle must act on the law at some stage, not through the update.

***

## 3. Candidates B2: a stated ingredient beyond X1–X13

The corpus was searched for law classes that add a stated ingredient beyond X1–X13 ([PROP]:108; N0(ii), [BSEL]:37–41). The items found:

| Item | Where stated | Assessment [here] | Outcome |
|---|---|---|---|
| B2-a: finite observer capacity (F1, purification record Q5) excluding point-mass preparations | [BSEL]:75–80; purification record, branch `research/purification-914-20261205` at `3e089db6` (off `main`, short id as cited there) | Bounds what the observer records and controls, not which configuration occurs; reduces to X2 or X5 with H-IND | **rejected:** reduces to X2/X5 (N0(ii), [PROP]:66); rests on BSEL N5, argued by hand and unreviewed |
| B2-b: final-boundary or two-time selection | named only as a phrase in [BSEL]:82; no statement on `main` (search of `papers/` and `verification/`) | No class, record map or physical property is stated anywhere in the corpus; it cannot be written out without new physics, which this stage does not introduce. If stated, on a deterministic bijective carrier a final-boundary condition pulls back by `φ^{-T}` to an initial-law restriction, so it falls under N1 and the B1 analysis | **gap** (not stated in the corpus) |
| B2-c(i): restricted non-polytopal preparation domain defined as the image of the Bloch ball | [BSEL]:83–84; [MAIN]:574 (the SIC instance) | The domain is defined by reference to the Bloch ball | **violation** (condition 3) |
| B2-c(ii): restricted non-polytopal preparation domain, domain left unspecified | [BSEL]:83–84 | N1 places it in the record-map frame; what remains is N4's open freedom, with no physical specification of the domain in the corpus | **gap** (as B1: no stated domain meeting N2–N3) |
| B2-d: H-Bell preparation-indexed adjacency | [MAIN]:422, 428 | An update ingredient, not a law class; it leaves N1 unchanged and adds no restriction on `μ` | recorded under candidate A as a dynamics variant; no separate outcome |

A change of carrier to a non-deterministic or non-classical substratum ([BSEL]:107–108, item 4) bypasses N1 but is not an initial-law class and is outside P1′'s question ([PROP]:21). It would be a Layer-0 revision under §A.29 ([AG]:32–44) and a posit-ledger change under §A.50 items 2 and 6. It is recorded here and receives no Stage 0 outcome.

No physically stated new hypothesis was found in the corpus for B2, and none is proposed here ([PROP]:148–152).

***

## 4. Outcome table

| Candidate | Route | Record map fixed before comparison | Conditions 2–3 | Condition 4 | Outcome | Named premise or gap |
|---|---|---|---|---|---|---|
| A: fibre-Haar extension of (iv) | A | met as to fixing before comparison; `R`'s physical justification under §A.29 open (§0) | met | n/a | **conditional** | P-A (extension of (iv) beyond the finite representative, as the per-attempt law, with independence across attempts) |
| B1: derived relaxation class | B | yes, given `Λ`, `τ_0` | met | not derived | **gap** | no principle restricts the hidden-resource law away from small flat laws; deterministic relaxation preserves flat laws |
| B2-a: F1 capacity restriction | B | as N5 | met | n/a (reduces) | **rejected** (reduction under N0(ii)) | reduces to X2/X5; rests on BSEL N5, unreviewed |
| B2-b: final-boundary selection | B | not stated in the corpus | not assessable | not assessable | **gap** | not stated in the corpus |
| B2-c(i): non-polytopal domain as Bloch-ball image | B | as N1 | condition 3 fails | not reached | **violation** | references the Bloch ball |
| B2-c(ii): non-polytopal domain, unspecified | B | as N1 | met | not derived | **gap** | no stated domain; N4's open freedom |

***

## 5. Stage 0 verdict

**No candidate passes.** One candidate, A, is conditional on the named premise P-A. Route B has no passing or conditional candidate: B1, B2-b and B2-c(ii) are gaps; B2-c(i) is a violation of condition 3; B2-a is rejected as a reduction to X2/X5 under N0(ii).

**Stops.**
- **Stop 2** ([PROP]:173) fires for candidate A: it needs the posit-(iv) extension to proceed. The unit halts and reports to the owner.
- **Route B, stop 1 wording** ([PROP]:172). For Route B taken alone, no candidate passes conditions 1–4 unconditionally or conditionally. Stop 1 as written applies to Stage 0 as a whole and does not fire, because A is conditional; the Route B finding is recorded as a missing principle.
- **Stop 3** does not fire: no step above needed computation. Deciding condition 5 for A on a specific readout may need one; that is a Stage 1 matter and would need its own approval.

**Missing physical principle (Route B).** A principle, physical rather than epistemic and fixed without the target weights, that restricts the laws of the hidden resources an embedded attempt carries on the read's dependency cone to a class that excludes every point mass on `K_c` and contains no complete family of size-`m` flat laws for any `m < |K_c|` (N2), and whose convex hull does not contain `u_{K_c}` (N3). On the ledger carrier it must act on the law at the preparation's source, since the deterministic update maps point masses to point masses (§2, steps 1 and 3).

**Missing premise (Route A).** P-A, which converts posit (iv) from a default measure for constructed finite realizations into the law of every physical attempt, on a carrier of any cardinality.

**Owner questions (§A.50 item 6).**
1. Is P-A, with its three components (the extension to a carrier of any cardinality; fibre-Haar as the per-attempt law; independence across attempts), to be introduced as a named, provisional hypothesis for Stage 1 under §A.29 "Introduce, then challenge" ([AG]:45–61), with its physical property stated first and its mathematical, physical and empirical support recorded ([PROP]:148–152), so that Stage 1 tests obligations (a)–(c) and conditions 5–6 on candidate A conditional on it? Or does P1′ stop here for Route A?
2. For Route B, is the missing principle above to be opened as its own accountable research question, or is Route B closed for this unit, leaving P1′ to rest on Route A or to stop?

Until the owner decides, the unit halts. Section 3 of the proposal is not reached; if both questions are answered against continuing, the common-origin test is CO-VOID ([PROP]:84).

***

## 6. Review

One independent non-author review of this record at `21707acb9640921bd196c4991ffbeb6851d46576` returned CONFIRMED WITH CORRECTIONS. This revision applies its findings 1–9: B2-a recorded as rejected by reduction; B2-c split into a condition-3 violation and a gap; "not stated in the corpus" wording; B1 steps 3 and 5 restated; the uniformity obstacle stated under its hypotheses with its exits and O1 cited to BORN-SEL; the missing principle restated in N2–N3 terms; candidate A's condition-1 entry; and the stop-2 line reference. It also applies the optional items: the B2-b pullback line, the deterministic-map note in B1 step 1, and P-A's three components in owner question 1.
