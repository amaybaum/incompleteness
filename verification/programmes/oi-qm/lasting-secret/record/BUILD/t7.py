# order of two far turns; where the reserve digit comes from; own stocks for the pair
from w import *
for n in (2, 3):
    seen = {blank(n)}; todo = [blank(n)]
    while todo:
        p = todo.pop()
        for a in acts(range(n)):
            q = info(p, a, n)[0]
            if q not in seen: seen.add(q); todo.append(q)
    dif = tot = 0; own = far = 0
    for p in seen:
        x0 = 0
        for x in range(2 ** n):
            if all((r[0] // 2) == par(r[2] & x) for r in p if r[1] == 0):
                for y in range(2 ** n):
                    if red(y, V(p)) != y: continue
                    s = (p, x, y)
                    dif += do(do(s, ('H', 0), n), ('H', 1), n) != do(do(s, ('H', 1), n), ('H', 0), n); tot += 1
                    for a in range(n):
                        t = do(s, ('H', a), n); own += (t[2] ^ s[2]) >> a & 1; far += (t[2] ^ s[2]) & ~(1 << a) != 0
    print('cells', n, ': two turns in the other order end elsewhere in', dif, 'of', tot, '| a turn changes the reserve at the turned cell', own, ', at other cells', far, 'of', tot * n)
sa, sb, k = 5, 5, 0                   # own stocks, each end takes from its own and returns to its own
while sa: sa -= 1; sb += 1; k += 1
print('pair with own stocks of 5, turned a then b, always: stock of a empty after', k, 'rounds, b holds', sb)
