# B7: waves with thresholds, and runs that nobody counts

*Research draft, nothing adopted. Corrected after opponent review X3.* Tags [Lean] [proof] [finite] [numerical] [reading] [memory]; U universal, T typical, C construction, O open. S: Bell value (2 classical limit, 2√2 quantum limit, 4 largest number).

## 1. Answer
**No positive construction was found in this line. It gives three exclusions and one quantitative limit.**
1. **Missing runs do not lead to quantum behaviour.** A natural local law with 12 hidden directions, in which a carrier on the borderline gives no click, produces in its recorded runs *exactly the control table* 1, 1, 1, ½ [Lean, C]. With 8 directions it gives S = 4. The quantum cosine appears for one loading rule on one side only.
2. **Missing runs cannot be both useful and invisible.** If the setting of each run is fixed without influence of the carriers and no click ever lacks a partner, the recorded runs obey S ≤ 2 [Lean, U]. Clicks without a partner are enough evidence; nobody has to know that a carrier was sent. For S = 2√2 at least 17.2 % of the clicks of some kind must lack a partner.
3. **A wave with independent threshold detectors never clicks "here or there"** [Lean, U]. A guided carrier does so, but its wave in the empty path is as real as the carrier and acts on others.
4. **A medium in ordinary space is too small for many carriers, if agreement must be exact** [proof, U]. For n two-level carriers the region that holds them needs about n²/2 bits (published; 2n²/9 already for sequences of two questions). A region of fixed size per carrier has only a·n bits. This is no contradiction with any present experiment.

**Fixed before computing.** *Proposition:* a local law can show quantum-compatible S > 2 in recorded runs without evidence of the misses. *Smallest example:* carriers with a hidden direction on a clock of K positions. *Smallest counterexample looked for:* a law with S > 2 in recorded runs and no click without a partner. *Stopping rule:* a proof or an example. Result: the proposition is refuted (Theorem 2), within its hypotheses.

## 2. Runs without records
**Setting.** Law of finite reach, wings out of reach, start independent of the settings. Each side answers +1, −1 or stays silent (0). c = share of runs recorded on both sides. η = the smallest share, over all setting pairs and both sides, of clicks that have a partner.

**Theorem 1** [Lean `all_runs`, `recorded`, U]. (a) All runs counted, silence written as 0 (or as any fixed sign): S ≤ 2. (b) Recorded runs only: **S ≤ 4/η − 2**. If c is the same for all setting pairs, (a) also gives S ≤ 2/c [proof].
- S = 2√2 needs η ≤ 2(√2 − 1) = 0.828; the control table (2.5) needs η ≤ 8/9; S = 4 needs η ≤ 2/3.
- The clocks below reach the limit at every step tested that contains the usual four settings; the clock with K = 12 doesn't contain them (limit 3, value 5/2) [finite, C]. The bound itself is known (Garg–Mermin, Larsson) [memory].

**Clock law** [finite; K = 12 Lean `control_table`, C]. Both carriers bring the same direction, one of K, all equally likely. The answer is the side on which it lies. Exactly on the border: no click. No parameter is adjusted.

| K | settings | recorded table | S | share of clicks without partner |
|---|---|---|---|---|
| 8 | 0°, 90° / ±45° | 1, 1, 1, −1 | **4** | 1/3 |
| 12 | 0°, 60° / 30°, 60° | **1, 1, 1, ½ (control table)** | 5/2 | up to 1/5 |
| 16 | 0°, 90° / ±45° | ⅔, ⅔, ⅔, −⅔ | 8/3 | 1/7 |
| 24 | 0°, 90° / ±45° | ⅗, ⅗, ⅗, −⅗ | 12/5 | 1/11 |

- Marginals are uniform for K = 12. In the usual four settings S = 2/(1 − 4/K), exactly the limit 4/η − 2.
- *Never quantum* [proof]: settings one, one and zero steps apart give 1, 1, 1; two steps apart give 1 − 4/(K−4). Three ones force the fourth to be 1 in quantum theory. So every K divisible by 4, K ≥ 12, fails, however small S is. K = 16 shows the danger of judging by S: 8/3 lies below 2√2.
- A cell law on a line does all this: carriers move one cell per tick, a detector cell holds the setting and writes the record. All 1728 runs were checked. The two carriers and the settings are part of the start.

**Exact quantum table** [finite, C]. Clock with 6 directions and one extra bit, 12 hidden values. A always answers with the side. B answers if the direction is on its axis, and otherwise only if the bit is 1. Then the recorded correlation is **cos(angle) for all 36 setting pairs**, S = 5/2. Explicit representation: two real quantum bits in the state |00⟩+|11⟩, tests along the directions. B records ⅔, A everything. This is a small form of the model of Gisin and Gisin [memory].
- *Not preferred:* with acceptance p instead of ½, E(60°) = 1/(1+2p). It is stronger than quantum for p < ½, and quantum-compatible and not classical for ½ ≤ p < 1. The value ½ needn't be put in as a number: a detector that loads with |cos| has it. But loading with cos², or loading on both sides, gives more than quantum theory allows. The law doesn't prefer the quantum case, and the unmatched clicks remain (`reviews/X3`).
- *Same number, two worlds:* both clocks have 12 hidden values and S = 5/2. One table is quantum, the other isn't.
- *More equipment:* put A's kind of device on B's side. Every run is then recorded, the 60° correlation falls to ⅓ and S to 2. A quantum pair with a merely lossy detector would keep ½. So the pair isn't a quantum pair for all equipment of its law.
- With silence as a third answer, every table of this section is an ordinary classical one, and so trivially quantum-compatible. The nonclassical look is made by discarding.

**Which η allows qubit-type correlations?** For all directions η = ⅔ with both sides alike is enough (the two roles exchanged at random by the start) [memory, for directions in space; the model with six directions has η = 4/5]. η > 0.828 is excluded already by four settings. In between not decided here.
**Many pairs:** if n independent pairs shall each show 2√2 with uniform c, the share of complete n-fold records is at most 2^(−n/2) [proof]. Quantum theory allows share 1.

## 3. Would observers notice?
**Theorem 2** [Lean `no_unmatched` for S; Lean `all_bell` in `reviews/X3` in general, U]. *Same setting as above, and the setting that belongs to a run on each side is fixed without influence of the carriers. If in no pair of settings a click lacks its partner, then the recorded runs have one local model and obey every Bell inequality* [Lean `all_bell`, `reviews/X3`]*.* The added hypothesis is needed: carriers that wait until the setting they want is offered reach S = 4 with no unmatched click [Lean `waiting`, `reviews/X3`]. Their trace is in the click times. Reason: the silent starts of each A setting equal those of each B setting, so one and the same set of starts is recorded always. Discarding then depends on no setting.
- Hypotheses: no far influence, one answer per side and run, runs correctly paired, start independent of settings. The first follows from a fixed neighbourhood law, the second from records that aren't changed later. Correct pairing is a demand on record keeping. Free settings are a posit.
- Knowing the attempts isn't needed. If attempts can be counted by any sign outside the reach of the settings, S ≤ 2 holds for the counted runs [proof: Theorem 1(a) for the starts with that sign].
- The laws above betray themselves in more ways: in the 12-clock the share of double records depends on both settings (8/12 or 10/12).

**Can a law hide the misses for ever?** Not by silence alone. An unpaired click can be *excused* ("the source sent only one"). That is a mistaken belief, not a missing record. Hiding the record itself leaves four ways:

| Way | Bell assumption given up | Consequence |
|---|---|---|
| Wrong pairing by arrival time | runs correctly paired | known loophole (Larsson and Gill [memory]); clicks counted on each side stay a check |
| Records changed when both sides are compared | (1) one lasting record | local and invisible in principle [C]; reaches S = 4 by amending ¼ of the runs. Always: amended share ≥ (S−2)/8, so 10.4 % for 2√2 [proof, for equal pair weights] |
| The carrier waits for a setting it wants | (2) for the recorded settings, although the offered ones are free | reaches any table; seen by click times, or by settings noted at a fixed tick |
| The start "knows" the settings | (2) | recorded starts of the 8-clock are 4 of 8, chosen by the settings; fine-tuned |

**So a law whose observers never notice anything exists as mathematics, but by altering memories.** Every copy of a record, also in notebooks and brains, must carry its whole history and be corrected on meeting. Nothing in it prefers quantum values.

## 4. Waves and single carriers
**W1** [Lean `waves_bunch`, U]. *A splitter gives equal wave parts to two like detectors, and given the wave they click independently.* Then P(both) ≥ P(one)², so g2 ≥ 1. Fewer double clicks need detector starts linked to each other, or a carrier that takes one way.
**W2** [finite, C]. An integer wave of period 6 (2, 1, −1, −2, −1, 1) sent through two paths, with shift s in one path, gives energies 48 cos²(30° s). A detector that adds up energy, with a uniform remainder at the start, clicks with chance 1, ¾, ¼, 0 … exactly. So "one carrier interferes" needs few values and no quantum theory.
- *Independent loading detectors:* P(both) = P1·P2, g2 = 1.
- *Guided carrier* (it goes to port 1 if its hidden number is below the energy there): the same shares, never both, g2 = 0. The table equals that of one quantum bit.
- *Not nonclassical under the fixed terms.* Both the hidden number and the wave are cell values. A loading detector in the empty path clicks with chance ¼.
**W3** [finite, C]. *A guiding wave in ordinary space guides everyone.* If a second carrier uses the same medium, its chance to leave by port 1 runs from 0 to 1 with the phase of the first carrier's empty wave. Two quantum carriers, exactly one from each source, give ½ always. Separate media for separate carriers need labels, and a cell has finitely many.
**W4** [proof, U]. *A closed finite region can't keep turning exactly.* It has finitely many states, so after some time all chances repeat with a fixed period. The table cos²(nθ), n = 1, 2, 3, …, never repeats if θ/π is irrational. Exact agreement is possible only at rational angles or with ever new surroundings; approximate agreement for a limited time is always possible.
**Which single-carrier tables pass one quantum representation?** Every finite table does, if the number of levels is free: use one level per preparation. A test must fix the number of distinguishable states. The guided law can carry any rational table, cos² or a step, because its rule for the hidden number is free. A pass therefore says nothing about nonclassical behaviour.

**Rounded wave rule** [reading]. Its known results (finite patterns in empty space don't move; complete copies are possible in known surroundings) give no free single carrier to test here. As a fixed-neighbourhood law it falls under Theorems 1 to 3. The devices of W2 are laws made for the purpose, not found in it.

## 5. Why the medium lives in ordinary space: a capacity limit
**Theorem 3** (Karanjai, Wallman and Bartlett, [arXiv 1802.07744](https://arxiv.org/abs/1802.07744)). A hidden state that reproduces exactly which answers are possible, for all sequences of Pauli questions, is shared by at most 5·3^(n−2) stabiliser states of n two-level carriers. Carried over to cells: let everything that depends on the preparation and can reach the tests lie in a region of V cells with c values, and let the law of the surroundings alone not depend on the preparation. Then V·log₂ c ≥ log₂(number of preparations / 5·3^(n−2)) ≈ n²/2.

*Our addition.* Sequences of two questions already force at least (2/9 − o(1))·n² bits [proof, `reviews/X3`, one reader]. With the simpler count below,

  **V·log₂ c ≥ n + log₂(L/M) = (0.0858 + o(1)) n²** [proof; counts checked for n = 2, 3; sign Lean `square_sign`],

where L = Π(2ᵏ+1) is the number of maximal commuting sets and M the limit derived below. *It stays true, with one bit less, if each chance errs by at most ¼·8⁻ⁿ.*

*Proof.* A full start of region and surroundings fixes the first answer f(M) to each question M.
1. Let one region state occur under two preparations with commuting sets S and T, and let A ∈ S and B ∈ T commute. Ask AB, then A or B. Exactness under each preparation gives f(AB) = f(A) f(B).
2. Let a third preparation U share this region state. If U contains A1B2 and A2B1, where A1, B1 anticommute and A2, B2 too, then f is fixed twice for the same product: (A1A2)(B1B2) = −(A1B2)(A2B1). Contradiction.
3. If S and T differ in m of n directions, the sets U without such a clash are at most 3·2^m·G(m)·L(n)/L(m), with G(m) the number of subspaces of an m-dimensional binary space, about 2^(m²/4). Reason: the usable part of U must split into a part from S and a part from T at right angles to it.
4. The sets at distance at most m from one set number Σ 2^(j(j+1)/2)·[n over j]. The smaller of the two counts, at its largest over m, is M. Each region state serves at most M of the 2ⁿL preparations. ∎ *Errors:* fewer than 8ⁿ sequences matter for one preparation, so at least half of all starts obey all of them; average over the surroundings.

- n(n+3)/2 + 2 bits are enough to name the preparation.
- **Consequence.** With a cells per carrier, exact agreement with all these tables is impossible beyond n ≈ 2·a·log₂ c. This predicts no visible deviation: errors far below any measurement suffice to avoid it.
- **Counting states can't do more for real devices** [proof]. If the preparing equipment has D settings, log₂ D bits name the preparation. A region that can hold this name meets no counting limit. Limits that grow like 2^(n/2) are known for one later test (hidden matching [memory]), but their preparations need about 2ⁿ bits of instruction.
- What remains against a local medium is time: it must also *work out* the answers. That is an open hypothesis of computing theory, not a theorem.
- **Why ordinary space:** a law with finite cells has a number of independent values proportional to volume. One carrier's wave fits. The joint wave of n carriers, written out, needs 2ⁿ numbers. Theorem 3 says that no cleverer coding saves exact agreement at fixed density. Below that size, and wherever wings are separated, Bell's theorem is the stronger objection: it acts at n = 2.

## 6. Table of mechanisms
| Mechanism | Assumption avoided | Does it follow from the dynamics? | Verdict and killer |
|---|---|---|---|
| Borderline carriers don't click (clock) | (4) | yes, naturally | S up to 4; gives the control table. **Dead** |
| Tuned acceptance (6 directions, one bit) | (4) | only for one loading rule on one side; neighbouring rules give stronger tables | exact cosine; clicks without partner and a second kind of detector expose it. **Not selected** |
| Misses without evidence | (4), silently | impossible | Theorem 2. **Excluded** |
| Records amended on meeting | (1) | consistent, made by hand | any S up to 4. **No selection** |
| Waves with loading detectors | none | yes | S ≤ 2, g2 ≥ 1. **Classical** |
| Guided carrier in a medium | none if settings are changed late; (3) if they stand long enough for the wave to cross | yes | single carrier fine, the second carrier exposes it; S ≤ 2 when out of reach. **Classical** |
| Averages of a large hidden medium | none | – | averaging starts of a local law stays local, S ≤ 2. **Classical** |

## 7. Strongest objections
- *To Theorem 2:* real observers do see single clicks and blame the source. The theorem shows that evidence exists, not that anybody reads it rightly. It also assumes lasting records.
- *To Theorem 3:* the region must be closed off. If traces of the preparation in the surroundings may come back, V is the whole past region of the test, up to order n³ cells for a test lasting n ticks, and the limit says nothing. The proof needs errors that are exponentially small. A version with constant error is likely but open.
- The cell laws here were built for the purpose. Their pairs and settings are put into the start.

## 8. Recommendation
**Close "missing runs" as a road to quantum matter.** The scope is fixed-neighbourhood laws, free settings, lasting records, correct pairing. **Close "waves plus thresholds"** likewise for separated wings. If one item is continued: *Theorem 3 with constant average error.* Exact proposition: there are ε, δ > 0 such that error ≤ ε averaged over preparations and questions needs δn² bits. Stop at a proof, or at a code with o(n²) bits. Priority is low: it bounds sizes and builds nothing.

**Files.** `check.py` (about 5 s, "all as expected", log in `check.log`); `Records.lean` (Mathlib, no `sorry`, standard axioms only). On paper only: Theorem 3 except sign and small counts, W4. From memory, to be looked up: Garg–Mermin, Larsson, Larsson–Gill, Gisin–Gisin, Pearle, Karanjai–Wallman–Bartlett, hidden matching.
