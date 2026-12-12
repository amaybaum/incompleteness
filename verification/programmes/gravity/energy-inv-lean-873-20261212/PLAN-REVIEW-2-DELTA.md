# Lean formalization plan (#873, ENERGY-INV core): delta check of the corrections

Reviewed: PLAN.md SHA-256 `786029fd13ff9ec8bd1e25b447e820560490ba367e96932cd889cee94f5711c3`, INVENTORY.md SHA-256 `1a6b076ac645526cf8b6bcfd33eebd4b03f4530c2511d06330ab908d67e655a4`, and the countercontrol check `c8_check.py`, against the first review. Same independent non-author reviewer.

**Verdict: ACCEPT WITH NITS.** Nothing blocks.

**Nit 6 (A-5 over any integral domain): correct.** The claim "beyond the paper's stated hypotheses but not beyond its proof" is true of CHECKPOINT-S2 §3.5: Step 2 uses only Cayley–Hamilton and det F̂ = 1, which hold over any commutative ring; Step 3 needs only that the Laurent ring is a domain (the plan avoids even that by using the adjugate in A-4); Step 4 needs only that the coefficient αⁿ of the monomials x_j^{±n} is nonzero, which holds in a domain when α ≠ 0. Primality of q is never used. A-5p as the corollary with K = ZMod p is right.

**Nit 7 (`NoEigenpattern` and B-9a): correct and well posed.** The predicate quantifies over every n ≥ 1, every y and every κ over ZMod q, with the dimension given explicitly; with q = 1 it holds trivially, and so does B-9a. The proof uses the hypothesis only at the pigeonhole step. A-2 (det F̂ = 1) holds for any α, so dropping `hd` and `hα` is sound. C-4, C-5 and C-8 each correctly name the case in which the hypothesis fails.

**Nit 8 (C-8): correct, and the check can fail.** Run read-only: `violations 0 total(0) 72 total(delta0) 70`, then `alpha=1 violations 165`. On paper, v′ = 2Σv − u ≡ u (mod 2) and u′ = v, so the total is conserved exactly; with 36 sites the totals are 72 and 70. The α = 1 run shows the check can detect a violation.

**Nit 10 (κ′ = 0): correct.** wrap κ = 0, and wrap is injective on the box of side r + 3 ≤ L, so κ = 0.

**Others: all applied.** Nits 1–5, 9 and 11–13.

**Remaining nit:** `c8_check.py` exits 0 whatever it finds. It should exit nonzero unless it finds 0 violations, totals of 72 and 70, and at least one violation at α = 1 (§A.44).

Disposition of the remaining nit (coordinating session, not the reviewer): applied; the revised `c8_check.py` (SHA-256 `7fb9366ad645562ffafd8e51bc76bd196440d17634618ccf659f818e48c70832`) prints PASS and exits 0, and exits 1 otherwise.
