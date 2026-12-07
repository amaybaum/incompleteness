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
]

MIR = {'book/The-Incompleteness-of-Observation-FULL.md#9@L20': 'book/ch09-universality.md#4@L10'}
NL = ['papers/A.md#1@L1', 'papers/A.md#2@L3', 'papers/Main.md#5@L9',
      'book/The-Incompleteness-of-Observation-FULL.md#9@L20', 'book/ch09-universality.md#4@L10']
TRIG_OK = ''.join(f'{p}\tOK\n' for p in NL if not p.startswith('papers/A.md'))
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


def main():
    bad = 0
    for name, rows, failed, pending, revres, want in CASES:
        got = d.decide(rows, failed, pending, revres, EDGES)
        ok = got.startswith(want)
        bad += not ok
        print(f"{'pass' if ok else 'FAIL'}  {name}: {got}")
    for name, t5, want in T5CASES:
        got, _ = d.t5_status(t5, NL, MIR)
        ok = got == want
        bad += not ok
        print(f"{'pass' if ok else 'FAIL'}  {name}: {got}")
    print(f'{len(CASES) + len(T5CASES) - bad} of {len(CASES) + len(T5CASES)} cases pass')
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main())
