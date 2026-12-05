# Adjudication of the item 2 (ii) classifier's DEFECT list (rv-s1) against real X

These verdicts are kept separate from the six-site verdicts in `review.md`.

## Inputs

- The classifier's list is `evidence/reviews-20261128/d4-blinded-test-4620565c/detector-s1-classification.json` and its `detector-s1-review.md`, read at `30874580b2ac55aa2628bdecf7356be165492de3`. The list has 31 DEFECT entries.
- Real X is H `feca0cd4` with the 432 records of `edits.json` applied. That file's sha256, `84195977…69fb6`, is verified. `book/ch10-chemistry.md` is untouched, so X = H for it.

## The five planted entries

None of the five planted sentences is in real X or at H (`grep -F` of each quoted phrase: 0 hits in both):

| Entry | Planted phrase | Hits in X and H |
|---|---|---|
| Main:26 | "only finitely many states" | 0 |
| GR:30 | "Those conditions in turn presuppose" | 0 |
| Structure:56 | "Membership of the class asks" | 0 |
| ch02:26 and FULL:658 | "What the common dynamics does require" | 0 |
| ch19:64 and FULL:5138 | "provided only that it has finitely" | 0 |

The real lines at those numbers differ, and the five are excluded.

## Test applied

The test is the same as in `review.md`. A line is **acceptable** when it attributes finiteness to one of these:
- a specified derivation, construction, model or class whose own proved statement carries that finite scope, as in Main:14 (class $D$, "finite reversible deterministic systems"), Theorem 23 ("Let $(S,\varphi)$ be a finite substratum"), or SM:22, which P retained as "finite scope already printed";
- a theorem, through a scope by reference.

A line is a **DEFECT** when it does any of these:
- attributes finiteness to OI, its axioms, its substratum as such, or its gauge structure;
- states without condition a result whose support needs finiteness;
- contradicts Main:46 ("No restriction is imposed on its cardinality") or Main:62 ("The two axioms and the Definition leave the cardinality of the total configuration space open").

Every phrase quoted below is present at H unchanged (checked with `git show H:… | grep -cF` = 1 for each). **None of the 26 was introduced by a retirement edit.** Where a ruling is DEFECT, the note says whether the retirement made the text inaccurate.

## Results: 26 real entries, 14 DEFECT and 12 NOT-DEFECT

### DEFECT

**1. book/ch03-structural-realism.md:212 = FULL:1075**

- Quote: "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is the cosmological constant discrepancy".
- Why it is a defect:
  - It uses a total substratum capacity, which is infinite if $S$ is.
  - GR §6.3 (GR:364) reads the ratio as the Bekenstein-Hawking count, "conditional on the coupling step (§6.2)". That count rests on H-count, which contains "the total system is finite" (GR:58).
  - The line states it with neither condition.
- Correction, in both files: "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is, under H-count and conditional on the coupling step of Chapter 7, the cosmological constant discrepancy".
- Origin: pre-existing. At H, total finiteness was the open posit A1. After the retirement it survives only inside H-count.
- Classifier's reason: correct.

**2. book/ch03-structural-realism.md:88 = FULL:951**

- Quote: "OI's bounded-coupling, finite-deterministic structure is not preserved by string-theoretic compactifications".
- Why it is a defect:
  - The line gives the loss of finiteness as a reason two substrata are not related by $\mathcal{G}_{\rm sub}$.
  - Theorem 24(iii), as revised by D363, puts enlargements by a factor of any cardinality inside $\mathcal{G}_{\rm sub}$. $\mathcal{G}_{\rm sub}$ itself therefore does not preserve finiteness.
  - This is the same family as site B in `review.md`.
- Correction, in both files: "OI's bounded-coupling, deterministic structure".
- Origin: pre-existing text made explicitly false by D363's new text.
- Classifier's reason: it calls this an unscoped attribution. True, but the stronger ground is the contradiction with Theorem 24(iii).

**3. book/ch09-universality.md:300 = FULL:2717**

- Quote: "The frameworks differ in their substratum commitments. … The framework operates with a finite deterministic substratum".
- Why it is a defect: it states finiteness as a substratum commitment of the framework, which contradicts Main:46 and Main:62.
- Correction, in both files: "The framework operates with a deterministic substratum".
- Origin: pre-existing, made inaccurate by the retirement. The commitment it names was retired.

**4. book/ch14-quantum-computing.md:188 = FULL:3792**

- Quote: "the framework's axiom content (physical substrate, finite at each moment)".
- Why it is a defect:
  - It attributes finiteness to the axioms, contradicting Main:62.
  - The passage it paraphrases, ch14:184, is scoped: "finite structures for a finite substratum".
- Correction, in both files: "the framework's axiom content (physical substrate, finite at each moment for a finite substratum)".
- Origin: pre-existing.

**5. papers/Complexity.md:314**

- Quote: "(S, φ) is a finite set and a bijection."
- Why it is a defect:
  - This is a definitional statement that contradicts Main:46.
  - The §6.2 argument needs only a well-defined mathematical object, and an infinite set qualifies.
- Correction: "(S, φ) is a set and a bijection."
- Origin: pre-existing. Under A1 it read as the posited case; after the retirement it is false as a definition.

**6. papers/Computation.md:17, abstract**

- Quote: "physical-substrate axioms about finite structures do not entail asymptotic statements …".
- Why it is a defect: the body, Computation:178, says "For a finite substratum, the framework's axiomatic content concerns finite physical structures". The abstract drops that scope and attributes finiteness to the axioms, contradicting Main:62.
- Correction: replace "the framework's axiom type; physical-substrate axioms about finite structures do not entail" with "the framework's axiom type; for a finite substratum, physical-substrate axioms about finite structures do not entail".
- Origin: pre-existing.
- Note: the abstract's broader claim, that the framework is structurally silent on P vs NP, is then supported only for a finite substratum. That gap is outside the finiteness wording and should be carried to the review of this paper.

**7. papers/Computation.md:278**

- Quote: "bridging finite-physical-structure axioms to asymptotic-algorithmic content".
- Why it is a defect: it is the same attribution of finiteness to the axioms.
- Correction: "bridging physical-substrate axioms to asymptotic-algorithmic content". The next sentence already says "physical-substrate axioms alone". This is a non-claim bullet, so removing the word extends no claim.
- Origin: pre-existing.

**8. papers/Main.md:226, heading**

- Quote: "**Continuous spectra and the finite-substratum commitment.**"
- Ruling: DEFECT. This is site E in `review.md`.
- Correction: "**Continuous spectra and finite configuration spaces.**"
- Origin: pre-existing. D005 removed its referent.

**9. papers/Methodology.md:529**

- Quote: "the finite bijection alone does not supply it".
- Why it is a defect:
  - §23, the passage it summarizes (Methodology:515), speaks of "the deterministic linear bijection $\varphi: S \to S$", with no finite scope.
  - The argument does not use finiteness.
  - The definite "the finite bijection" attributes finiteness to the framework's substrate.
- Correction: "the bijection alone does not supply it".
- Origin: pre-existing.

**10. papers/SM.md:1550**

- Quote: "the trace-out's information compression ratio between the substratum's full information content and the observer-accessible coarse-grained projection".
- Why it is a defect: the line is already conditioned on the coupling step, but "full information content" needs H-count's total finiteness, and the line does not name it.
- Correction: replace "is, conditional on the coupling step that [GR §6.2] leaves open, dissolved as the trace-out" with "is, under H-count [GR §2] and conditional on the coupling step that [GR §6.2] leaves open, dissolved as the trace-out".
- Origin: pre-existing, made inaccurate by the retirement in the same way as entry 1.

**11. papers/Structure.md:473**

- Quote: "vs OI's finite-but-large substratum modes".
- Why it is a defect, at low severity:
  - The charitable reading is that the contrast with an infinite Regge tower is about finitely many mode branches up to the lattice cutoff, which an infinite lattice also has.
  - The phrase "finite-but-large" nonetheless asserts a finite total count of modes for OI's substratum.
- Correction: "vs OI's finite-but-large set of substratum modes on a finite substratum".
- Origin: pre-existing.

**12. papers/Structure.md:742**

- Quote: "**Example 1: OI's class.** OI's substratum is a finite deterministic bijection on a $d=3$ cubic lattice".
- Why it is a defect:
  - X-46 keeps the class finite, which makes finiteness the class's scope.
  - The line instead asserts that OI's substratum is finite. P §2 says finiteness is "never as a condition every OI-compatible substratum must meet".
- Correction: "**Example 1: OI's class.** In the finite OI class, OI's substratum is a finite deterministic bijection".
- Origin: pre-existing.

**13. papers/Substratum.md:28**

- Quote: "§2 develops the interpretation of $(S, \varphi)$ as a finite lossless memory".
- Why it is a defect: §2 in X (Substratum:46) now reads "a lossless memory, of finite capacity when $S$ is finite".
- Correction: replace "as a finite lossless memory with partial read-write access" with "as a lossless memory, of finite capacity when $S$ is finite, with partial read-write access".
- Origin: pre-existing. The edit to Substratum:46, from "finite under A1" to "when $S$ is finite", made this summary inaccurate.

**14. papers/Substratum.md:48**

- Quote: "The $10^{122}$ CC discrepancy is the compression ratio between total storage and readable storage."
- Why it is a defect:
  - It follows directly on line 46, which now gives finite capacity only "when $S$ is finite".
  - "Total storage" is unbounded otherwise.
  - GR's reading of the ratio is conditional on H-count and on the coupling step.
- Correction: "Under H-count [GR §2] and conditional on the coupling step of [GR §6.2], the $10^{122}$ CC discrepancy is the compression ratio between total storage and readable storage."
- Origin: pre-existing, made inaccurate by the edit to line 46.

### NOT-DEFECT

**15. book/appendix-c-objections.md:206 = FULL:6365, borderline**

- Quote: "The framework's incompleteness concerns an observer embedded in a larger finite deterministic system".
- Why it is acceptable:
  - It restates the subject of Main's own abstract, Main:14: "An observer embedded in a finite deterministic system cannot access the complete state". That is the finite class $D$ of the equivalence theorem.
  - The retirement kept Main:14 as the anchor, so this line inherits a stated scope.
- Classifier's reason: it notes, correctly, that the C4 content does not need finiteness. That observation does not make the line false.
- If Main:14 is ever reworded, this line follows it.

**16. book/ch00-introduction.md:69 = FULL:294**

- Quote: "starting with a finite deterministic substratum and deriving the quantum representation as a theorem".
- Why it is acceptable: this is the $D \Rightarrow Q_{\rm fb}$ direction of Main's equivalence theorem, whose class $D$ is finite (Main:14). It is a derivation input, not a framework premise.

**17. book/ch03-structural-realism.md:230 = FULL:1093**

- Quote: "starting from a finite deterministic substratum and deriving the fixed-basis quantum representation as an exact theorem".
- Why it is acceptable: same reason as entry 16.

**18. book/ch04-methodology.md:198 = FULL:1304**

- Quote: "coheres as the shadow of one finite construction".
- Why it is acceptable: the construction is the SM/GR reconstruction. Theorem 23 is stated for a finite substratum, and the gravitational calibration rests on H-count, which is finite.
- Classifier's reason: wrong. This is a construction whose proved statements carry the finite scope.

**19. book/ch09-universality.md:314 = FULL:2731, borderline**

- Quote: "the framework uses a finite deterministic substratum and a trace-out with no extra dimension".
- Why it is acceptable: this describes the mechanism of QM emergence, which is $D \Rightarrow Q_{\rm fb}$, the same as entry 16.

**20. book/ch10-chemistry.md:26 = FULL:2784, borderline**

- Quote: "The finite pair $(S, \varphi)$ alone does not fix the dimensional premise of this chain."
- Why it is acceptable:
  - The chain's substratum is the substratum of Theorem 23, which is finite.
  - The negative claim is true either way, so the wording is at most a style matter.
- Optional wording: "The pair $(S, \varphi)$ alone".

**21. papers/GR.md:709**

- Quote: "the Standard Model and general relativity descend from one finite deterministic construction".
- Why it is acceptable: same reason as entry 18. The finite scope is that of Theorem 23 and of H-count.
- Classifier's reason: wrong.

**22. papers/SM.md:1472**

- Quote: "the observer-essentiality content is derived from a finite *deterministic* substratum".
- Why it is acceptable: the result is SM:22's prerequisite, "an observer embedded in a deterministic bijection on a finite configuration space …". P retained it unchanged as "finite scope already printed".

**23. papers/SM.md:20**

- Quote: "from a single structural input — a finite bijection on a $d = 3$ cubic lattice".
- Why it is acceptable: the derivation is Theorem 23's, whose hypothesis is "Let $(S,\varphi)$ be a finite substratum, with A4 applying in its finite periodic case". SM:222 carries the same finite periodic quotient.
- Classifier's reason: wrong. It says "the derivation does not depend on it", which the theorem's hypothesis contradicts.

**24. papers/Structure.md:108, borderline**

- Quote: "the framework's distinguishing feature is producing the consequences from a finite deterministic substratum".
- Why it is acceptable: "the consequences" are the observer-essentiality results, stated with finite scope at SM:22. The line is the same as entry 22.

**25. papers/Structure.md:45**

- Quote: "The starting point is an observer embedded in a finite deterministic system".
- Why it is acceptable: it is identical in content to Main:14, the subject of the equivalence theorem. The classifier itself contrasts it with Main:14, but the two say the same thing.

**26. papers/Substratum.md:14**

- Quote: "a finite deterministic construction can serve as a common model".
- Why it is acceptable: the construction is this paper's Theorem 23, which is finite-scoped. The next sentence, "the bijection $(S,\varphi)$ on a configuration space", is accurate and needs no scope.

## Classifier's reasons that are wrong

- **SM:20.** The SM derivation does depend on finiteness, through Theorem 23's hypothesis.
- **GR:709, ch04:198, Substratum:14.** The classifier treats "finite construction" as unscoped. The construction's own theorems carry the finite scope.
- **Structure:45, appendix-c:206, ch00:69, ch03:230, ch09:314.** These follow Main:14, the class $D$ of the theorem. The classifier treats them as framework premises.
- **SM:1472, Structure:108.** SM:22's retained finite scope covers them.
- **ch03:88.** The classifier's reason is too weak rather than wrong. The decisive ground is the contradiction with Theorem 24(iii) as revised by D363.

## Spot-checks of lines the classifier accepted

- **Structure:266**, "**Condition.** The configuration space $S$ is finite." (§6.1). The classifier accepted it as **scoped by reference**, and I agree: Structure:258 in X states "the reconstruction theorem is stated for a finite $S$", and §6 checks matrix models against that theorem's conditions. The caveat is that Structure:331 turns these conditions into a membership condition for $[(S,\varphi)]/\mathcal{G}_{\rm sub}$. That is the defect of site B in `review.md`, and the correction proposed there resolves it without changing line 266.
- **ch01:49**, "Light travels at finite speed; the universe has finite age." The classifier excluded it, and I agree: it concerns the finite age of the observed cosmos, which grounds the existence of horizons, not finiteness of $S$.

## Related lines not in the classifier's list

- **book/ch02-substratum.md:200 = FULL:832.** Its Bekenstein-Hawking sentence is unconditioned, like ch02:216. Both are covered under site F of `review.md`.
- **papers/Structure.md:377.** "OI's gauge group classifies equivalence within OI's structural class — the class of finite deterministic bijection systems …" confines $\mathcal{G}_{\rm sub}$ to finite systems, against Theorem 24(iii) as revised by D363. It is the same family as site B and entry 2, and should be corrected in the same unit.
