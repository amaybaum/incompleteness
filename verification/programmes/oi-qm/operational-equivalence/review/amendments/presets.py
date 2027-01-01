"""Opposition adjudication over direct stock. No external random sampler."""
import json
from collections import Counter

if not __debug__:
    raise ValueError("enable checks")


def rows():
    for n in range(8192):
        q = (n & 1) + (n >> 12) * 2048
        p = (n >> 1) & 2047
        yield (p, q)


def trial(s, tick, previous, bit, assign, value):
    x, y = s[1] & 1, s[0] & 1
    records = []
    p, q = s
    for t in range(15):
        if t == tick:
            m = 1 << bit
            before = p if previous else q
            toggle = ((m & before) if assign else 0) ^ (m * value)
            if previous:
                p ^= toggle
            else:
                q ^= toggle
        records.append((q >> 9) & 1)
        shifted = (q << 12) | q
        p, q = q, p ^ (4095 & ((shifted >> 1) ^ (shifted >> 11)))
    assert x == records[3] ^ records[9]
    if assign:
        if previous:
            assert y == records[2] ^ records[10] ^ value
        else:
            assert y == records[4] ^ value
    return tuple(records[tick:tick+12]), y


answers = {}
for tick, prev, bit in ((2, True, 0), (3, False, 8)):
    for absolute in (False, True):
        for k in (0, 1):
            c = Counter(trial(s, tick, prev, bit, absolute, k) for s in rows())
            logs = {z for z, _ in c}
            correct = sum(max(c[z, 0], c[z, 1]) for z in logs)
            assert correct == (8192 if absolute else 4096)
            answers[f"{'p0' if prev else 'q8'} {'set' if absolute else 'xor'} {k}"] = {
                "starts": sum(c.values()), "logs": len(logs), "best_Y_hits": correct
            }
print(json.dumps(answers, indent=2, sort_keys=True))
