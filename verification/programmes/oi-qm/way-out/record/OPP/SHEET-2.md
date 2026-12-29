# OPP N9 card 2 sheet, before raz2.py. GF(2), P of N bits, use t gives kick b_t = a_t.P.
Q1 a recycled with period K (finite world brings the a-cells back): K bits of memory predict every kick from use K+1 on. Control fresh a: 1/2.
Q2 look-ahead (future a readable, again and again): one running bit + clock predicts use N+1 exactly; coefficients from the read-only stream. Control: coefficients fixed before the a's are seen: 1/2.
Q3 a of weight 1 (biased source): N bits of memory learn P after about N ln N uses, then every kick. Control uniform a, same N bits: about 1/2.
Q4 a chosen or replaced by observers: 1 bit. Helper caught between kick and masked second pass: kick digit at once.
Q5 masked waste plus all public a's, observers with one stored equation: about 1/2 (nothing beyond Raz's samples).
Run 1: look-ahead gave .65, a fault of my program: a kernel vector without the target use (then I guessed). Fix: target use N+9, coefficients that express it by the N+8 earlier ones. Expect 1.
