SHEET-1 (D13). Paper results fixed before the runs. Rule x'' = G(S) - x, S = sum of 2d neighbours. "E" real, additive, finite range.
1. d >= 2, values in Z, differences of G generate Z: E exists iff G affine, or G(s) = a for all s != d a (one defect). Defect law: E = sum (-1)^n [ y_n (Sp)_n - d a (y_n - p_n) ].
2. d = 1: G(s) = clip(s,-B,B) keeps E = sum_n max(|A-C|, |A+C| - 2B), A = y_{n-1}+y_{n+1}, C = p_n+p_{n+2}; G = -clip keeps max(|A-C|,|A+C|+2B). Real: exp F(A) = (P e^{A/2}+Q e^{-A/2})/(Q e^{A/2}+P e^{-A/2}), G = -F, E = sum log[Q cosh((A-C)/2)+P cosh((A+C)/2)].
3. Values in Z/3 (S mod 3): d = 2 none for every G that isn't constant; d = 1 G(s)=s has some.
4. Values mod q, S of representatives (OI's finite rule floor((s+1)/3)): d >= 2, q >= 5: none for ANY window.
Tests: T1 direct check of 2 on random rings; same E in form for clip in d = 2 must fail. T2 defect law in d = 1,2,3, control: defect at the wrong place must fail. T3 exact ranks (mod a large prime) for 3 with L-shaped windows (6 values), uniform and staggered; constant G is the positive control (must give some), G=s in d=1 too. T4 rank for 4 with q = 5, d = 2, 4-value windows.
Shown wrong: any violation in T1/T2; any extra quantity in T3 (d=2, G not constant) or T4.
