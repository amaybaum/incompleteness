# Has this been published? Eight items

Tags: **[read]** = the statement was read in the text; **[abs]** = abstract or search extract; **[memory]**; **[proof]** = own short argument, unchecked by others. "Not found" means not found with the searches listed at the end. Judged from the wording of the request, without seeing the proofs.

**1. Controlled switch + no record of both X and Z ⇒ no settled local answers.**
*Nearest:* [Gachechiladze, Budroni, Gühne 2016](https://arxiv.org/abs/1507.03570), eqs. (5), (6), (8), (9) [read].
*Same:* the whole Hardy argument. The state is the one made by controlled-controlled-Z. Settings XZZ, ZXZ, ZZX never give certain answers; settled local answers then forbid (+,−,−) for XXX; quantum theory gives it in 1 of 16 runs.
*Near:* [Coecke and others 2012](https://arxiv.org/abs/1203.4988), sections VI, VII [read in part]: a stronger form of complementarity is needed for the three-system (GHZ) argument, also outside quantum theory. [Carette and others 2023](https://arxiv.org/abs/2302.01885) [abs, read in part]: two copies of a universal reversible classical language, tied by a complementarity equation, give a language universal for quantum computing. The Toffoli gate isn't in Spekkens' toy theory ([Johansson, Larsson 2017](https://arxiv.org/abs/1508.05027) [read]).
*Different:* they start from the quantum state or from algebraic equations; we start from a gate rule and "no record makes both certain". That derivation: not found.
*Caution:* Johansson and Larsson add a Toffoli to a two-bit toy model by letting it act on the Z-bits only. So our premises must say what the switch does to X; "has a Toffoli" isn't enough. Without distance, say "settled, undisturbed answers", not "nonlocality".
*Fair:* "The Hardy argument for this state is known. We derive its premises from a reversible controlled switch and the absence of a joint record, without assuming quantum states; we found no earlier derivation of this kind."

**2. Note, undo, ask something else ⇒ no carrier may be exempt.**
*Nearest:* [Galley, Giacomini, Selby 2023](https://arxiv.org/abs/2301.10261), Theorems 1, 2 [read]: act, copy, undo; a reversible contact can't inform a classical system about a fully nonclassical one. [Zurek 2018](https://arxiv.org/abs/1808.08598) [read in part]: a classical measurement can be reversed while the record is kept, a quantum one can't. [Svozil](https://arxiv.org/abs/physics/0305048), section 3 [read]: with a safe place for copies, revert and ask again; complementarity is gone.
*Near:* [Terno 2004](https://arxiv.org/abs/quant-ph/0402092) [read in part]: no universal quantum–classical dynamics, so a classical apparatus is "untenable"; he assumes reversible joint dynamics. Eppley, Hannah 1977 and DeWitt argue that one quantum system forces all others to be quantum; both are disputed ([Mattingly](https://arxiv.org/abs/gr-qc/0601127), [Albers and others](https://arxiv.org/abs/0802.1978) [abs]). Friend paradoxes with one system: [Walleghem and others](https://arxiv.org/abs/2310.06976) [read in part], [Guérin and others](https://arxiv.org/abs/2009.09499) [abs]; there the undoing erases the record.
*Counter-case:* a classical carrier is consistent if the contact is noisy ([Oppenheim and others 2022](https://arxiv.org/abs/2203.01332) [abs]). "Every carrier" therefore holds for reversible contacts only.
*Different:* ours speaks of settled contents, needs no quantum system, and draws the "no exemption" conclusion for carriers. In this form: not found.
*Fair:* "The mechanism (copy, undo, ask again) is known. We use it to show that, under reversible contacts, one carrier that takes notes without back-action is enough to reveal the hidden difference."

**3. Hidden start away from balance by 1+2Δ.**
*Nearest:* [Cabello and others 2016](https://arxiv.org/abs/1509.03641) [read in part]: models that store the answers inside the system give off heat at every measurement; disputed by [Prunkl, Timpson](https://arxiv.org/abs/1706.01050) [abs]. [Yearsley 2013](https://arxiv.org/abs/1310.2149) [abs]: an explicit model with disturbance that violates Leggett–Garg.
*Different:* they count heat or memory, not the distance of the start from a balance. No bound like 1+2Δ, or √2 at 45°, found.
*Caution:* the model of Cabello and others *is* stationary, on average over settings chosen at random. So write "kept by every reading", not "any balance".
*Fair:* "A heat cost of such models has been discussed and disputed. We found no earlier bound on how far the hidden start must lie from a spread kept by all readings."

**4. Doubly transitive laws hide nothing.**
*Nearest:* a textbook fact. A group is doubly transitive iff its action on functions is "constants plus one irreducible piece" ([Araújo, Cameron, Steinberg](https://arxiv.org/abs/1511.03184), section on characters [read]). So one non-constant reading, moved about by all acts, fixes every spread [proof]. The application to hidden contents: not found.
*Two sharper points* [proof; exact check in `LIT/check_pairs.py`]:
(a) If only single contents are to be told apart, less is enough: no act-invariant grouping (a "primitive" group).
(b) "Hides nothing" must mean *by statistics over many runs*. The toy theory of two bits has a doubly transitive law on its 16 complete states (240 of 240 ordered pairs reached), and moved readings have full rank 16. Yet no embedded agent can learn the complete state in one run ([Fankhauser, Gonda, De les Coves 2024](https://arxiv.org/abs/2406.17581), Theorem 3.1 [read]). What is kept there is a relation between **three** states.
Hiding with a kept relation: contents = pairs out of five, reading "contains 0"; rank 5 of 10, so some different spreads are alike.
*Fair:* "By a standard fact on doubly transitive groups, statistics then fix every spread; likeness needs a relation between two states that the law keeps."

**5. Odd sign; sum rule from a travelling helper.**
*Nearest for the sign:* [Dakić, Brukner 2009](https://arxiv.org/abs/0911.0695) [read]: even pairs fail for three systems. [Höhn 2017](https://arxiv.org/abs/1412.8323), section 5.4 [read]: this holds only if *all* pairs are even; one odd and two even is the same physics with one system's axes mirrored. So for two systems the sign alone is a convention; only "all pairs alike ⇒ odd" has content.
*Nearest for the sum rule:* [Selby and others 2023](https://arxiv.org/abs/2009.04994), Definition 5.1 [read]: a measurement that reads the parity of local questions is *postulated*, and limits Bell violation. [Chiribella, Yuan 2014](https://arxiv.org/abs/1404.3348) [read last round]: product rule from sharpness principles.
*Different:* deriving the rule for linked systems from a one-system reading model plus a helper: not found.
*Fair:* "The odd sign is known from reconstructions. Our route to the sum rule replaces the postulated parity measurement by a helper that meets one system after the other."

**6. World "two heaps": the product of XX, YY, ZZ sorts pairs into two kinds.**
*Nearest:* Spekkens 2007 (sign fixed, even) [last round]; [Larsson 2011](https://arxiv.org/abs/1111.3561) [read in part, last round] and [Hindlycke, Larsson 2022](https://arxiv.org/abs/2202.05081) [abs]: settled answers with hidden changes and the odd sign; Dakić and Brukner call the two signs incompatible within one theory.
*Different:* a world in which both signs occur as a readable kind of pair: not found. It may be seen as a toy theory and its mirror, mixed with a label.
*Fair:* "As a separating example we use a world with local contents in which the sign is a readable property of the pair."

**7. Settled answer read, every content left alone in more than half of the runs ⇒ ordinary fact.**
*Nearest:* [D'Ariano, Perinotti, Tosini 2020](https://arxiv.org/abs/1907.07043) [read]: what can be read *without* disturbance is classical. Leggett–Garg papers measure invasiveness, without such a threshold ([Moreira and others](https://arxiv.org/abs/1506.04993) [read in part]).
*Likely reason for one half* [proof]: a table of chances with more than ½ on the diagonal can be inverted (Lévy–Desplanques, a textbook lemma). Likeness is then carried one-to-one onto itself, so it respects the answer. This needs finitely many contents.
*Fair:* "The case without disturbance is known; with finitely many contents it stays true as long as each content survives in more than half of the runs. We found no earlier statement of this threshold."

**8. Own contents, one-to-one contacts, likeness beside every helper ⇒ only local changes and exchanges.**
*Nearest:* [Gross and others 2010](https://arxiv.org/abs/0910.1840), Theorem 1; [Al-Safi, Short 2014](https://arxiv.org/abs/1312.3931); [Al-Safi, Richens 2015](https://arxiv.org/abs/1508.03491) (many polygons and other shapes) [all read]: reversible acts only relabel locally and exchange systems.
*Different:* they allow *all* non-signalling joint states, the opposite extreme; we allow only local contents and assume likeness beside helpers. Our form: not found. Reversible is essential: an irreversible act that keeps pure states can link boxes ([Umekawa and others 2026](https://arxiv.org/abs/2608.02403) [abs]).
*Fair:* "The same conclusion is known for worlds with maximal nonlocal links; we obtain it at the other end, for worlds with local contents."

**Overall.** Known: 1 (the argument), 2 (the mechanism), 4, 5 (the sign). Possibly new, in modest wording: the premises in 1, the bound in 3, the helper route in 5, the threshold in 7, the setting of 8. Example only: 6.

**Searches** (these or similar words): hypergraph states, Hardy, CCZ; Toffoli with toy theory, contextuality, magic; strong complementarity; reversible language and complementary bases; Wigner's friend, one system; undo and copy; Eppley–Hannah, DeWitt, Terno, decoherence–diffusion; heat of hidden-variable models; Leggett–Garg, stationary, invasiveness; doubly transitive, primitive, automata; mirror theory, parity measurement, helper; two kinds of pairs; disturbance threshold; boxworld, polygons, hidden-variable dynamics. One to three searches per item; items 3, 6 and 7 are the least well covered.

---

# Third batch

**T1. Homogeneous cones in low dimension.** Known. Full list, up to linear change: [Herrington 2022](https://arxiv.org/abs/2202.13861), pp. 7–8, cones Ω1–Ω12 [read]. Dimension 3: orthant (simplex) and round cone. Dimension 4: orthant, round cone × half-line (disc plus separate point), round cone. Dimension 5: four cones that are orthant, round or products of these, plus the Vinberg cone and its dual. The source given there is Kaneyuki, Tsuji, [Nagoya Math. J. 53 (1974)](https://doi.org/10.1017/S0027763000016007), pp. 38–41. There, 7.2 [read] lists the *irreducible* cones up to dimension 7 and says that only the half-line, the round cones and the 3×3 real symmetric one are self-dual. So the first exceptions are (1.4) and (1.5), in dimension 5. Cite these two; Vinberg 1963 is [memory], and Benzécri wasn't checked.

**T2. Steering ⇒ homogeneous.** [Barnum, Gaebler, Wilce](https://arxiv.org/abs/0912.5532) [read]. Proposition 5.7: "In any theory that supports universal uniform steering, every irreducible, finite-dimensional state space in the theory is homogeneous." Proposition 5.8: with self-steering also weakly self-dual. *Uniform* = one partner type for all states of a system; whether plain steering is enough is left open there. Purification: [Chiribella, D'Ariano, Perinotti](https://arxiv.org/abs/0908.1583) [read], Postulate 1 (every state has a purification, unique up to reversible acts on the partner) gives Corollary 8 (pure joint states steer their marginals). Steering alone doesn't give purity: classical copies steer too.
For S: [Stevens, Busch 2014](https://arxiv.org/abs/1311.1462), Theorem 1 [read]: uniform universal steering ⇒ the bound S ≤ 2/λ is reached, with λ = the blur at which *every* pair of questions becomes jointly readable. For the ball this is 2√2. ([Banik and others](https://arxiv.org/abs/1206.6054) [read in part]: the bound.)
*The chain "exclusive letters + steering ⇒ ball and 2√2": not found in one place, but each step is published.* Fair: "Combining known theorems, we obtain …"

**T3. Two steerable even mixtures against local contents.** *Nearest:* the proof of Stevens and Busch's Theorem 1 [read], which uses two splittings of one average, both steered. Also [Oppenheim, Wehner 2010](https://arxiv.org/abs/1004.2507) [read in part]: nonlocality from steering plus certainty of the steered states; and [the "2 = 1" paradox](https://arxiv.org/abs/1507.02142) [read in part], which excludes local *quantum states*, not local contents. The number 5/2 isn't new: it is Bell's own 60° case (1 + ½ + ½ + ½) [proof]. A search extract gives 1.25 against 1, the same in half units. With steered directions 0° and 60°, readings at 30° and 120° give more: 1 + √3 ≈ 2.73 [proof].

**T4. Odd sign from a three-body switch.** Not found. *Nearest:* Dakić and Brukner's three-system argument (item 5); recoil on the control ("phase kick-back") outside quantum theory: [Barnum, Lee, Selby](https://arxiv.org/abs/1704.05043) [read in part].
***Check the wording:*** the quantum singlet has XX = −, ZZ = − *and* YY = −, which is odd. So "XX = − and ZZ = − never together" can't hold for all pairs; it needs a condition (for example YY = +, or one prepared state).

**T5. Separate acts + contact law ⇒ sum rule, gentleness, repeatability.** Not found as a derivation. *Nearest:* reversible controlled acts follow from causality, purification, purity preservation and strong symmetry (Lee and Selby, quoted in [this paper](https://arxiv.org/abs/1604.03118) [read]); no sum rule there. Selby and others postulate the parity reading; Chiribella and Yuan postulate sharpness. We postulate a concrete contact. Fair: "a different starting point", not "weaker".

**T6. "Erase to undo" with own contents.** Known in the toy theory. [Hausmann and others](https://arxiv.org/abs/2207.07445) [read in part]: measuring is a reversible toy controlled-NOT between system and memory. Hence undoing needs the memory, and a second copy spoils it [proof]. The quantum eraser in a local classical toy field: [Catani and others](https://arxiv.org/abs/2111.13727) [read in part]. Contrast: in ordinary reversible computing one copies the result and still undoes the rest (Bennett [memory]). Key-and-lock worlds: not found.

**Addition to item 3 above.** Nearer than the sources given there: [Montina, Wolf](https://arxiv.org/abs/2307.03134), Theorem 1 [read]. In a classical model of a qubit, a measurement lowers the entropy of the one maximal-entropy spread that all free turnings keep; so readings don't keep it. They assume a spread of finite entropy and use Leggett–Garg. Different: no distance of the start from a balance. Cite it.

**Searches:** classification of homogeneous cones (two); self-steering and homogeneity; steering with Tsirelson bound (two); complementarity and nonlocality; steering without inequalities; two ensembles and CHSH; Bell at 60°; controlled acts, phase, oracles; helper-made joint readings; sign from a switch (two); reversible measurement, eraser, uncompute (two).

---

# Fourth batch

**F1. S ≤ 2√2 from histories: published.** [Craig, Dowker, Henson, Major, Rideout, Sorkin 2007](https://arxiv.org/abs/quant-ph/0605008), Theorem 2 [read]. *Assumed:* (i) one joint quantal measure (decoherence functional: interference between pairs of histories only) over the answers to **all** settings, with the observed chances as marginals; (ii) *strong positivity* (every matrix D(α_i, α_j) is positive). Then a Hilbert space and the bound follow. Without (ii), pair interference alone allows S = 4. Motive for (ii): it survives putting independent systems side by side. Three-way interference is only speculated about.
*Where the link comes from isn't explained.* The joint measure is assumed, or derived from quantum theory with commuting distant operators. A causal reason ("quantal screening off") is sought, and its converse "eludes us".
*What comes out:* [Dowker, Henson, Wallden 2014](https://arxiv.org/abs/1311.6287) [read]: Q1+AB ⊆ this set ⊆ Q1 (Theorems 15, 16). Q1+AB is the set called "almost quantum" [memory]; equality holds for a related, stronger condition with branching measurements (Theorem 21). So: about almost quantum, not exactly quantum.

**F2. Confirmed [read].** [Spekkens 2005](https://arxiv.org/abs/quant-ph/0406166), section IV, eqs. (13)–(36), figure 1: six pure states, as three opposite pairs 60° apart on the Bloch circle. Three even pairs and two even triples give the same mixture; no preparation-noncontextual model exists.
[Leifer, Pusey 2017](https://arxiv.org/abs/1607.07871), "Is a time symmetric interpretation of quantum theory possible without retrocausality?", Theorem VIII.1: no retrocausality, λ-mediation and time symmetry (with realism and free choice) give a Bell condition in time, which a single qubit violates. Disputed by [Maudlin](https://arxiv.org/abs/1707.08641) [abs].

**F3. Confirmed [read].** [Żukowski, Markiewicz 2021](https://arxiv.org/abs/2003.07464), "Physics and Metaphysics of Wigner's Friends: Even performed pre-measurements have no results", PRL 126, 130402. Giving outcomes to reversible pre-measurements on a GHZ state yields (f₁f₂f₃)² = −1. No locality or free choice is used, but these outcomes must obey the quantum predictions.
