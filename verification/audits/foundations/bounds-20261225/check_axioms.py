#!/usr/bin/env python3
"""Compile the four Lean files of this record and compare them with expected.json.

Usage: python3 check_axioms.py            compile each file with `lean -j1` and compare
       python3 check_axioms.py --self-test  test the comparison on fixed inputs; runs no Lean

A file passes only if its SHA-256 is the recorded one, Lean exits with status 0, no line of the output
mentions `sorry` or an error, and the printed axiom reports are exactly the recorded theorems with
exactly the recorded axioms. Any other axiom, a missing report or an extra report fails.
"""
import hashlib
import json
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
WITH = re.compile(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]")
NONE = re.compile(r"'([^']+)' does not depend on any axioms")


def full(name):
    """A file that opens the namespace `Classical` prints `choice` for `Classical.choice`."""
    return 'Classical.choice' if name == 'choice' else name


def reports(out):
    got = [(m[1], sorted(full(x.strip()) for x in m[2].split(','))) for m in WITH.finditer(out)]
    return got + [(m[1], []) for m in NONE.finditer(out)]


def compare(entry, allowed, sha, code, out):
    """The list of faults; empty means that the file passes."""
    bad = []
    if sha != entry['sha256']:
        bad.append('SHA-256 differs from the recorded one')
    if code != entry['exit']:
        bad.append(f'exit status {code}')
    if re.search(r'\bsorry\b|\berror\b', out):
        bad.append('the output mentions sorry or an error')
    got = reports(out)
    if len(got) != len({n for n, _ in got}):
        bad.append('a theorem is reported twice')
    if dict(got) != entry['axioms']:
        bad.append('the axiom reports differ from the recorded ones')
    if any(a not in allowed for _, ax in got for a in ax):
        bad.append('an axiom outside the allowed three')
    return bad


def self_test():
    al = ['Classical.choice', 'Quot.sound', 'propext']
    e = {'sha256': 'h', 'exit': 0, 'axioms': {'a': ['Quot.sound', 'propext'], 'b': [], 'c': ['Classical.choice']}}
    good = "'a' depends on axioms: [propext,\n Quot.sound]\n'b' does not depend on any axioms\n'c' depends on axioms: [choice]\n"
    cases = [(('h', 0, good), True), (('x', 0, good), False), (('h', 1, good), False),
             (('h', 0, good.replace('propext', 'sorryAx')), False),
             (('h', 0, good + "warning: declaration uses 'sorry'\n"), False),
             (('h', 0, good.split('\n', 2)[2]), False),
             (('h', 0, good + "'d' does not depend on any axioms\n"), False),
             (('h', 0, good + "'b' does not depend on any axioms\n"), False), (('h', 0, ''), False)]
    ok = all((compare(e, al, *c) == []) == want for c, want in cases)
    print('self-test:', 'pass' if ok else 'FAIL', f'({len(cases)} cases)')
    return 0 if ok else 1


def main():
    with open(os.path.join(HERE, 'expected.json'), encoding='utf-8') as f:
        exp = json.load(f)
    present = sorted(x for x in os.listdir(os.path.join(HERE, 'lean')) if x.endswith('.lean'))
    failed = present != sorted(exp['files'])
    if failed:
        print('FAIL the files present are not the recorded ones')
    version = subprocess.run(['lean', '--version'], capture_output=True, text=True).stdout.strip()
    print(version)
    if f"version {exp['lean']}," not in version:
        print('FAIL another version of Lean')
        failed = True
    for name, entry in exp['files'].items():
        path = os.path.join(HERE, 'lean', name)
        with open(path, 'rb') as f:
            sha = hashlib.sha256(f.read()).hexdigest()
        run = subprocess.run(['lean', '-j1', path], capture_output=True, text=True)
        out = run.stdout + run.stderr
        print(out)
        bad = compare(entry, exp['allowed_axioms'], sha, run.returncode, out)
        print('FAIL' if bad else 'PASS', name, f'{len(reports(out))} axiom reports', '; '.join(bad))
        failed = failed or bool(bad)
    return 1 if failed else 0


if __name__ == '__main__':
    sys.exit(self_test() if '--self-test' in sys.argv[1:] else main())
