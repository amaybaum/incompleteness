# OI-CARD (#1037) Stage 4 addendum: full-text check of the K5 finite-fibre statement

**Standing.** This record is a bounded, paper-only literature check. It is made under the owner decision (`amaybaum`, 2026-12-05, given in the WP-2 writer session chat, which is the channel of record; no GitHub comment): "I authorize a bounded full-text literature check of the K5 finite-fibre result under #1037. Focus on Morris–Ward, Hedlund and Shereshevsky–Afraimovich, and Martin–Odlyzko–Wolfram. Determine whether the finite-fibre statement is already established, directly implied by an existing theorem, or remains a potentially new mathematical contribution. Clearly distinguish unavailable full texts from sources actually examined. Use minimum-sufficient independent review. Do not expand the literature search unnecessarily. Formal theorem development, Lean formalization, manuscript changes and Stage 3 remain deferred pending the result." No computation was run, no premise is adopted, and no manuscript is changed. A model wrote this record. Sources were accessed on 2026-12-05.

**Goal link (§A.47).** #1037 (OI-CARD): whether complete observational knowledge bounds hidden capacity in K5. This check decides only how the finitely-many-sides half of the K5 `ℕ` `κ_car` cell may be attributed. It does not change the cell's content or status.

**Prior record.** `verification/audits/foundations/oi-card-1037-20261205/STAGE4-K5.md@cd305cfaff657266bdb3a89d202dfec719fd7979` (abstract-level verdict "NEW as a statement, provisional"; §5 item 6 lists the full texts it did not read).

***

## 1. Target statement

Setting (`verification/audits/foundations/oi-card-1037-20261205/STAGE2.md@38efed46a0435c646876db2a510b59fbd0829d5f`, Notation): the selected update `x(t+1) = F(x(t)) − x(t−1)` over `ℤ/q`, with `F` the nearest-neighbour sum on `ℤ^d`; (K5a) the rule known; (K5b) a product preparation of `a = x(0)`, `b = x(−1)` whose single-site marginal of `a` has support `s ≥ 2`; (K5c) a fixed finite window `W` of ℓ1-radius `w`, read at every tick; (K5d) cubic tori `(ℤ/L)^d`.

Argument G, quoted from the same file: "By F at `K = ⌈L'/2⌉ − w − 1`, we get `s^{⌈L'/2⌉ − w} ≤ q^{2L^d}`. So `L'` is bounded by a function of `L`, and the fibre of every torus within K5 is a finite set of tori."

Only this half is assessed. The `ℤ^d` clause and the ingredients (Stage 1 counting bound, light cone E, permutive injection F) are classed as known or standard by the prior record and are not re-assessed.

***

## 2. Sources examined

| Source | Access obtained | What was read |
|---|---|---|
| O. Martin, A. M. Odlyzko, S. Wolfram, "Algebraic properties of cellular automata", Commun. Math. Phys. 93 (1984) 219–258, doi 10.1007/BF01223745; copy at https://content.wolfram.com/sw-publications/2020/07/algebraic-properties-cellular-automata.pdf | **Full text** (40-page scan of the journal article) | Whole paper searched; read closely: §2 (pp. 223–224), §3C entropy (p. 230), Theorem 4.1 (p. 238), Theorem 4.3 (p. 240), Theorems 4.7–4.8 (pp. 243–244), §4E higher-order rules (pp. 244–245), §6 Discussion (pp. 250–251). (The older stephenwolfram.com link served an unrelated 1978 paper.) |
| G. Morris, T. Ward, "Entropy bounds for endomorphisms commuting with K actions", Israel J. Math. 106 (1998) 1–12, doi 10.1007/BF02773458; https://research-portal.uea.ac.uk/en/publications/entropy-bounds-for-endomorphisms-commuting-withk-actions/ | **Abstract only.** The accepted manuscripts at UEA and Durham (https://durham-repository.worktribe.com/OutputFile/1495256) and the UEA accepted-manuscript file (https://research-portal.uea.ac.uk/files/1104768/entropybounds.pdf) returned HTTP 403; Springer returned a client challenge. | Abstract on the UEA portal. |
| G. A. Hedlund, "Endomorphisms and automorphisms of the shift dynamical system", Math. Systems Theory 3 (1969) 320–375, doi 10.1007/BF01691062 | **Unavailable** (Springer served HTML only; no open copy found). | Nothing from the paper. Secondary mentions in Boyle–Maass are of Curtis–Hedlund–Lyndon and Welch's results only. |
| M. A. Shereshevsky, V. S. Afraimovich, "Bipermutative cellular automata are topologically conjugate to the one-sided Bernoulli shift", Random Comput. Dynam. 1 (1992/93) 91–98 | **Unavailable**; **secondary account** only. | M. Boyle, A. Maass, "Expansive invertible onesided cellular automata", J. Math. Soc. Japan 52 (2000) 725–740, doi 10.2969/jmsj/05240725; author preprint at https://www.math.umd.edu/~mboyle/papers/expca21april00.pdf, §7 and reference [SA]. |

Kůrka's book and the remaining items of the prior record's §3 were not examined.

***

## 3. Comparison per source

### 3.1 Martin–Odlyzko–Wolfram (full text)

Closest statements, quoted:
- Theorem 4.1 (p. 238): "For any N not a multiple of p, Π_N | Π*_N = p^{ord_N(p)} − 1, and Π_N | Π*_N = p^{sord_N(p)} − 1 if T(x) is symmetric, for any additive cellular automaton over ℤ_p."
- Theorem 4.3 (p. 240): "The state transition diagram for an additive cellular automaton of size N over ℤ_p consists of a set of cycles at all nodes of which are rooted identical p^{deg A_1(x)}-ary trees."
- Theorems 4.7–4.8 (p. 243): the same cycle-length bounds for first-order additive rules on `d`-dimensional tori with periodicities `N_1, …, N_d`.
- §4E (pp. 244–245), on second-order rules: "The class of second-order cellular automata with T_2(x) = −1 is reversible for all N and k, and for any T_1(x). In the simple case T_1(x) = x + x^{−1} … It then appears that Π_N = kN/2 (k even, N even) = kN (otherwise). (The proof is straightforward when k = 2.)" The general transition diagram is "a somewhat involved analysis not performed here".
- §3C entropy (p. 230) is the set and measure entropy per site of the full configuration ensemble on one ring.

Axes. Rule: known and additive; §4E contains the one-dimensional case of the selected rule (`T_1 = x + x^{−1}`, `T_2 = −1`). Order and dimension: the theorems are first order (in `d` dimensions for Theorems 4.7–4.8); the second-order case is one-dimensional and stated as an observation, proved only for `k = 2`. Preparation: none; the objects are state-transition diagrams and ensembles of full configurations. Interface: the full configuration; no window or site record is considered. Horizon: transients and cycles on one ring at a time. Conclusion: orbit structure as a function of `N`; no statement compares observations across sizes.

**MOW plus counting (the check the decision requires).** Equal all-horizon window laws on sides `L` and `L'` together with MOW's cycle bounds give only that the window process on `L'` is periodic with a period dividing the configuration period `Π_L`. This is a periodicity statement. It does not bound `L'`, for two reasons. (i) MOW's Theorems 4.1 and 4.7–4.8 bound configuration periods from above. §4E (p. 245) gives a configuration period growing with `N` (`Π_N = kN/2` or `kN`) for the one-dimensional selected rule, proved only for `k = 2`; transients are bounded only from above (p. 251), and the reversible rule has none. No MOW result bounds from below the period or word count of a fixed window's record, which is what separating sizes requires. A window record's period can be shorter than the configuration period. (ii) The counting bound `W_{K+1} ≤ q^{2L^d}` needs no MOW input. What it must be combined with is F's lower bound `s^{K+1}` up to horizon about `L'/2`, which MOW does not contain. So MOW plus counting does not yield the finite-fibre statement. Verdict for this source: **neither** states nor implies it by specialization.

### 3.2 Morris–Ward (abstract only)

Abstract, quoted: "if T: X → X is a mixing endomorphism of a compact metrizable abelian group X, and T commutes with a completely positive entropy ℤ²-action S on X by continuous automorphisms, then T has infinite entropy."

Axes. Rule: an algebraic endomorphism. The selected rule, written on pairs over `ℤ^d`, may fall within this class for `d ≥ 2` (mixing not checked); `d = 1` is outside it. Preparation: none; the conclusion is about topological entropy. Interface: the whole map, not a fixed window. Horizon: asymptotic growth. Torus comparison: absent, and the setting is the infinite lattice only. Infinite topological entropy says some finite partitions have superexponential word growth. It does not say that every fixed window has at least `s^{K+1}` positive-probability words under a support-`s` product law, and it says nothing about tori. Verdict: **neither**, on the abstract. The theorems in the body were not seen.

### 3.3 Hedlund; Shereshevsky–Afraimovich (unavailable; secondary only)

Boyle–Maass, §7 (secondary), quoted: "Nasu [N2] and Shereshevsky and Afraimovich [SA] proved Conjecture 7.2 in the case that (F, S) is conjugate to a pair (σ_J, φ) such that φ is given by a local rule x_i … x_j ↦ (φx)_0 such that i, j are positive integers and the local rule is bipermutive." Conjecture 7.2: "Suppose F is an automorphism of S_N and F is conjugate to an SFT. Then F is conjugate to a full shift."

Axes. Rule: a known first-order bipermutive one-dimensional rule. Preparation: none; the result is topological, over the full alphabet. Interface: a column or trace of the width fixed by the radius. Horizon: all times. Conclusion: a conjugacy to a full shift on the infinite lattice, with no torus comparison. The mechanism, an extreme unit coefficient that injects a free symbol at each tick, is F's. The order, the dimension, the support-`s` product law and the torus conclusion all differ. Verdict: **neither**, on secondary evidence only. Hedlund's permutivity results were not seen at all.

***

## 4. Verdict

**POTENTIALLY NEW** as a statement (provisional: full texts unavailable for Morris–Ward, Hedlund and Shereshevsky–Afraimovich). Its proof is elementary.

- Examined in full text: Martin–Odlyzko–Wolfram 1984. It neither states the finite-fibre result nor implies it by specialization, alone or combined with counting (§3.1).
- Examined at abstract level only: Morris–Ward 1998. No implication is visible.
- Not examined: Hedlund 1969 and Shereshevsky–Afraimovich 1992/93. Only a secondary account (Boyle–Maass) of the latter was read.

The verdict therefore rests on one full text. A statement of the result in the bodies of Morris–Ward, Hedlund or Shereshevsky–Afraimovich cannot be excluded, though the abstract and secondary accounts concern infinite-lattice entropy and conjugacy, not size identification. The prior record's qualifications stand. The technique is standard (counting, light cone, permutive injection). What may be new is the statement at K5's scope (known second-order rule over `ℤ/q`, product preparation with `s ≥ 2`, fixed finite window, cubic tori, all horizons) and the short derivation of F there. This verdict confers no status on F or G beyond what Stage 2 gives them.

***

## 5. What follows

Theorem development, Lean formalization, manuscript changes and Stage 3 stay deferred pending an owner decision. If full texts of Morris–Ward, Hedlund or Shereshevsky–Afraimovich become accessible, reading them would close the coverage gap. That would be a separate, owner-authorized step.

***

## 6. Review

One independent non-author review of `aa754b4b1b1c576d5bf7560317dc902b51a1e89f` returned CONFIRMED WITH CORRECTIONS (1 blocking, 3 non-blocking). This revision applies the blocking correction to §3.1 reason (i) (MOW §4E's growing configuration period, which is not a lower bound on the window record), the provisional wording of the verdict, the channel of the owner instruction, and the UEA file among the access attempts. The reviewer read MOW in full and confirmed its page citations, confirmed the Boyle–Maass §7 quotation and its citation (J. Math. Soc. Japan 52 (2000) 725–740), and could not reach the Morris–Ward full text either. `STAGE4-K5.md` cites Boyle–Maass as Trans. AMS 354 (2002); the J. Math. Soc. Japan citation here is the verified one.
