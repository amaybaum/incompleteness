# VERDICT4, critic K1 (K1.25 to K1.29; folder D3)
OWN4.md was fixed before D3 was opened. Checks: chk4.py. D3/Core.lean recompiled: no sorry, no added axioms.

| | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K1.25 | Statement REFUTED AS WORDED; author's theorem CONFIRMED | The sheet says "sources at two different places". Then P_11 may contain an extra lam*|<chi|phi>|^2: all listed premises hold (checked), but two sources both at place 2 click at place 1. The author's X4 covers equal places too. Write: "sources at m and n, **equal or different**, give clicks only at m and n". With that my proof and the author's agree line by line. Also: "**the total WEIGHT |phi|^2|chi|^2+v|<phi,chi>|^2 is unchanged by junctions**"; it isn't 1, and P isn't a probability per delivered pair unless v=0 or the fields are orthogonal | paper; identity symbolic | bosons/fermions/partial distinguishability: yes; this derivation: don't know |
| K1.26 | CONFIRMED | General settings recomputed: strengths (v,v,-1), one-each probability 1/2; Horodecki criterion gives 2sqrt(1+v^2) for the selected runs. The all-run value is optimal FOR THIS SCORING AND THESE fields. v=0 local for any phi, chi | paper; bound 2 for deterministic strategies in Lean | yes (Yurke-Stoler; Popescu-Hardy-Zukowski); formula in v: don't know |
| K1.27 | CONFIRMED | n_A(x)=2-n_B(y) for all x,y. Holds also for random local strategies (at a fixed hidden state two independent counts with a certain sum are each certain). Needs lossless counters | Lean (deterministic) | yes |
| K1.28 | CONFIRMED WITH CHANGE | Algebra correct. Add "**the probability of two or more carriers from a weak source is of second order in its strength**": Z2 constrains only k≠l, so pairs that always click together aren't excluded by it, and reading off the s^2t^2 term needs this. "So CHSH>2" also needs K1.26's premises: both one-carrier parts can be run together, free settings, separate labs | paper, symbolic | ingredients yes (Hong-Ou-Mandel, Glauber); as derivation: don't know |
| K1.29 | CONFIRMED, CAN BE STRENGTHENED | Author treats v=±1 by rank. For EVERY v: "both in A" has weight |phi_A|^2|chi_A|^2+v|<phi_A,chi_A>|^2. If it vanishes in both labs, either one source sits wholly in each lab, or (v=-1) the two fields are parallel in each lab. In all cases the pair is a PRODUCT: not merely "not maximally linked" but not linked at all. Exact argument; random test agrees. Two carriers, no selection, no further carriers | paper | yes (linear optics) |

## K1.28: which premise carries the result?
Notation of D3: Z1 fields add, Z2 pair counts depend on the total field only, Z3 separate places independent, Z4 grains.
1. Z2+Z3 are together exactly W_kl=|psi_k|^2|psi_l|^2: Glauber's factorised light field for pairs. The value v=1 is then just the cross term 2Re(...) of a product of two intensities.
2. **Is Z2 the boson rule in disguise? Given Z1, Z3, Z4: yes, logically.** The s^2t^2 term has cross term 2v by K1.25 and 2 by Z2, so for this term Z2 holds iff v=+1. Z2 is not weaker than v=+1; it is the same demand, moved from carrier pairs to steady sources.
3. What is gained is real but modest: Z2 refers to accessible counts only, can be tested without single carriers, and has a local world (classical waves). It explains nothing about WHY counters see one common field.
4. Z1 already does part of the work. "Fields of two different sources add" says that single clicks interfere between sources, hence that carriers of different sources can't be told apart. Labelled carriers (v=0) therefore fail Z1 as well as Z2; the REPORT names only Z2. I haven't settled whether Z1, Z3, Z4 alone force v=1.
5. Z4 carries the non-classical side: it removes the self-terms |phi_k phi_l|^2 and |chi_k chi_l|^2 that keep classical waves within the local bound. That statement is correct and is the valuable content: neither half violates Bell, both together do.
Suggested wording: "adding fields seen by source-blind counters, plus exact grains, is equivalent for two carriers to boson exchange, and excludes local hidden descriptions." Not: "derives the boson rule from waves and grains".

## Other remarks
- K1.25 takes the complex square rule and ALL unitary junctions from H; the constancy of v over places rests on that (the invariant must be 1 and SWAP). "The quantum bound is just nonnegative counts" holds inside this frame only.
- Loss threshold 4/(3+sqrt2)=0.906 recomputed: correct.
- Lean covers only counting lemmas; results 1, 2, 4, 5 are paper.

## Most serious objection
The complex square rule for one carrier plus source-blind detection is already two-carrier quantum optics except for one number. K1.25 shows this honestly (v stays free). Nothing in being an inside observer fixes v≠0, and v≠0 is exactly the needed non-classical fact.

## Labels
K1.25: representation and necessity (complete list with one free number). K1.26: v≠0 necessary and sufficient for two-source experiments of this kind. K1.27: auxiliary, necessity. K1.28: sufficiency; Z2 equivalent to v=+1 given the rest. K1.29: no-go. Enforcement: none.
