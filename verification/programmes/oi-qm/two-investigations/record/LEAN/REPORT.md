# LEAN: joint statements for the comparison of #2123 and #2117
Labels, Criterion, Shared, Contact: Lean 4.33 with Mathlib, no errors, no `sorry`, no `native_decide`, only the three usual axioms. x = "now", p = "before" of the record cell r. No statement on the card turned out false. Processor: 78 of 160 s.

| Statement | Lean name | Exact premises |
|---|---|---|
| **alpha = 0 or beta = 0** | `Labels.labels` | any finite set of cells, digits in any finite field; the start of the WHOLE world, r included, uniform on z0 + W with "everything paired to zero with W lies in W"; L1, L2 without common cells, both without r; labels are any functions of the digits in L1 and of those in L2, at the same moment as x, p; alpha, beta: means of label times a nontrivial character of x and of p |
| This premise on W holds if the known quantities A have zero mutual pairing and W contains everything paired to zero with A | `Labels.class_of_known` | any field |
| **alpha + beta <= 1 in size, for every finite mixture** | `Labels.labels_mix`; q = 2 with signs: `Labels.bits` | each kind of start with its own W, z0, L1, L2 and label functions of size <= 1; r and the two characters are common |
| Controls: alpha = 1 occurs; beta = 1 occurs | `alpha_one`, `beta_one` | q = 2, three cells, one known quantity each |
| **The premise doesn't hide the parity:** the product of the two label signs is read off r alone, with certainty | `parity_open` | q = 2; known: x + p + now(1) + now(2) = 0; labels now(1), now(2) |
| **"No common cell" is needed:** one other cell stores both labels, alpha = beta = 1 | `same_cell` | q = 2; known: now(1) = x and before(1) = p, zero mutual pairing |
| (i) E[aG] + E[bH] <= 1 + E[abGH]; with abs(E[abGH]) <= delta: <= 1 + delta | `Criterion.parity`, `parity_bound` | finite probability space, signs; G and H made in ONE run |
| (ii) alpha gamma + beta eta <= 1 + delta; two copies: alpha^2 + beta^2 <= 1 + delta | `Criterion.two_preparations`, `two_copies` | see below |
| (iii) `definite`: E[aX] + E[bP] <= 1 + delta | `Criterion.definite` | X, P definite signs in every run, abs(E[abXP]) <= delta. No joint reading assumed, but the bound is on the VALUES |
| Control: alpha = beta = 1 meets all premises of (ii) except hiding; delta = 1 | `Criterion.control` | labels = the digits, multiplying contact |
| **Two regions without a common cell that both give f(x, p): f depends on one a x + b p only, (a, b) not both 0** | `Shared.shared` | any field; any linear motion that keeps the pairing and is onto; W as above, containing all starts of r; f and the readouts arbitrary; one moment |
| The same for the additive rule at any time t | `Shared.additive_shared` | finite graph, symmetric links, at most one digit known per other cell |
| #2117 round 8: data after 2 steps = (1-x, p+v, u+x, 1-v), 16 inputs, all 4 switch settings | `Contact.both_ways` | rounded rule, q = 2, Z^3, exact start of `replay.py` |
| Switches (1,0), after 3 steps: ports (0, 1-(p+v), 1-(u+x), 1); hence x and p in one run if u, v are known | `Contact.opposite`, `known_partner` | same |
| Two more ones in the detector: ports (x, 1-(p+v), 1-(u+x), v), contact unchanged | `Contact.all_four` | same, switches (1,0) |

**What (ii) assumes.** (1) The two preparations are independent. (2) x(l), p(l) are the mean signs of X and P in SEPARATE experiments on run l. (3) After the contact ONE joint run gives both answers. (4) For EVERY pair of runs the mean of its X answer is x(l)x(m), and of its P answer p(l)p(m); averages alone aren't enough for this proof. (5) delta bounds abs(E[ab(c g)(d h)]) for this very run; the same bound for separate readings isn't enough.

**How the two investigations fit (from the statements above).** Within the class of `Labels`, alpha + beta <= 1 holds even where the parity is open. So a violation of #2117's linear bound (which needs alpha + beta > 1 + delta) never occurs there, for any delta >= 0, and also alpha^2 + beta^2 <= 1. The reason isn't parity hiding but where the labels are stored. With both labels in one other cell the scores reach 1 + 1, so it is a statement on separate storage, not on one observer who holds both. A qubit with two classical labels reaches 1/sqrt 2 each (#2117, QUOTED), more than any such mixture.

**Not proved.** Labels held at another moment than x, p; label cells including r; label regions with common cells beyond the control; infinite lattices for Labels and Shared. That real readers obtain x and p in the scores: `Labels` uses the digits themselves. The converse of `Shared` in general (single digits can be shared: `x_is_fact`, `p_is_fact` in the earlier Exclude.lean). The error terms of #2117, its history counts (ticks 5, 7) and its minimality scan.
