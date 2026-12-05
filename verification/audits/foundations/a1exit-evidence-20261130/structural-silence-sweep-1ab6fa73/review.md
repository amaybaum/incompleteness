# Bounded completeness sweep: structural-silence claims in X (A1 retirement, Q10)

Reviewer: independent, non-author. Read-only. Authority: Q10, amaybaum, #1477 comment 7254999375 (2026-11-29T11:16:30Z), read in full.
Defect family: ruling (c) of `q7-correction-review-486ce9eb.md` and the Q8 records review `q8-records-review-f68aac32.md`
(sha256 5de7acb1…58c9, verified), both at `tools/a1-evidence-reviews-20261128` @ e9ec6f94.

## Construction of X
- `edits.json` from `research/a1exit-amendment-prep-20261128` @ 1ab6fa73: sha256 75d22aef92cd7e220672ba601ff35f25b437da93963d47f461a0ab3dc731e7fe (matches pin); 458 records; drafting_base feca0cd4.
- Applied to H = feca0cd4: every `old` unique in its file at H; 0 overlapping spans; 458 splices in 48 files.
- Scope covered: all 46 `.md` under `papers/` and `book/` at H (incl. `book/README.md`, the FULL file and the READMEs under `papers/oi_lattice_code/` and `papers/main_repro/`).
- Computation.md, ch14, README.md and Complexity.md have the same line count at H and X (records are in-line), so X line = H line for them. FULL lines shift by +2 at ch14's §14.8 region (X vs H given per site).

## Method
1. Regex families over all 46 files: P vs NP / NP / P = NP / P ≠ NP; complexity class / complexity-theoretic / computational complexity / polynomial-time / BQP / PSPACE; asymptotic; axiom type / axioms of a different type / kind or type of content / deliver(s); bridg*; entail / non-entail; silen*; agnostic (word-boundary); stipulat*; physical axioms / physics axioms / physical-substrate / physical foundations; cannot settle/decide/resolve/deliver; no position; uncommitted; decline(s).
2. Every hit with complexity content was read in context: Computation §§1, 5.1–5.6, 6, 7.4, 8 in full; ch14 §§14.1–14.2, 14.8–14.10 in full; README:82; Complexity:298. Hits with no complexity content (regimes of silence in ch04/Substratum:542, space/rotation in ch19:246, cosmic topology in ch18, diagnostic/silencing, Methodology's axiom discussion) are out of the family and were excluded after reading.
3. FULL: every FULL line matching the families and carrying complexity content (53 lines) was mapped by byte identity to a chapter line; all 53 are mirrors, so FULL inherits the chapter classification. No FULL-only text.
4. Judged scientific meaning: does the sentence assert that the framework's axiom type cannot bear on complexity-class structure, or that physical(-substrate) axioms do not / cannot bridge to or deliver asymptotic content, without finite scope in its own sentence or in an immediately adjacent governing finite-scoped argument?

## Counts (41 classified statements; full list in classification.json)
- SCOPED: 6. SCOPED-BY-REFERENCE: 7 (one, Computation:204, disputed in part). GENERAL-SILENCE: 22.
- DEFECT (KNOWN, Q10): 3 chapter sites = 5 with FULL mirrors: ch14:206 = FULL:3810 (H 3808); book/README.md:82; ch14:184 = FULL:3788 (H 3786), sentence "They do not deliver content of the type required to bear on internal complexity-class structure."
- DEFECT (NEW): 3, all in papers/Computation.md (no FULL mirror).

## Q10's by-reference treatments
- Heading Computation:174 "### 5.4 The silence is structural, not stipulative" and ch14:184 lead "**The silence is structural, not stipulative.**" (= FULL:3788): **confirmed** SCOPED-BY-REFERENCE. In X the argument and the conclusion they head both open "For a finite substratum".
- Computation:204: **confirmed for the noun phrase, disputed for the clause.** "the OI framework's structural silence on P vs NP" names the §5.4 result and reads by reference. But the same sentence asserts, in the paper's voice: "Aaronson posits $\mathrm{P} \neq \mathrm{NP}$ as a physical principle rather than deriving it from physical axioms, because the latter cannot deliver it". That is an unscoped claim that physical axioms cannot deliver P ≠ NP. §5.5 (:184–196) lies between it and §5.4, so it is not immediately adjacent. Ruling (c) addressed only the noun phrase. Same family as Computation:17.

## NEW DEFECTS
**N1. Computation:226 (X = H line 226).**
> "The previous section's negative result — that physical-substrate axioms do not bridge to asymptotic complexity content — should not be read as foreclosing all framework-relative complexity-theoretic content."

This is the paper's twin of KNOWN ch14:206, almost word for word, and in the same position: the first sentence of the section after the argument. It restates §6 as an unqualified negative result about physical-substrate axioms. The only support is §6's finite premise (:220, "finite physical structure at each moment"). If ch14:206 is a defect, so is this. It is also stronger than §6's own "is itself an open methodological question"; that point does not depend on A1 (see S2). **Same family as Computation:17**, and within Q10's purpose. It is not among Q10's five authorized records.

**N2. Computation:278 (X = H line 278), created by record D457.**
> X: "Universal complexity-theoretic claims that would require bridging physical-substrate axioms to asymptotic-algorithmic content. The bridge does not appear achievable from physical-substrate axioms alone."
> H: "… bridging finite-physical-structure axioms to asymptotic-algorithmic content. The bridge does not appear achievable from physical-substrate axioms alone."

At H the finite premise was carried by "finite-physical-structure axioms", and the second sentence read by reference to it. D457 (Q7 list entry 7) removed "finite". The Q7 review gave as its reason that "No argument in those passages uses finiteness". Ruling (c) of the same review contradicts that reason: the bridge argument (§5.4:178, §6:220) is the finite one. So in X the hedged non-bridging assessment ("does not appear achievable") is stated for physical-substrate axioms with no finite scope. The first sentence, read as an item under "does not establish", is general and can stand. The second sentence is the structural claim. Compare D454 at ch14:188, which kept the finiteness and scoped it ("finite at each moment for a finite substratum"). D457 treats the parallel case the other way. **Same family as Computation:17**, but the fix is a re-cut of an existing Q7-authorized record, not a new record. It therefore falls outside Q10's five-record authorization, and an owner decision is needed. One possible wording, for illustration only: "… For a finite substratum, the bridge does not appear achievable from physical-substrate axioms alone." (or restore D454's pattern).

**N3. Computation:206 (X = H line 206).**
> "The framework declines to stipulate, on grounds that the stipulation is not derivable from physical-substrate axioms."

This is an unscoped claim that P vs NP is not derivable from physical-substrate axioms. Its only support is the finite argument of §5.4/§6. Like :204 it sits in §5.6, which is not adjacent to §5.4, and no ruling covers it. **Same family as Computation:17.** It is not among the five records. If the owner extends ruling (c)'s by-reference reading of :204 to all of §5.6, N3 and the :204 clause stand or fall together. Otherwise both need a record.

## Item 4: general silence and structural silence confused
- book/README.md:82 (KNOWN): glosses "structural silence" as "neutrality between both answers". This is the clearest conflation.
- Computation:204: calls the framework's declining to commit to P ≠ NP (general silence) "structural silence". The noun phrase is acceptable by reference. The "cannot deliver" clause is the disputed part.
- Computation:182 (SCOPED-BY-REFERENCE, borderline): "The framework is silent on asymptotic P vs NP because the question lives in the mathematical access mode". This gives general silence a structural cause with no finite scope in the sentence. The paragraph opens "A finite substratum — one with finitely many tokens at any moment —" and the preceding sentence reads "in a finite substratum", so I read it as governed. Not reported as a defect.
- Computation:17, :180, ch14:184 conclusion (X): the two are correctly kept apart.

## Scientifically distinct (A1-independent) observations: need separate authorization; not in the Q10 family
- S1. Computation:182 cites "Methodology §17 in its sharpened form" for a "mathematical access mode". Methodology §17 (at H and X) has no access-mode content, and the phrase occurs nowhere else in the corpus. The cross-reference resolves to nothing.
- S2. Strength: "cannot deliver it" (Computation:204, :218; ch14:188 = FULL:3792) and "negative result" (Computation:226) are stronger than the body's "is itself an open methodological question" (Computation:220; ch14:184/188). This is the same separable point ruling (c) assigned to a separate Issue for the abstract's "cannot principled-ly supply". It now has these additional sites.
- S3. Computation:160 / ch14:174 (= FULL:3778): "The framework's commitments do not entail either P = NP or P ≠ NP" is literally stronger than the two-case argument, which shows only that the BQP ceiling is compatible with either answer. Ruling (c) treats §5.2 as adequate general-silence support. I record this and do not classify it as a defect.
- Note for the Q10 writer's review: at ch14:184 the sentence before KNOWN-3, "… deliver content of one specific type: they characterize the boundary structure …", carries the exclusive axiom-type premise of the same claim. A correction to KNOWN-3 should be checked to cover the pair.

## Verdict
The sweep is not clean. Beyond the five KNOWN Q10 sites, there are three NEW same-family defects, all in papers/Computation.md: :226, :278 (introduced by D457) and :206. There is also a partial dispute of the by-reference treatment of Computation:204's "cannot deliver" clause. None of these is covered by Q10's five records. N1 and N3 would need new records, and N2 needs a re-cut of D457. S1–S3 are scientifically distinct and A1-independent.
