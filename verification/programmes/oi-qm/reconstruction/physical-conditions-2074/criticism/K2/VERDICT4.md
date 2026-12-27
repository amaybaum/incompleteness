# VERDICT4 K2 (own proofs OWN4.md; exact checks chk5.py; C3.lean recompiled, clean)
6' = "given the hidden vector, Bob's click is independent of Alice's setting and outcome".
| No. | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K2.31 | CONFIRMED WITH CHANGE | f=c+u.n: reproved, needs neither continuity nor boundedness. **S<=2sqrt2 needs 6' (or the weaker form below).** My shared-noise world has only affine records of the vector, all silent, S=4; C3's line "extra hidden variables are averaged in" is where it slips through. Robust constant (d+1)s checked; the robust CHSH line needs 6' too. | paper; additivity Lean | Gleason/Busch/Gisin type, yes |
| K2.32 | CONFIRMED | Odd functions. "All records" are those the law allows: the product F0F1 is even and would reveal x, so the world must forbid recording both. | paper | elementary |
| K2.33 | CONFIRMED WITH CHANGE | Trichotomy reproved (k and -k count once). Last sentence only in the "exactly one" case: "**in that case** continuous silent records obey f=c+A cos(kt-t0)", one common k, not necessarily 1. In the rational case S=4 survives. Not continuous: almost everywhere. S<=2sqrt2 again needs 6'. | paper; hexagon Lean | don't know |
| K2.34 | CONFIRMED, can be STRENGTHENED | This is Gleason's theorem in R^3: for bounded f it holds everywhere, without continuity or measurability. The premise is his frame-function premise under another name. | paper (theirs: a.e.); everywhere from Gleason, memory | yes |
| K2.35 | CONFIRMED WITH CHANGE | Say: "Bob's click depends on (y,t) and on noise **independent of (x,t)**". 6' is not needed: noise may be shared with Alice, (t,noise) is then an ordinary local variable. Without the addition false: r,l fair, t=(r, l xor x), b=r xor y(t2 xor l): t silent, S=4 (exact). | paper + exact | yes |
| K2.36 | CONFIRMED WITH CHANGE | "Undisturbed" must mean **given Alice's setting and outcome** (as C3's PROOFS say, the sheet doesn't); total variation, averaged. If only per hidden vector: false. F_y=(z+-x)/2, shared noise: pair record exactly uniform for both x, e=0, S=4 (exact). If only on average: false in quantum theory itself. | paper; table step Lean | qualitatively yes |

## Is 6' needed, and can it be weakened?
- Needed: K2.31, K2.33 (its Bell bound) and K2.34 if used for Bell. Not needed: K2.32, K2.35 (only noise that x leaves alone), K2.36 (built into "given Alice's outcome").
- **It can be weakened, and to a silence condition.** Weak form 6w: "Any variable v that links Bob's click with Alice's outcome beyond n is such that the joint events (click, v) are records of Bob's laboratory too, and silent."
  Theorem: K2.31's ensembles, choosable with v independent of them, + 6w => S<=2sqrt2. Proof: apply K2.31 to every event "click and v in V": its probability is affine in n. Hence for almost every v the click probability given v is affine in n. In the Bell runs v and the mean vector given v are silent by the same records, so K2.5 gives S_v<=2sqrt2 for each v; average over v. []
  Test: in the shared-noise world the joint event (click, noise quarter) at y=1 does signal: 1/4,1/8,1/8,0 against 0,1/8,1/8,1/4 (exact). So 6w excludes that world.
- **Consequence.** If v fixes the click completely, the probability given v is 0 or 1 and affine, hence constant: the click doesn't depend on n, and S<=2. So under 6w plus the three-member choices, NO recordable variable may fix an informative click. The click is irreducibly random for every insider. This is a derived statement, not a premise.
- Price: v must be recordable in principle. A deterministic world may still have S=4 through a link variable no insider can ever record jointly with the click. Silence of records can't exclude that; only 6' does, by decree. So "silence of all records" alone does NOT give 2sqrt2 in deterministic worlds. That is the exact remaining gap.
- 6' in full isn't implied by 6w: noise with affine response per v may be shared, harmlessly.

## Overstatements in the C3 report
- "One combined condition gives both premises ... the bound 2sqrt2 DERIVED": only with 6' or 6w added.
- "The conserved-click theorem is no longer needed": right, but it is replaced by Gleason's premise plus the choice of the hidden space (circle, sphere), which already holds the geometry.

## Most serious objection
The three-member remote choice is steering, i.e. entanglement in use. Assuming it for all ensembles and forbidding signals is the known route to the quantum probability rule. The new part is K2.33 (one turned triple suffices).
## Labels
K2.31, 2.33, 2.34: sufficiency (representation of records). K2.32: counterexample. K2.35: no-go for an explanation. K2.36: necessity (disturbance e>=(S-2)/4). Enforcement: none shown.
