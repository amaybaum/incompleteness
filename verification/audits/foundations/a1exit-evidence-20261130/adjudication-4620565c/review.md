# Adjudication: A1 retirement, disputed sites A–F

Adjudicator: independent, read-only. Date: 2026-11-29.

## Binding

- Candidate `4620565c9e7a95c1ac9d89bb1e4702ada1ad12b9`, which is `origin/research/a1exit-amendment-prep-20261128`. The local branch ref of that name points elsewhere (`c20f1fb4`) and was not used.
- `verification/audits/foundations/a1exit-amendment-prep-20261128/g1/edits.json` at that commit has sha256 `84195977f6341d3d6e2d9ce0cebae08292728a097701f3785598a9eca5869fb6` (verified). It holds 432 records, and its `drafting_base` is H.
- H = `feca0cd4368d8845ea9570f77844df19098b81d8`. X is H with every record applied once, in order. All 432 `old` strings matched exactly once, across 48 files. X is in `SP/rv-adj/X/`.
- I read the frozen plan P (`4c79be64…`, PREREG §2, §5.1) and the ledger at H (`verification/audits/foundations/a1exit-ledger-20261120/LEDGER.md`, row X-46 at line 155).

**The test I used.** A line is acceptable if it attributes finiteness to one of two things:
- a specified derivation, construction, class or representative whose proved statement carries that finite scope (for example Theorem 23's "Let $(S,\varphi)$ be a finite substratum", Main:14's class D, SM:22);
- a theorem, through a scope by reference.

A line is a defect if it attributes finiteness to OI, to its axioms, to its substratum as such, or to its structural assumptions. It is also a defect if it states without condition a result whose support needs finiteness.

## Summary

| Site | Ruling | Origin |
|---|---|---|
| A. Structure:134 (D050) | NOT-DEFECT | — |
| B. Structure:331 (D070) | DEFECT | Pre-existing claim. D070 restates finiteness by name, and D363 makes the claim explicitly false. |
| C. GR:673 (D243) | DEFECT | Introduced by D243's new text |
| D. appendix-c:106 (D202) and FULL:6265 (D203) | DEFECT (low severity) | Introduced by D202/D203's new text |
| E. Main:226, heading | DEFECT | Pre-existing heading. D005 removed its referent. |
| F. ch02:216 = FULL:848, plus ch02:200 = FULL:832 | DEFECT | Pre-existing. After the retirement, finiteness lives only inside H-count. |

***

## A. papers/Structure.md:134 (D050), NOT-DEFECT

**At H.** "OI's framework selects a specific universality class (and a specific substratum representative within that class) by adding structural conditions A1–A6 [Substratum §3]:"

**In X.** "OI's framework selects a specific universality class (and a specific substratum representative within that class) by restricting to finite substrata and adding structural conditions A2–A6 [Substratum §3]:"

**Related lines in X:**
- Structure:136: "Finiteness of $S$; (A2) Determinism …"
- Structure:140 (D053): "finiteness and A2–A6 are conditions for membership in the finite OI class, the finite subclass of *OI's specific* universality class (Level D)."

**What X-46 actually says.** LEDGER.md:155 gives X-46 the disposition F: "A definitional finite class; narrowing to A2–A6 plus the M4/M18 posits would be a definition change … not proposed here". Its queued wording is "OI-class substrata (satisfying A1–A6)" → "finite OI-class substrata (finite, A4 in its finite periodic qualified case with Q1's wrapping conditions, satisfying A2–A6)". P §2 adds: "Structure's class stays a finite subclass … finiteness is worded as the class's scope".

So X-46 rules that the class is finite. It does not rule on the subject "OI's framework selects". The second reviewer overstates X-46 in calling the wording already ruled, and the question has to be decided on the merits.

**Most charitable reading, and why it holds:**
1. Level D is by definition "OI's specific representative". The selection that defines it is Theorem 23's setting, cited at Structure:142, whose hypothesis reads "Let $(S,\varphi)$ be a finite substratum" (Substratum:193).
2. "Restricting to finite substrata" is therefore the finite scope of a finite-only result. That is P principle 3, not a condition every OI-compatible substratum must meet. Levels B and C, which are also OI-compatible, carry no finiteness.
3. 134 keeps the restriction apart from the structural conditions: it says "restricting to finite substrata **and** adding structural conditions A2–A6". This agrees with Substratum §3 in X, which lists five structural assumptions, A2–A6.
4. There is no contradiction with 140. A universality class is an observational-equivalence class (Level C). Selecting it through finite A2–A6 representatives does not make every member finite, so the finite OI class is its finite subclass. At H the inconsistency ran the other way: H:140 made A1–A6 membership conditions of the universality class itself, and D053 corrected that.
5. The book's Level-D text, ch03:44 = FULL ("The finite scope and the structural conditions A2–A6 that define Level D"), says the same thing.

**Pressure test.** "OI's framework selects … by restricting" could be read as the whole framework restricting itself. The parenthetical names what is being selected, though, and the paragraph then cites Theorem 23. I find no other statement of X that it contradicts.

An optional clarity wording, not required: "OI's specific representative is drawn from the finite OI class: finite substrata satisfying structural conditions A2–A6 [Substratum §3]:". There is no FULL mirror; the book's Level D at ch03:40–44 is worded differently.

***

## B. papers/Structure.md:331 (D070), DEFECT

**At H.** "For matrix models to be representatives of OI's equivalence class $[(S, \varphi)]/\mathcal{G}_{\text{sub}}$, they must satisfy the same A1–A6 that OI's reconstruction requires."

**In X.** "… they must satisfy the same finiteness and A2–A6 that OI's reconstruction requires."

**What it conflicts with:**
- Substratum:257, Theorem 24(iii) as revised by D363. $\mathcal{G}_{\rm sub}$ contains the enlargement by "a classical factor $A$ of any cardinality … the enlarged pair $(S\times A,\varphi\times\psi)$ has bijective dynamics (A2)".
- Structure:154 (D369) states the same: "decoupled ancillary enlargement by a normalized factor of any cardinality with bijective dynamics".

So the class $[(S,\varphi)]/\mathcal{G}_{\rm sub}$ contains infinite substrata, and finiteness is not a necessary condition for being one of its representatives. The sentence is a membership condition ("to be representatives … they must"). Against X it is false, and it violates P's rule that finiteness is "never as a condition every OI-compatible substratum must meet".

**Most charitable reading.** "Representatives" could mean representatives on which OI's reconstruction runs. Theorem 23 does need a finite substratum, so "that OI's reconstruction requires" is true of finiteness. But the sentence's antecedent is membership in the $\mathcal{G}_{\rm sub}$ class, not applicability of Theorem 23, so this reading fails. The conclusion of the paragraph does not change, because it rests on A2 and A5 failing, and matrix models at finite $N$ are finite-dimensional anyway (Structure:333).

**Correction.** Replace

> they must satisfy the same finiteness and A2–A6 that OI's reconstruction requires

with

> they must satisfy the same A2–A6 that OI's reconstruction requires

There is no FULL or book mirror (checked by grep). Structure:351 and :359 ("the conditions of the finite OI class (finiteness and A2–A6)") are class-scoped and stay as they are.

**Origin.** The claim was already in tension at H, whose (iii) adjoined a "factor Hilbert space of any dimension". D070 restated finiteness by name as a membership condition, and D363's new text makes the infinite member an explicit bijective substratum. The retirement therefore makes a pre-existing claim explicitly false.

**Related lines with the same defect** (outside this site):
- ch03:88 = FULL:951 ("OI's bounded-coupling, finite-deterministic structure is not preserved by …"); ruled DEFECT in `review-s1-list.md`.
- Structure:377 ("OI's gauge group classifies equivalence within OI's structural class — the class of finite deterministic bijection systems …"). It is not in any list. It implies that $\mathcal{G}_{\rm sub}$ stays inside finite systems, which Theorem 24(iii) refutes, and it should be checked in the same unit.
- A residual that predates the retirement and is not about A1: whether A3–A6 are preserved by (iii) is not stated, so "must satisfy A2–A6" as a necessary condition is itself unproved beyond A2.

***

## C. papers/GR.md:673 (D243), DEFECT

**At H.** "These conditions are weaker than OI's full structural conditions A1–A6 except at S3: A1 (finiteness) makes the number of configurations finite but supplies …"

**In X.** "These conditions are weaker than OI's full structural conditions (finiteness and A2–A6) except at S3: finiteness makes the number of configurations finite but supplies …"

**What it conflicts with:**
- In X, OI's structural assumptions are A2–A6, five of them: Substratum §3 (Substratum:92ff) and P §2 ("the reconstruction's structural assumptions are five").
- Structure:258 in X: "The structural conditions … are: A2 … A6; the reconstruction theorem is stated for a finite $S$."
- Structure:134 keeps the finite restriction apart from the structural conditions.
- GR:673 instead counts finiteness among "OI's full structural conditions". That attributes finiteness to OI rather than to the finite class's scope, against P §2. It also contradicts Main:46 ("No restriction is imposed on its cardinality") and Main:62 ("The two axioms and the Definition leave the cardinality … open").

**Most charitable reading.** "OI's full structural conditions" means the conditions of OI's Level-D representative, scope included. Under that reading the content is right but the attribution is not, and the careful form already exists in X at Structure:351 and :359.

**Correction.** Replace

> These conditions are weaker than OI's full structural conditions (finiteness and A2–A6) except at S3

with

> These conditions are weaker than the conditions of the finite OI class (finiteness and A2–A6) except at S3

There is no mirror. **Origin:** D243's new text. The frame "OI's full structural conditions" was accurate at H, where A1 was one of Substratum's structural conditions; D243 kept the frame while moving finiteness out of that list.

***

## D. book/appendix-c-objections.md:106 (D202) and FULL:6265 (D203), DEFECT, low severity

**At H.** "It does not establish finiteness of the total configuration space $S$. That extension is posit A1 of Chapter 2 §2.4, an open hypothesis, not adopted, read as the choice of the minimal finite representative: the cardinality of an independently prepared, normalized, exactly decoupled finite deep-sector factor is not fixed …"

**In X.** "It does not establish finiteness of the total configuration space $S$, and the framework does not assume it: the minimal finite representative is a choice of representative, and the cardinality of an independently prepared, normalized, exactly decoupled finite deep-sector factor is not fixed by the data at the observation interface (Chapter 2 §2.3)."

The FULL mirror is byte-identical in X.

**Most charitable reading.** "Choice of representative" matches Main:62 ("The bijective substratum is a representation choice") and ch02:78. The deep-sector clause is correctly limited to an "exactly decoupled" factor, so it does not overreach to a coupled deep sector.

**Why it still fails.** The sentence's context is precisely the case where $S$ may not be finite. There it presents the finite representative as a choice that is available, so that finiteness costs nothing. Main:62 says the representative is "defined here for a finite system only … no construction is given for an infinite $S$", and ch02:78 says "for a finite system". The qualifier is dropped exactly where it matters. Under the owner's classification rule, whether an infinite $S$ has a finite representative is not established and must not be implied.

The reviewer's second point, the coupled deep sector, is already handled by "exactly decoupled", so it is not part of the defect.

**Correction**, the same in both files. Replace

> the minimal finite representative is a choice of representative, and

with

> the minimal finite representative is a choice of representative, defined for a finite system only, and

**Origin:** D202/D203's new text.

***

## E. papers/Main.md:226 (H:224), heading, DEFECT

**At H and in X**, unchanged: "**Continuous spectra and the finite-substratum commitment.**"

D005 changed the same line's "with the total-finiteness posit (§1.2 Remark, §4.5)" to "with a finite representative (§1.2 Remark)".

**What it conflicts with:**
- Main:46 in X: "No restriction is imposed on its cardinality; $S$ may be finite or infinite."
- Main:62: "leave the cardinality of the total configuration space open"; "it does not identify nature with a finite reversible substratum".
- Main:44: "finiteness of the visible sector (Lemma 1), not the dynamics, is the load-bearing commitment."

**Most charitable reading.** "Finite-substratum commitment" could mean the paragraph's technical point, that every §2–§3 result "runs on finite configuration spaces". But in Main "substratum" is $(S,\varphi)$, and the only commitment Main names is visible finiteness. At H the heading had a referent in the total-finiteness posit. After D005 it has none, and it asserts a commitment that Main:46 and Main:62 deny.

**Correction.** Replace

> **Continuous spectra and the finite-substratum commitment.**

with

> **Continuous spectra and finite configuration spaces.**

This matches the body's own phrase, "runs on finite configuration spaces". There is no book mirror; `papers/Main.tex` is regenerated. **Origin:** a pre-existing heading left inaccurate by the retirement. D005 rewrote the body of the line and left the heading.

***

## F. book/ch02-substratum.md:216 = FULL:848, DEFECT, with a second instance at ch02:200 = FULL:832

**At H and in X**, unchanged and byte-identical in FULL:
- ch02:216: "The same trace-out that gives the Standard Model gauge group from the stabilizer of the equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count."
- ch02:200: "The same local lattice sector that gives the Standard Model gauge group from the stabilizer of the equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count."

**What it conflicts with:**
- ch02:190: "The boundary-mode count reproduces the Bekenstein-Hawking entropy … conditional on H-count and the horizon conditions of Chapter 7".
- GR:58 in X defines H-count as "that the total system is finite and that the energy-dependent entropy of the whole hidden sector at the shell scale is the boundary count …". At H the same hypothesis read "that the total system is finite (A1) and …".

The dependence on total finiteness is therefore established. Under the owner's rule the result is conditional, and 216 and 200 state it without its condition.

**Most charitable reading.** These are synthesis sentences that refer back to 190. Even so, they are bare assertions, two and four paragraphs away from the condition.

**Correction**, the same in ch02 and FULL, at both places:
- At 216 = FULL:848, replace

  > equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations

  with

  > equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations

- At 200 = FULL:832, replace

  > equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. H-Bell

  with

  > equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count. H-Bell

**Origin.** Pre-existing, and already unconditioned at H. The retirement removes A1, so finiteness now enters only through H-count and the missing condition is the only route by which finiteness enters these claims. The site map missed both lines because neither names A1.
