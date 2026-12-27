#!/usr/bin/env python3
"""REV-IV-C (#1741), plan section 3.3, the textual screen behind control (W) for row DEP-R24-RIGID.

Screened text: the DEP-R24-RIGID part of lean/RevIVC.lean (sections `Rigid` and `RigidModels`; the
(S) block, section `RigidS`, is excluded as the plan provides), with comments removed, and the
statements (the text before the first `:=`) of every OIBridge declaration that part names, read from
the OIBridge modules at the kernel base 4a2c1d9b through `git show`.

Screened patterns: `≃` (so `S ≃ S` and `S ≃ᵐ S`), `Equiv.Perm` over anything but the readout
alphabet `V`, `Function.Injective`, `Function.Surjective`, `Function.Bijective`, `Injective`,
`Surjective`, `Bijective`, and `.symm` or `⁻¹` (not the preimage `⁻¹'`) applied to `T`, to a model map
(`rT`, `gT`) or to an iterate of one. `Eq.symm` and `Ne.symm` on propositions (a hypothesis name
followed by `.symm`) are not screened.

Self-test: the screen must pass on the file as committed and fail on a copy that reintroduces
`T.symm` in section `Rigid`. The screen supplies evidence to the reviewer, who records (W) for the
row in comp/controls_u.tsv; this script writes no control state.

Usage: python3 -I rigid_screen.py   (inside the repository checkout)
"""
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
LEAN = os.path.join(HERE, '..', 'lean', 'RevIVC.lean')
BASE = '4a2c1d9bbffd72e13936fa194c1f607e90854a0e'
MODS = ['ObservableRigidity', 'MeasuredReciprocity', 'RecurrenceHorizon', 'Reciprocity', 'CausalReadback',
        'StochasticInterface', 'HiddenMemory']
MAPS = r'(?:T|rT|gT)'
PATTERNS = [
    ('equivalence type', re.compile(r'≃')),
    ('permutation of the carrier', re.compile(r'Equiv\.Perm\s+(?!V\b)')),
    ('injectivity, surjectivity or bijectivity', re.compile(r'\b(?:Function\.)?(?:Injective|Surjective|Bijective)\b')),
    ('inverse of the map or an iterate', re.compile(
        r'(?:\b' + MAPS + r'\b|\(\s*' + MAPS + r'\^\[[^\]]*\]\s*\))\s*(?:\.symm\b|⁻¹(?!\'))'
        r'|\bEquiv\.symm\s+' + MAPS + r'\b|\b' + MAPS + r'\^\[[^\]]*\]\s*⁻¹(?!\')')),
]


def strip_comments(t):
    t = re.sub(r'/-.*?-/', ' ', t, flags=re.S)
    return re.sub(r'--[^\n]*', '', t)


def region(text):
    def sect(name):
        i = text.index(f'section {name}\n')
        j = text.index(f'end {name}\n', i)
        return text[i:j]
    return sect('Rigid') + '\n' + sect('RigidModels')


def declarations():
    decl = {}
    for m in MODS:
        p = subprocess.run(['git', 'show', f'{BASE}:verification/lean-mathlib/OIBridge/{m}.lean'],
                           capture_output=True, text=True)
        if p.returncode != 0:
            raise SystemExit(f'cannot read module {m} at {BASE}')
        src = strip_comments(p.stdout)
        for d in re.finditer(r'^(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+|protected\s+|private\s+)*'
                             r'(?:theorem|lemma|def|abbrev|structure|class)\s+(\S+)(.*?)(?=:=|\bwhere\b|^\S)',
                             src, re.M | re.S):
            decl.setdefault(d.group(1).split('.')[-1], []).append((m, d.group(1), d.group(2)))
    return decl


def screen(text, decl):
    reg = strip_comments(region(text))
    hits = []
    for name, pat in PATTERNS:
        for m in pat.finditer(reg):
            hits.append(f'file: {name}: {reg[max(0, m.start() - 30):m.end() + 10]!r}')
    used = sorted({w for w in re.findall(r'[A-Za-z_][A-Za-z_0-9\.]*', reg)
                   if w.split('.')[-1] in decl})
    for w in used:
        for mod, full, stmt in decl[w.split('.')[-1]]:
            for name, pat in PATTERNS[:3]:
                for m in pat.finditer(stmt):
                    hits.append(f'statement {mod}.{full}: {name}: {stmt[max(0, m.start() - 30):m.end() + 10]!r}')
    return hits, used


def main():
    with open(LEAN, encoding='utf-8') as fh:
        text = fh.read()
    decl = declarations()
    hits, used = screen(text, decl)
    print(f'OIBridge declarations named in the screened part ({len(used)}): {", ".join(used)}')
    print(f'unmodified file: {len(hits)} hits')
    for h in hits:
        print('  ' + h)
    i = text.index('section Rigid\n')
    j = text.index('\n', text.index('variable', i))
    mutant = text[:j + 1] + '\ndef fwdBack (T : S ≃ S) : S → S := T.symm\n' + text[j + 1:]
    mhits, _ = screen(mutant, decl)
    print(f'copy with T.symm reintroduced in section Rigid: {len(mhits)} hits')
    for h in mhits:
        print('  ' + h)
    ok = not hits and bool(mhits)
    print(f'screen: {"pass" if ok else "FAIL"} (unmodified file {"passes" if not hits else "fails"}; '
          f'mutated copy {"fails" if mhits else "passes"})')
    return 0 if ok else 2


if __name__ == '__main__':
    sys.exit(main())
