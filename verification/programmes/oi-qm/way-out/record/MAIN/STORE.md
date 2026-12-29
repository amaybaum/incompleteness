# Point 4, coordinator: a simple local store (16:16 UTC, before the first returns; follows sealed note B)
## Results first
1. **A simple store exists on paper, by a published theorem.** Hidden digits stay in place and are never changed. Each use, the environment brings fresh digits that nobody could predict but everybody may see afterwards.
2. **Then observers may hold far more than the store:** up to about N^2/25 bits against N hidden bits, for an exponential number of uses (Raz 2016, Theorem 1 and its encryption remark, read in the text, proof not checked). Not a constant ratio.
3. **Price:** a flow of N fresh, unpredictable, public digits per use. That is disorder, not secrecy. Order (clean cells) is still needed too.

## The law
- Store: a line of N cells (X_j, P_j), out of reach except at its exit. P uniform at the start.
- A helper (x_h, p_h) with x_h = 0 and known p_h runs along the line once. At site j it meets a public cell a_j brought fresh by the environment: p_h += a_j P_j, X_j -= a_j x_h. A shift chosen by a fact: one-to-one, local, the same at every site, and the kind of gate that keeps the limit (N6/N8 Theorem J).
- At the exit the helper kicks the record as the stream cell of N8 did. Then it leaves with the a_j.
- Honest use never needs P and never changes it. Noise in X does nothing; noise in P changes the secret, which honest use doesn't need.

## What is quoted
Raz, "Fast learning requires good memory" (arXiv 1602.05161), q=2: P uniform, a_t uniform and fresh, b_t = a_t.P. Any algorithm with at most cN^2 memory bits (c < 1/20) that sees m <= 2^(alpha N) samples finds P with chance O(2^(-alpha N)). Text, lines 147-156: by the extractor property, an attacker with less than N^2/25 bits can't predict the next b with more than exponentially small advantage, for fewer than exponentially many uses. Several observers with distributed records are one algorithm with the sum of their memories, so the bound covers them.

## Program (MAIN/raz.py, 0.2 s; small sizes, illustration only, no proof)
| N | fixed schedule known beforehand, ONE running digit (control) | fresh a, attacker keeps k equations: share right over 4N uses |
|---|---|---|
| 12 | first dependent output predicted 1.000 | k=3: .501, 6: .508, 9: .554, 12: .875 |
| 16 | 1.000 | k=4: .500, 8: .502, 12: .524, 16: .875 |
- The control reproduces Lean `linear_store_breaks`: with coefficients known beforehand a single running digit suffices. **Fresh public coefficients are what defeats this few-digit attack:** the combination needed depends on digits that don't exist yet.

## Limits, hard
- **The fresh digits must come from somewhere.** In a deterministic world they are part of the state and must be uncorrelated with every observer's memory until used. Making them from a small hidden seed doesn't help: generators that fool bounded-memory machines need seeds of about memory x log(time) (Nisan; from memory, not checked), more than the store. So this moves the question to the environment: it must supply order AND disorder, and neither needs to be secret.
- Observers must not choose the a_j and must not read the helper half way: a prefix of length 1 shows P_1. The interior of the store must be out of reach, as before.
- Only q=2 and exactly uniform a are covered by the quoted theorem. Biased a or other q: later work exists (Garg, Raz, Tal 1708.02639, matrices with extractor property), not checked for this case.
- Observers with about N^2 bits break it after about N uses (row k=N above). The constants are weak: c < 1/20, alpha small, so the guarantee only bites for large N.
- Exactly uniform kicks become "nearly uniform to small observers": the limit holds up to an error of about (uses) x 2^(-alpha N).
- **Look-ahead is not covered.** The quoted theorem shows each a_t together with b_t. If observers can read the a_j on their way in, long before use, they know coefficients in advance. With N+1 of them stored (about N^2 bits) the one-running-digit attack works. Whether look-ahead with less memory helps is open; the safe premise is that the a_j are unreadable until their use.
