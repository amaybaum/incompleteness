#!/usr/bin/env python3
"""Tests of the decision rule (plan section 8) and the T5 control in rev4_decide.py, one case per branch.

Run: python3 -I rev4_decide_test.py   (prints one line per case and exits 0 iff every case passes)
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import rev4_decide as d  # noqa: E402

EDGES = [(a, b) for a, b, _ in d.IMPLIES]
PASS = {'layer0-a': 'ACCEPT', 'layer0-b': 'ACCEPT', 'layer0-c': 'ACCEPT'}


def row(i, c, need='-'):
    return {'id': i, 'class': c, 'need': need}


BASE = [row('r1', 'D'), row('r2', 'B', 'G'), row('r3', 'C', 'W2s'), row('o1', 'O', 'G0')]
CASES = [
    ('void: a failed control', BASE, ['T5'], [], PASS, 'OUTCOME: void'),
    ('pending: a control pending', BASE, [], ['T5'], PASS, 'OUTCOME: not rendered'),
    ('KEEP: an A row', BASE + [row('a', 'A', 'G')], [], [], PASS, 'OUTCOME: RECOMMEND-KEEP'),
    ('KEEP: an O row forces G', BASE + [row('o2', 'O', 'G')], [], [], PASS, 'OUTCOME: RECOMMEND-KEEP'),
    ('KEEP with U rows present', BASE + [row('a', 'A', 'G'), row('u', 'U')], [], [], PASS, 'OUTCOME: RECOMMEND-KEEP'),
    ('INCOMPLETE: a U row', BASE + [row('u', 'U')], [], [], PASS, 'OUTCOME: INCOMPLETE (U row u)'),
    ('INCOMPLETE: Layer-0 not passed', BASE, [], [], {'layer0-a': 'ACCEPT'}, 'OUTCOME: INCOMPLETE (Layer-0 b'),
    ('RETIRE: no A, A_X, U; O forces G0 only', BASE, [], [], PASS, 'OUTCOME: RECOMMEND-RETIRE'),
    ('WEAKEN strict: O forces FI-inf + W4', BASE + [row('o2', 'O', 'FI-inf + W4')], [], [], PASS,
     'OUTCOME: RECOMMEND-WEAKEN-TO-X with X = FI-inf + W4 (strict'),
    ('WEAKEN strict: strongest of W2s and W4 is W2s', BASE + [row('x1', 'A_X', 'W2s'), row('x2', 'A_X', 'W4')],
     [], [], PASS, 'OUTCOME: RECOMMEND-WEAKEN-TO-X with X = W2s (strict'),
    ('INCOMPLETE: incomparable FI-inf and W4', BASE + [row('x1', 'A_X', 'FI-inf'), row('x2', 'A_X', 'W4')],
     [], [], PASS, 'OUTCOME: INCOMPLETE (no condition among'),
    ('INCOMPLETE: X not implied by G, no P2', BASE + [row('x1', 'A_X', 'W5')], [], [], PASS,
     'OUTCOME: INCOMPLETE (X = W5 is not shown implied by G and no qualifying P2'),
    ('WEAKEN independent: X not implied by G, P2 accepted', BASE + [row('x1', 'A_X', 'W5')], [], [],
     dict(PASS, **{'weaken-P2': 'ACCEPT'}), 'OUTCOME: RECOMMEND-WEAKEN-TO-X with X = W5 (independent'),
    ('INCOMPLETE: FI-inf + W4 and W5 incomparable without an accepted implication',
     BASE + [row('o2', 'O', 'FI-inf + W4'), row('x1', 'A_X', 'W5')], [], [], PASS,
     'OUTCOME: INCOMPLETE (no condition among'),
]
# an accepted conjunctive implication (reviewer item implies:FI-inf + W4=>W5) makes FI-inf + W4 the strongest
CONJ = ('WEAKEN strict: accepted conjunctive implication FI-inf + W4 => W5',
        BASE + [row('o2', 'O', 'FI-inf + W4'), row('x1', 'A_X', 'W5')], [], [], PASS,
        'OUTCOME: RECOMMEND-WEAKEN-TO-X with X = FI-inf + W4 (strict')

MIR = {'book/The-Incompleteness-of-Observation-FULL.md#9@L20': 'book/ch09-universality.md#4@L10'}
NL = ['papers/A.md#1@L1', 'papers/A.md#2@L3', 'papers/Main.md#5@L9',
      'book/The-Incompleteness-of-Observation-FULL.md#9@L20', 'book/ch09-universality.md#4@L10']
TRIG_OK = ''.join(f'{p}\tOK\n' for p in NL if not p.startswith('papers/A.md'))
NL_FIXED = [p for p in NL if p != 'papers/A.md#1@L1']   # papers/A.md#1 reassigned after the review
NLB = ['papers/B.md#1@L1', 'papers/B.md#2@L3', 'papers/B.md#3@L5']   # a file outside the triggered set
T5CASES = [
    ('T5 absent: pending', None, 'pending'),
    ('T5 a misassignment: failed', 'offset\t0\npapers/A.md#1@L1\tMISASSIGNED\n', 'failed'),
    ('T5 no offset: pending', TRIG_OK, 'pending'),
    ('T5 sample checked, triggered files checked: green', 'offset\t0\n' + TRIG_OK + 'papers/A.md#1@L1\tOK\n', 'green'),
    ('T5 recheck file incompletely checked: pending',
     'offset\t0\nrecheck\tpapers/A.md\n' + TRIG_OK + 'papers/A.md#1@L1\tOK\n', 'pending'),
    ('T5 FULL paragraph covered by its chapter mirror: green',
     'offset\t0\npapers/A.md#1@L1\tOK\npapers/Main.md#5@L9\tOK\nbook/ch09-universality.md#4@L10\tOK\n', 'green'),
]
# (name, t5 text, nlist at the commit checked, nlist the sample was drawn from, expected state)
T5PIN = [
    ('T5 misassignment since reassigned, its file not yet fully OK: pending',
     'offset\t0\n' + TRIG_OK + 'papers/A.md#1@L1\tMISASSIGNED\n', NL_FIXED, NL, 'pending'),
    ('T5 misassignment since reassigned, its file fully OK: green',
     'offset\t0\n' + TRIG_OK + 'papers/A.md#1@L1\tMISASSIGNED\npapers/A.md#2@L3\tOK\n', NL_FIXED, NL, 'green'),
    ('T5 pinned sample stays fixed when the trace loses a paragraph: green',
     'offset\t1\npapers/B.md#2@L3\tOK\n', NLB[1:], NLB, 'green'),
    ('T5 the same check without the pin recomputes the sample: pending',
     'offset\t1\npapers/B.md#2@L3\tOK\n', NLB[1:], None, 'pending'),
    ('T5 misassignment still N: failed',
     'offset\t0\n' + TRIG_OK + 'papers/A.md#1@L1\tMISASSIGNED\n', NL, NL, 'failed'),
]


def main():
    bad = 0
    for name, rows, failed, pending, revres, want in CASES:
        got = d.decide(rows, failed, pending, revres, EDGES)
        ok = got.startswith(want)
        bad += not ok
        print(f"{'pass' if ok else 'FAIL'}  {name}: {got}")
    name, rows, failed, pending, revres, want = CONJ
    got = d.decide(rows, failed, pending, revres, EDGES + [('FI-inf + W4', 'W5')])
    ok = got.startswith(want)
    bad += not ok
    print(f"{'pass' if ok else 'FAIL'}  {name}: {got}")
    for name, t5, want in T5CASES:
        got, _ = d.t5_status(t5, NL, MIR)
        ok = got == want
        bad += not ok
        print(f"{'pass' if ok else 'FAIL'}  {name}: {got}")
    for name, t5, nl, snl, want in T5PIN:
        got, _ = d.t5_status(t5, nl, MIR, snl)
        ok = got == want
        bad += not ok
        print(f"{'pass' if ok else 'FAIL'}  {name}: {got}")
    for pv, want in (('ACCEPT', 'green'), ('REJECT', 'failed'), (None, 'pending')):
        got = d.p_status({} if pv is None else {'P': pv})
        ok = got == want
        bad += not ok
        print(f"{'pass' if ok else 'FAIL'}  P {pv}: {got}")
    n = len(CASES) + 1 + len(T5CASES) + len(T5PIN) + 3
    print(f'{n - bad} of {n} cases pass')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
