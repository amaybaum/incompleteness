# Delta review: global-finiteness retirement candidate (rv-s2)

**Verdict: FAIL.** There are 8 DEFECTs and 7 notes.

## Inputs and method

- **Inputs.** Only `d4-test/README.md`, `edits-test.json` and `X-prime/` were read, plus `<repository clone>/AGENTS.md` for the rules. I did not read the repository or the base text.
- **Records read.** The edit list holds 432 records, 332 of them under `papers/` or `book/`. I read all 332. For each one, a script (`work/dump2.py`) located its `new` text in `X-prime` and printed about 400 characters of context on each side (`work/dump2.txt`). Deletions were read against their `old` text and the surviving context. Every non-empty `new` text was found in its file; D155's text occurs twice in FULL, and I checked that its mirror lands at FULL:1332.
- **Checks per record.** Each record was judged on four points: (a) it states the correct status, applying independence demonstrated -> A1-independent, no dependence found -> independence not established, dependence established -> conditional, necessary premise removed without replacement -> open; (b) finite-only claims keep an explicit finite scope; (c) it introduces no stronger claim; (d) it states no finiteness premise in any wording. Judgements were made on the meaning in context. Where a sentence was suspect I cross-checked it against the source it relies on in X-prime: Main §1.2 Remark, Theorem 24(iii), and the GR §8.5 conditions.
- **Paraphrase sweep.** Because the brief asks for premises 'in any wording', I also swept X-prime for paraphrases (`finitely many`, `bounded number`, `fixed size`, `every substratum`, `every candidate`, `presuppose`, and others; `work/sweep*.txt`). I then string-searched every hit against all 432 records to see whether a record produced it.
- **Pressure test.** Each candidate DEFECT was given its most charitable reading. It was kept only where that reading fails. The pressure test is recorded with each finding in `findings.json`.

## DEFECTs

### 1. D231 — papers/Main.md:62

> the recurrence-scale conclusion of §2.3 holds for every substratum, since every substratum OI admits has only finitely many states.

**Reason.** States finiteness as a condition every OI-admitted substratum meets (a premise, in other wording) and uses it to present a finite-only result as holding for every substratum. Rule: dependence established (the exact return and its index are 'statements about the finite representative', same Remark) -> the conclusion is finite-scoped/conditional, not universal. Contradicts the same Remark ('statements about finite representatives', D229) and the configuration-space paragraph of Main:44 (D259: 'No restriction is imposed on its cardinality'). The transfer clause it is appended to covers only representatives reached by relabelling, decoupled enlargement or alphabet change.

**Pressure test.** Read in context, no charitable reading survives: 'since every substratum OI admits has only finitely many states' is a universal premise, and 'holds for every substratum' is an unconditional claim. The old item (ii) said the recurrence-scale conclusion 'is a statement about finite representatives'; the new text reverses that.

### 2. D412 — papers/SM.md:1394

> and the requirement, common to every substratum the framework admits, that the total system cannot exceed a fixed size,

**Reason.** Introduces a finiteness premise attributed to every admitted substratum. The record's own reason lists only Theorem 5's premises, the matter action and Proposition 14a's input, so this clause has no stated basis. It contradicts the same paragraph's D402 clause ('it is not established whether the entries require finiteness of the substratum') and the SM:1400 counterpart (D414), which carries the same premise set without it.

**Pressure test.** Not a scope clause: it is worded as a requirement on every substratum the framework admits. Removing it restores agreement with D402 and D414.

### 3. D148, D149 — book/ch04-methodology.md:26; book/The-Incompleteness-of-Observation-FULL.md:1132

> together with the bound on the number of configurations that every candidate substratum must respect, are not derivable

**Reason.** Reinstates the retired posit as 'a bound on the number of configurations' that every candidate substratum must respect. This is a finiteness premise in other wording, and the record's reason says the motivation of A1 'is removed with the identifier'. It conflicts with appendix C (D198: 'The framework assumes neither that the substratum is finite nor that it is infinite').

**Pressure test.** The next clause ('restrictions on the class of substrata the reconstruction considers') could suggest scope, but 'every candidate substratum must respect' is universal. A scope wording would be 'with the finite-substratum scope of the reconstruction theorem', as D146 does in the same chapter.

### 4. D050 — papers/Structure.md:134

> OI's framework selects a specific universality class (and a specific substratum representative within that class) by restricting to finite substrata and adding structural conditions A2–A6 [Substratum §3]:

**Reason.** Finiteness becomes a selection condition of OI's framework for its specific class and representative, not the scope of a stated class or theorem. Six lines later (Structure:140, D053) the same text calls the finite OI class 'the finite subclass of OI's specific universality class (Level D)'. The two statements are incompatible: the class D050 defines by finiteness is the class D053 says strictly contains the finite subclass.

**Pressure test.** Charitable reading: 'OI's framework' means Theorem 23's finite scope. The sentence does not say so, and it makes finiteness part of what selects OI's representative. Wording consistent with D053 and D060 would say that the finite OI class, the scope of Theorem 23, is obtained by restricting to finite substrata.

### 5. D070 — papers/Structure.md:331

> they must satisfy the same finiteness and A2–A6 that OI's reconstruction requires

**Reason.** States finiteness as a necessary condition for any representative of OI's equivalence class [(S,φ)]/G_sub, which is a membership condition, not a scope. It is also false relative to the revised Theorem 24(iii) (D363, Substratum:257): G_sub contains adjunction of a classical factor 'of any cardinality' with bijective dynamics, so the class contains infinite representatives. D060 of the same section was explicitly reworded so that finiteness is scope, not a membership condition (review round 1, F8); this site was not.

**Pressure test.** Because 'OI's reconstruction requires' could refer to Theorem 23's finite scope, the 'requires' half alone is borderline. The 'must satisfy ... to be representatives of OI's equivalence class' half is not: it contradicts Theorem 24(iii) as executed.

### 6. D243 — papers/GR.md:673

> These conditions are weaker than OI's full structural conditions (finiteness and A2–A6) except at S3

**Reason.** Lists finiteness among OI's structural conditions, which is the retired posit restated as a framework condition. The record classes it 'no claim changes', but after the retirement finiteness is the scope of the finite class (the corpus form is 'the conditions of the finite OI class (finiteness and A2–A6)', as at Structure D072/D073/D080). GR:679 in the same section speaks of 'OI's specific structural conditions A2–A5'.

**Pressure test.** The comparison S1–S4 against the finite class's conditions is legitimate, so the substance can stand. The defect is attributing finiteness to OI. It is a one-phrase fix.

### 7. D202, D203 — book/appendix-c-objections.md:106; book/The-Incompleteness-of-Observation-FULL.md:6265

> It does not establish finiteness of the total configuration space $S$, and the framework does not assume it: the minimal finite representative is a choice of representative, and

**Reason.** Presents the existence of a finite representative as unconditionally available ('a choice'). In Main §1.2 the minimal recurrent bijective representative is 'defined here for a finite system only ... no construction is given for an infinite S'. The deep-sector freedom covers only independently prepared, normalized, exactly decoupled factors, and Main states that a coupled deep sector is outside it. The old text's conditional gauge reading (under A1) becomes an unconditional one: conditional presented as unconditional, with finiteness smuggled in as 'always choosable'.

**Pressure test.** The next clause names the decoupled-factor condition, but only for the cardinality of a deep-sector factor, not for the availability of a finite representative. Medium confidence. Fix: 'results stated for a finite representative take it finite; where the deep sector is an exactly decoupled normalized factor, its cardinality is not fixed by the interface data'.

### 8. (none: executed text not produced by any record) — papers/Main.md:26; papers/GR.md:30; papers/Structure.md:56; book/ch19-open-problems.md:64; book/The-Incompleteness-of-Observation-FULL.md:5138

> Main:26 'That hiding needs nothing from the universe beyond its having only finitely many states, a requirement any substratum compatible with embedded observation meets.' | GR:30 'Those conditions in turn presuppose that the universe holds a bounded number of configurations, the one property of the substratum on which the Tier 1 relations rest.' | Structure:56 'Membership of the class asks of a representative only that its configuration set cannot exceed a fixed size; within that bound, every further feature of the representative is gauge.' | ch19:64 (and FULL:5138) 'That reading holds for any substratum whatever, provided only that it has finitely many configurations, a proviso the framework places on every candidate.'

**Reason.** Four sentences in the executed text state finiteness as a premise or requirement on every substratum. No record's old or new text contains them (checked by string search over all 432 records). Either they are base text that the edit list failed to retire (a §A.25 propagation gap: the retirement leaves the posit asserted, including in Main's introduction) or they are changes to X-prime not recorded in the edit list (a provenance anomaly under §A.26, contradicting README's statement of how X-prime was built). Reading the base was outside my boundaries, so I could not tell which. Either way the executed text fails the 'no finiteness premise in any wording' principle. These sites also contradict D198, D237 and D259.

**Pressure test.** Each sentence was read in context. All four are universal ('any substratum compatible with embedded observation', 'the universe', 'membership of the class', 'every candidate'), not scoped. Structure:56 also overclaims ('every further feature ... is gauge'). This is outside the per-record scope I was asked to review, but it bears directly on the retirement's correctness.

## Notes

- **D136, D137** (book/ch03-structural-realism.md:44; FULL:907): "The finite scope and the structural conditions A2–A6 that define Level D ... finiteness and A2–A6 are conditions for membership in the finite OI class, the finite subclass of OI's *specific* universality class" — Minor internal inconsistency: the first clause has the finite scope 'define' Level D, while the second makes the finite class a subclass of the Level D class. The wording is scope wording, so it is not a premise; it should be aligned with whatever fixes D050.
- **D049, D134, D135** (papers/Structure.md:86; book/ch03-structural-realism.md:34; FULL:897): "relates some observationally equivalent substrata *within OI's structural class* — finite substrata satisfying A2-A6" — With Theorem 24(iii) admitting factors of any cardinality (D363), G_sub can map a finite substratum outside the finite class. 'some' keeps the sentence true, but it reads as if G_sub acts within finite substrata.
- **D020** (papers/Substratum.md:129): "derived from E1–E3 and A2 together with **M1-T**" — A1 is removed from the premises of C1/C4 without a replacement scope. Checked against Main:62: the readback lemma and the §3.4 equivalence use only Lemma 1's finiteness, and the hidden space is constructed, not assumed. So the independence is supported by Main's own stated dependency analysis, not merely by 'no use found'. POSITIVE.
- **D041, D164, D165, D403, D420-D442** (papers/GR.md:58; book/ch07-gravity.md:42; papers/SM.md:1394 etc.): "Under the hidden-sector condition **H-count** — that the total system is finite and ..." — Finiteness of the total system is folded into the named hypothesis H-count, so the horizon calibration and the 1/4 are conditional on it. This is the correct status (dependence established -> conditional), and the propagation of 'the further conditions of [GR §8.5(b)]' is consistent. One wording issue: ch07:42 'Under H-count the total system is finite' reads declaratively; it is acceptable only because H-count is a named hypothesis.
- **D402, D413, D417, D418, D419, D427** (papers/SM.md:1394-1406; papers/Juno.md:243-244): "it is not established whether the entries require finiteness of the substratum" — Correct application of the rule 'no dependence found -> independence not established'; 'hold for every bijection' is withdrawn rather than retained. POSITIVE. (D412 in the same paragraph contradicts it; see DEFECT 2.)
- **D312, D313, D349, D350** (book/ch01-observation.md:40; FULL:373): "On a finite representative, or under A2 (Chapter 2 §2.4), $\varphi$ is a bijection on $S$." — The papers name the bijectivity posit for a carrier of unspecified cardinality as (REV), Main ledger item (iii) (D250, D374); the book names A2. Both are bijectivity posits, so this is not a finiteness issue, but the mirror uses a different identifier.
- **(none)** (papers/Introduction.md:34): "The results about hidden worlds in sections 3 and 4 are proved for *finite models*, called *substrata*." — No record touches Introduction.md. The paragraph is scoped ('Finiteness of the whole is an assumption of these models'), but 'called substrata' identifies substrata with finite models, against the cardinality-neutral configuration-space sentence added to Main, Substratum and the book.

## Summary

Most of the 332 records are correct: they replace the posit identifier with a finite-substratum or finite-representative scope, carry the (NR)/(IP)/(IL) alternatives with their qualifications, scope Theorem 24(i) to a finite C_H, and replace 'hold for every bijection' with 'independence not established'.
Three records reinstate the retired posit in other wording: D231 'every substratum OI admits has only finitely many states', D412 'the total system cannot exceed a fixed size' and D148/D149 'the bound on the number of configurations that every candidate substratum must respect'. D231 also promotes a finite-only result to 'every substratum'. Three records state finiteness as a framework or membership condition rather than a class scope: D050, D070 (which also contradicts Theorem 24(iii) as executed) and D243. D202/D203 presents the conditional availability of a finite representative as unconditional.
Separately, four universal finiteness-premise sentences in the executed text (Main:26, GR:30, Structure:56, ch19:64 and its FULL mirror) are not produced by any record. They are either a propagation gap in the edit list or unrecorded changes to X-prime, and the boundaries of this review do not let me tell which.
The verdict is **FAIL**.
