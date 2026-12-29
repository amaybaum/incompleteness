# Standing supply under the released rule (written before the run)
F(y,x)=(x, A x - y) mod q on Z^d, w((a,b),(a',b')) = a.b' - b.a' is kept by F.
Question: is there a start whose known quantities all commute, and that keeps a known quantity inside a fixed box for ever?
Plan. q prime, N = q^k. Then F^N + F^-N = A(x^N) is a combination of shifts by N. So the shifts by N Z^d together with F generate, over the shifts by N, a module spanned by F^s, s = -N+1..N.
A local quantity u is a "standing supply" iff w(u, shift_{Nn} F^s u) = 0 for all n and s = 0..N. This is a finite check.
Prediction A: with full translation invariance (N=1) none for d>=2, one for d=1 (gliders).
Prediction B: for d=2 some N = q^k allows it (count of quadratic conditions about (N+1)(2b/N)^2, variables 2 b^2). Search q=2 (N=2,4,8), q=3 (N=3,9).
Control: evolve u for more steps than N (up to 3N) and check that everything still commutes. Failure: control not zero, or no hit for N <= 8.
