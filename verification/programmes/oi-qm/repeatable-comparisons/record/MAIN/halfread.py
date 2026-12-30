"""Can a digit d that stands at a site now be read if every other cell has at most ONE known digit? Reader knows: the before-digit of a neighbour cell j,
the now-digits of j's other five neighbours (each cell half-known, as #2123 asks). One tick later j shows F(now) - before(j)."""
import itertools
F={'additive':lambda n:n%2,'rounded':lambda n:((n+1)//3)%2}
for name,f in F.items():
    good=[k for k in range(6) if f(k)!=f(k+1)]            # k = number of ones among the other five
    print(name,'- d is shown exactly if the other five known digits hold k ones, k in',good,'of 0..5')
print('used: one known digit per cell (before of j; now of five others); unknown: now of j, before of the others, both digits of the site with d')
