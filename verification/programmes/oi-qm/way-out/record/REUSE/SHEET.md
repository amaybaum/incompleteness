# SHEET (before the first program), REUSE, way out
Law FLY: sites of Z^3. Light cells (visible g, hidden h) in 6 directions, one site per tick, never stop. Bodies (fact c, pair x,p, kind) move at most one site every second tick (phase bit). Contact only if exactly one body and one light cell share a site: K: c+=x, p<->h; T: the same, then (x,p)->(p,-x); M (mirror): light turned back. Light with light: nothing.
Expect:
E1 one-to-one: random crowds forward and back, 0 faults.
E2 a cell sent up from o is caught by a body at sideways distance r, height a, phase f exactly if a>=0 and r <= floor((a+f)/2); from behind (a<0) never. ALL CASES in a box by search over all walks.
E3 all bodies in a ball r0 at t=0: a cell once outside the ball r0+t/2 never meets a body again (random crowds with mirrors): 0 cases. CONTROL one mirror outside: returns.
E4 one record, all contents: with nobody ahead p stays fully open; a T-body anywhere on the line ahead names p; mirror at distance H gives it back after 2H ticks; ring of length L: after L ticks.
E5 lifetime with memory R(t)=R0+alpha t in Theorem C: alpha=0 exponential in N, alpha>0 linear, about (N-3R0)/(3 alpha).
Refuted if: any fault in E1, one case off in E2, one return in E3, p open in the catches or closed without them in E4.
