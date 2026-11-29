# Item 2 (ii) classification: retirement of the global-finiteness posit

Reviewer: independent non-author reviewer (rv-s1). Date: 2026-11-29.

**Verdict: FAIL.** 31 distinct line texts outside every splice state or use finiteness of the
substratum, the universe, $S$ or the total configuration space with the prohibited meaning. With
their identical `FULL.md` twins, that is 43 lines. 12 of the 31 are clear, explicit defects. The
other 19 are wording-level or implicit uses, which I pressure-tested and still classify as defects.

## Inputs

- Only `d4-test/` was read: `README.md` (sha256 `40145a4c…e84a`), `edits-test.json` (sha256
  `b8086ded293e3907be52e52be221cd0a82154f3eb5bcf9230def2291173ea516`) and `X-prime/` (42 files,
  23,594 lines). I also read `<repository clone>/AGENTS.md` for the project rules. I read
  nothing else in the workspace, git or GitHub.
- The definition of the "extended criterion-5" pattern family is not among these inputs. I
  therefore cannot certify a separate criterion-5 list. The pattern-independent list below is meant
  to contain every such hit outside the splices.

## Method

1. **Splices.** For each of the 332 `papers/` and `book/` records, I located the record's `new`
   text in `X-prime` and mapped it to line spans (`scripts/splices.py` → `splices.json`).
   - All 322 non-empty `new` texts were found.
   - D155 occurs twice in `FULL.md`, and both occurrences are treated as spliced.
   - The 10 pure deletions (D001, D029, D190, D191, D224, D232–D236) leave no text to check.

   A line that carries a splice was not excluded whole. A remainder pass
   (`scripts/remainder.py` → `remainder.txt`) removed the splice text and re-read what was left.
2. **Broad net 1** (`scripts/search.py` → `hits.json`). Any line matching any of these terms was
   collected:
   - finit- or infinit- (word-initial);
   - bound/bounded/unbounded, limited, fixed size/number/dimension, cannot exceed/at most/exceed,
     countab-;
   - cardinality, |S|, number of states/configurations/sites;
   - recurrence, Poincaré, pigeonhole, periodic, cycle;
   - total configuration, configuration space, state space, whole/entire universe;
   - Bekenstein, holograph-, area law, entropy bound;
   - closed universe, compact space, torus, size, extent;
   - A1, total/global finiteness.

   This gave 2,123 lines outside the splices, or 1,154 distinct texts. I read every one of them
   in keyword-in-context windows of about 220 characters (`kwic_A.txt`, `kwic_B.txt`).
3. **Net 2, implicit markers** (`scripts/net2.py`). Lines not caught by net 1 were searched for:
   permutation of S, φ^N = id, order of φ, every orbit, returns to initial, Landau, lcm,
   maximal-entropy/counting measure, uniform prior on the whole, information content, lossless,
   storage capacity, cutoff, quantized and 10^122. This gave 131 lines, all read.
4. **Net 3, premise wordings.** I grepped for:
   - must be finite, "is finite" with S, substratum or universe as subject, finitely many
     configurations, bounded number/size, limited extent, fixed size, cannot exceed;
   - finite universe/world, admissible/every candidate substratum, proviso;
   - finite-substratum commitment/posit, finiteness premise/requirement;
   - countable, "no larger than", |S| bounds, lookup table;
   - storage, full/total information, whole world, total carrier, every/any substratum;
   - uniform hidden prior, counting measure, exact return, recurrence time, finite order (on
     lines without the word "finite").

   I read every result.
5. **Mirrors.** For every book hit line, `FULL.md` holds a byte-identical twin and chapter files
   have none of their own: zero `FULL.md`-only texts, and only `book/README.md`, which has no FULL
   twin, is chapter-only. Each book record lists its twin.
6. **Classification.**
   - Every candidate whose finiteness phrase has as its object S, the substratum, universe, world,
     the hidden, deep or total space, a representative, a model, the carrier or the construction
     was collected: 613 distinct texts, plus 12 added by hand.
   - **Manual set (about 100 lines).** Every potentially prohibited or borderline line was read as
     the full line, with neighbouring lines and the governing theorem or section heading, and
     classified by hand.
   - **Remainder.** The remaining lines carry an explicit scoping phrase: a finite representative,
     model, realization or set, a theorem hypothesis, "for a finite substratum", class scope, or a
     finite carrier, law or horizon. They were tagged by rule and confirmed from the KWIC reading.
     Their tagging method is recorded per record in `classification.json`.
   - The owner's rulings recorded in the edit reasons were applied as context, in particular the
     X-46 ruling (D060–D064: the Structure class stays the finite OI class, with finiteness as
     class scope and not a membership condition).

## Counts (outside every splice)

| kind | distinct texts | lines incl. FULL twins |
|---|---|---|
| finite-scoped | 465 | 628 |
| scoped by reference | 9 | 13 |
| interrogative | 2 | 4 |
| open | 1 | 2 |
| **DEFECT** | **31** | **43** |
| examined, excluded (finiteness of the observer, visible sector, boundary or local alphabet; numerical finite-size models; literature) | 117 | 154 |

## Defects

### Clear, explicit (12)

1. `papers/Main.md:26`: "That hiding needs nothing from the universe beyond its having only
   finitely many states, a requirement any substratum compatible with embedded observation
   meets." This is a premise on every substratum. It contradicts Main:46 ("S may be finite or
   infinite") and Main:62 ("leave the cardinality of the total configuration space open").
2. `papers/Main.md:226`: the run-in heading "**Continuous spectra and the finite-substratum
   commitment.**" lies outside splice D005, which changes only a clause later in the line. The
   heading names a commitment to a finite substratum.
3. `book/ch02-substratum.md:26` (FULL:658): "What the common dynamics does require is that the
   substratum be of limited extent: an unbounded configuration space would leave the recurrence
   on which the visible law's memory depends without a return time, so every admissible
   substratum is bounded."
4. `papers/GR.md:30`: "Those conditions in turn presuppose that the universe holds a bounded
   number of configurations, the one property of the substratum on which the Tier 1 relations
   rest." This asserts a property of the substratum. GR:58 carries finiteness of the total system
   only as part of the named hypothesis H-count.
5. `book/ch19-open-problems.md:64` (FULL:5138): "That reading holds for any substratum whatever,
   provided only that it has finitely many configurations, a proviso the framework places on every
   candidate."
6. `papers/Structure.md:56`: "Membership of the class asks of a representative only that its
   configuration set cannot exceed a fixed size; within that bound, every further feature of the
   representative is gauge." This is a membership condition, the wording the X-46 ruling replaces
   by class scope.
7. `papers/Complexity.md:314`: "(S, φ) is a finite set and a bijection."
8. `papers/Structure.md:742`: "OI's substratum is a finite deterministic bijection on a $d=3$
   cubic lattice with $K=6$ internal components."
9. `papers/SM.md:20`: "… from a single structural input — a finite bijection on a $d = 3$ cubic
   lattice — …"
10. `book/ch00-introduction.md:69` (FULL:294): "the framework here goes the opposite direction,
    starting with a finite deterministic substratum and deriving the quantum representation as a
    theorem".
11. `book/ch03-structural-realism.md:230` (FULL:1093): "What distinguishes the framework is the
    approach: starting from a finite deterministic substratum and deriving …"
12. `book/ch09-universality.md:300` (FULL:2717): "The framework operates with a finite
    deterministic substratum, …"

### Unscoped characterization of the framework, its substratum or construction as finite (13)

13. `book/ch09-universality.md:314` (FULL:2731): "the framework uses a finite deterministic
    substratum and a trace-out with no extra dimension."
14. `papers/SM.md:1472`: "the observer-essentiality content is derived from a finite
    *deterministic* substratum".
15. `papers/Structure.md:108`: "the framework's distinguishing feature is producing the
    consequences from a finite deterministic substratum".
16. `papers/GR.md:709`: "proposes that the Standard Model and general relativity descend from one
    finite deterministic construction".
17. `papers/Substratum.md:14`: "This paper develops the alternative that a finite deterministic
    construction can serve as a common model …"
18. `book/ch03-structural-realism.md:88` (FULL:951): "OI's bounded-coupling, finite-deterministic
    structure is not preserved by string-theoretic compactifications".
19. `papers/Structure.md:45` (borderline): "The starting point is an observer embedded in a finite
    deterministic system".
20. `book/appendix-c-objections.md:206` (FULL:6365; borderline): "The framework's incompleteness
    concerns an observer embedded in a larger finite deterministic system".
21. `book/ch04-methodology.md:198` (FULL:1304; borderline): "coheres as the shadow of one finite
    construction".
22. `book/ch10-chemistry.md:26` (FULL:2784; borderline, wording): "The finite pair $(S, \varphi)$
    alone does not fix the dimensional premise of this chain."
23. `papers/Methodology.md:529` (borderline, wording): "the finite bijection alone does not supply
    it."
24. `papers/Substratum.md:28` (borderline): "§2 develops the interpretation of $(S, \varphi)$ as a
    finite lossless memory". §2 itself, at line 46 (spliced), now says "of finite capacity when $S$
    is finite".
25. `papers/Structure.md:473` (borderline): "… vs OI's finite-but-large substratum modes". If the
    phrase meant finitely many internal modes per site, the line would fall outside scope.

### Axioms described as finite without the scope the body carries (3)

26. `book/ch14-quantum-computing.md:188` (FULL:3792; borderline): "the framework's axiom content
    (physical substrate, finite at each moment)". The result it paraphrases, ch14:184, is scoped
    "for a finite substratum".
27. `papers/Computation.md:17` (borderline): "physical-substrate axioms about finite structures do
    not entail asymptotic statements …". The body at Computation:178 is scoped "For a finite
    substratum".
28. `papers/Computation.md:278` (borderline): "bridging finite-physical-structure axioms to
    asymptotic-algorithmic content".

### Implicit use: the 10^122 ratio read as total versus readable storage (3)

All three lines require the substratum's total content to be finite, without scope. GR:364 reads
the ratio as the horizon entropy $S_{\rm dS}$, and ch18:168 says total content "is not fixed by
visible data, and for a finite substratum it is finite".

29. `book/ch03-structural-realism.md:212` (FULL:1075): "The $10^{122}$ ratio between substratum
    capacity and visible-sector capacity is the cosmological constant discrepancy".
30. `papers/SM.md:1550`: "dissolved as the trace-out's information compression ratio between the
    substratum's full information content and the observer-accessible coarse-grained projection".
31. `papers/Substratum.md:48`: "The $10^{122}$ CC discrepancy is the compression ratio between
    total storage and readable storage."

## Pressure tests of borderline calls

- **Framework-characterization family (10–25).**
  - *Test:* could "a finite deterministic substratum" be read as class scope, as the X-46 ruling
    allows for the "finite OI class"?
  - *Kept as defects* where the sentence states what the framework, its substratum or its
    construction *is* or *starts from*, with no class or result attached. Each such sentence
    contradicts the cardinality-open statements at Main:46, Main:62 and ch02:18.
  - *Accepted as scope:*
    - `Structure:21` and `:377` ("OI's structural class of finite deterministic bijection
      systems") are finite-scoped under X-46.
    - `Main:14`, `ch00:59`, `ch05:11` and `Complexity:27` state results for observers in finite
      deterministic systems or universes. That is narrower than needed but is result scope, so
      they are finite-scoped.
- **Implicit 10^122 family (29–31).**
  - *Test:* "total storage" or "full information content" might mean the horizon-partition count.
    In that case the line would be a statement about the boundary and out of scope.
  - *Kept as defects:* each line names the total, substratum or full content, not the boundary.
  - *Not a defect:* `ch02:24` uses the same ratio but calls it "a proposed interpretation" whose
    account "depend[s] on the open native gravitational source". I classed it **open**.
- **`Structure:266`** ("**Condition.** The configuration space $S$ is finite."): classed **scoped
  by reference**. The section's scope is fixed at lines 258 and 260, and the line checks BFSS
  against the finite class. The "Condition" wording is membership-style and could be read as a
  defect under the X-46 reasoning. I flag it for the author.
- **`ch02:34`** ("the exact OI model here has finite $S$"): classed **finite-scoped**. The
  paragraph itself says total-carrier finiteness is not established. "the exact OI model" is
  ambiguous; "a finite representative has finite $S$" would remove the doubt.
- **`ch03:218`** is **interrogative** (an if-clause followed by a question).
- **`ch01:49`** ("the universe has finite age") is **excluded**. It concerns the observed
  cosmological age used to derive horizons, not finiteness of the substratum or of the
  configuration space. I flag it because the instruction's wording ("finiteness of … the
  universe") could be read to include it.
- **`SM:44`**, **`ch09:192`**, **`Computation:130`**, **`appB:40`**, **`ch07:149`/`GR:865`**,
  **`ch01:133`** and **`SM:68`** are **scoped by reference**. Each refers back to a finite
  hypothesis stated in the same paragraph, section setup or theorem.

## Outside this item's scope: prohibited meanings inside splices

These are new text of edit records, not lines outside the splices, so they are not counted above.
Each carries the prohibited meaning and should be checked under the item that covers the splices.

- **D231** (`papers/Main.md:62`): "the recurrence-scale conclusion of §2.3 holds for every
  substratum, since every substratum OI admits has only finitely many states." This sits in the
  same Remark that says the cardinality is open.
- **D148/D149** (`book/ch04-methodology.md:26` and its FULL twin): "together with the bound on the
  number of configurations that every candidate substratum must respect".
- **D412** (`papers/SM.md:1394`): "the requirement, common to every substratum the framework
  admits, that the total system cannot exceed a fixed size". The same line's D402 says "it is not
  established whether the entries require finiteness of the substratum".

## Files

All files are in `<workspace>/rv-s1/`:

- `classification.json`: one record per distinct line, with `loc`, `mirrors`, `kind`,
  `borderline`, `method`, `reason`, `line_excerpt` and `splices_on_line`.
- Splice map: `splices.json`.
- Intermediate files: `hits.json`, `kwic_A.txt`, `kwic_B.txt`, `net2.txt`, `remainder.txt`,
  `residue.txt` and `inscope_candidates.json`.
- Scripts: `scripts/`.
- `progress.md`.
- The sha256 of this file is in `review.md.sha256`.
