# LIMIT, card 3: weaker premises for the theorem of card 2
**Independence can be dropped for many alike cells in random order. "One of a kind" can't be excluded by a law that is the same everywhere; the start has to do it.** Class as in card 2. b = (x, p, y): averages of a cell; |b| <= 1 is the quantum limit.
## 1. Random order instead of independence
**The coordinator's guess is right (PROVED for endlessly many alike cells, any order equally likely).** Such cells are a mixture of independent alike ones (QUOTED from memory: de Finetti's theorem, also for no-signal worlds; needs that separate questions fix the whole).
- *Way 1:* ask many cells separately first; that singles out any part of the mixture. Two further cells asked "all opposite?" then give a chance (1-|b|^2)/4 averaged over this part alone. So no part lies outside |b| <= 1.
- *Way 2:* ask pairs only this question and count **yes and no**. All counts having chances >= 0 forces t = (1-|b|^2)/4 >= 0 in every part (Hausdorff's moment theorem). "All yes" alone isn't enough.
- **Finite number N, mixture of alike cells:** the weight w of parts with |b|^2 >= R falls exponentially: w/(1-w) <= max_t t(1-t)^(N/2-1) / (a(1+a)^(N/2-1)), t <= 1/4, a = (R-1)/4 (PROVED). For R = 2 (S = 4): 0.18 for N = 8, 0.04 for 16, 0.0016 for 32.
- **But a finite random order needn't be such a mixture:** one strong cell at an unknown place among N blank ones is allowed. Its share is only 1/N, yet it is there.
## 2. One of a kind
- The same law everywhere, and even a start without a marked place, don't exclude it: see the last line. Contacts can't make a strong cell from quantum cells. So it is purely a matter of the start.
- **Sufficient start:** each place is filled independently by the same rule, or endless random order as in 1. OI has the same law at every site; its start conditions (FIT, table 3) contain neither. So this would be a **new** premise.
- **Blank cells, noisy or not, don't limit a strong cell at all** (r = 1 stays; PROVED, they are mixtures of simple pictures). Only cells stronger than r' = 1/2, themselves "between x and p", do: r x r' <= 1/2. With r' = 0.6: r <= 0.833 beside one or two copies, 0.831 beside three (ALL CASES of simple questions). With very many copies the limit should fall to 0.707 for every r' > 1/2 (QUOTED from memory: distilling of such cells, Bravyi-Kitaev, Reichardt).
## 3. Which sets of cells fit together?
- Turned cells belong to the set too. If any two cells of a set K may occur together, also two alike ones, then |b| <= 1 at once: **K lies in the ball, and every subset of the ball works** (PROVED; everything is then quantum). So the ball is the *largest* choice, not the only one. Simple cells alone (the octahedron) are smaller, and S stays at 2.
- For *two different* sets there are many choices: a cube corner (x, p, y all definite) lives beside the whole octahedron, but not beside a second corner. Only alikeness singles out the ball.
- So 2.83 is a ceiling here. That cells reach the ball's surface between x and p isn't explained.
## 4. Ordinary digits, exactly
**PROVED:** n alike independent cells give one joint answer the chance [(1+y)^n + (1-y)^n - (x+p)^n - (x-p)^n] / 2^(n+1), n even. For n without limit it is >= 0, with x, p, y exchanged as well, **exactly when each cell has definite digits x, p and y = x+p (or everywhere its opposite)**. Test: 20,000 random cells; none of 9,803 allowed ones excluded, 10,196 of 10,197 others caught by at most 512 copies.
- **So with many alike independent cells of one kind, plus blank cells, the law decides the number: S <= 2 for ordinary digits, S <= 2.83 for the quantum rule,** for *every* link made by simple contacts and for ever. With random order (endless) the same holds.
- Not covered: several kinds of cells in the ordinary law when one kind is of the opposite sort (open); links present at the start; questions between x and p in the ordinary law.
- Difference in effort: quantum needs two alike cells, ordinary digits many (S limit reached only as n grows).
Forecasts (hashed first): all four right. f.py; about 16 of 150 processor seconds in all. First run stopped on an overflow, repaired.
