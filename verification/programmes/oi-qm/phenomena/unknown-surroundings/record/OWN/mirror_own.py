"""Own check of the mirror world (written from the description only). Lanes N, D move one cell per tick towards the observer at 0, lanes A, B away.
The observer keeps (n, d) one tick and sends them out in A, B. A mirror at height m moves up one cell every third tick; it exchanges the pair (A,B) just
arriving with two neighbouring cells of D. All cells random. Questions: is the step one-to-one; does EVERY past pair come back, again and again?"""
import random
L = 4000
def step(w):                                   # w: dict of lists + mirror position + phase; every operation is a shift or an exchange
    N, D, A, B, m, ph = w["N"], w["D"], w["A"], w["B"], w["m"], w["ph"]; o = w["o"]
    n, d = N.pop(0), D.pop(0); N.append(w["far"].pop()); D.append(w["far"].pop())        # far edge: fresh random cells of a longer start
    A.insert(0, o[0]); B.insert(0, o[1]); w["back"].append((A.pop(), B.pop())); w["o"] = (n, d)
    # in three ticks the mirror gains one cell, so two pairs catch it and four D cells pass it: exchanges at phase 0 (height m) and phase 2 (pair at m + 1)
    if ph != 1:
        k = m + (ph == 2); D[m], A[k] = A[k], D[m]; D[m + 1], B[k] = B[k], D[m + 1]
    m += ph == 2; w["m"], w["ph"] = m, (ph + 1) % 3
def start(seed, flip=None):
    r = random.Random(seed); R = lambda k: [r.randrange(2) for _ in range(k)]
    w = dict(N=R(L), D=R(L), A=R(L), B=R(L), o=(0, 0), m=6, ph=0, far=R(2 * L), back=[])
    if flip is not None: w["N"][flip] ^= 1
    return w
u, v = start(5), start(5, flip=37); seen = []
for t in range(2600):
    step(u); step(v)
    if u["o"] != v["o"]: seen.append(t)
print("one changed far message bit is met by the observer at ticks", seen)
