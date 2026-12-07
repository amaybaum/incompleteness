#!/usr/bin/env python3
"""cited_list.py: identifiers cited by the manuscripts or the Lean-to-manuscript census registry.

REV-III census, plan section 4 (C1): the transitive closure of inverse-dependent use is reported for
declarations cited by the registry or the manuscripts. This script lists every code-span identifier
(text in single backticks matching a Lean identifier) in `papers/*.md`, `book/*.md` and every string
of `verification/lean-manuscript-census.json`. The census metaprogram (`lean/Census.lean`) matches
the list against declaration names by full name or by last component.

Usage, from the repository root or with --root:  python3 -I cited_list.py [--root DIR] > cited.txt
"""
import glob
import json
import os
import re
import sys

IDENT = re.compile(r"`([A-Za-z_][A-Za-z0-9_'.₀₁₂]*)`")


def strings(x):
    if isinstance(x, str):
        yield x
    elif isinstance(x, dict):
        for k, v in x.items():
            yield k
            yield from strings(v)
    elif isinstance(x, list):
        for v in x:
            yield from strings(v)


def main():
    root = '.'
    if len(sys.argv) == 3 and sys.argv[1] == '--root':
        root = sys.argv[2]
    found = set()
    files = sorted(glob.glob(os.path.join(root, 'papers', '*.md')) +
                   glob.glob(os.path.join(root, 'book', '*.md')))
    if not files:
        sys.exit('no manuscript files found under ' + root)
    for f in files:
        with open(f, encoding='utf-8') as fh:
            found.update(IDENT.findall(fh.read()))
    with open(os.path.join(root, 'verification', 'lean-manuscript-census.json'), encoding='utf-8') as fh:
        reg = json.load(fh)
    for s in strings(reg):
        found.update(IDENT.findall(s))
        # supersession keys and values are bare identifiers
        if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_'.₀₁₂]*", s):
            found.add(s)
    for name in sorted(found):
        print(name)


if __name__ == '__main__':
    main()
