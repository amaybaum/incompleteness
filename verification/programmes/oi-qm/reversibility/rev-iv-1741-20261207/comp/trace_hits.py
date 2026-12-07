"""REV-IV (#1741), plan section 7: list the hit paragraphs of the corpus-wide trace.

Usage: python3 -I trace_hits.py REPO [--text DIR]

Reads every `.md` file under `papers/` (subdirectories included), `book/*.md` and
`verification/lean/*.lean` at the text base with `git show`, splits each file into paragraphs
(maximal runs of non-blank lines), and lists each paragraph that matches a term of plan section 7.1.
Identifier: `<path>#<paragraph index>@L<first line>`. With `--text DIR` it also writes each file's
hit paragraphs in full to DIR, for reading; that output is not part of the record.
"""
import hashlib
import re
import subprocess
import sys

BASE = "3bc7a92607d793196d4be94d2a38f09d34bff0d4"

# REV-III's C2 list (its plan, C2), then the additions of REV-IV plan section 7.1.
REV3 = [
    r"bijecti", r"injectiv", r"reversib", r"invertib", r"permutation", r"eventual image",
    r"finite order", r"recurrence time", r"koopman", r"doubly stochastic", r"counting measure",
    r"counting law", r"unitar", r"information-conservation", r"liouville", r"measure-preserving",
    r"\(REV\)", r"\(NR\)", r"\(IP\)", r"\(IL\)", r"lemma 3",
]
ADD = [
    r"reversible realization", r"information conservation", r"\(A2\)", r"deterministic bijection",
    r"time-revers", r"t-invarian", r"unistochastic", r"permutation matrix", r"poincar[eé] recurrence",
    r"recurrence cycle", r"\\varphi\^\{-1\}", r"φ⁻¹", r"φ\^\{-1\}",
]
TERMS = REV3 + ADD
RX = [(t, re.compile(t, re.IGNORECASE)) for t in TERMS]
RX3 = re.compile("|".join(REV3), re.IGNORECASE)


def git(repo, *args):
    return subprocess.run(["git", "-C", repo, *args], check=True, capture_output=True).stdout


def files(repo):
    names = git(repo, "ls-tree", "-r", "--name-only", BASE, "papers", "book",
                "verification/lean").decode().split("\n")
    out = []
    for n in names:
        if n.startswith("papers/") and n.endswith(".md"):
            out.append(n)
        elif n.startswith("book/") and n.count("/") == 1 and n.endswith(".md"):
            out.append(n)
        elif n.startswith("verification/lean/") and n.count("/") == 2 and n.endswith(".lean"):
            out.append(n)
    return sorted(out)


def paragraphs(text):
    lines = text.split("\n")
    paras, cur, start = [], [], None
    for i, ln in enumerate(lines, 1):
        if ln.strip():
            if not cur:
                start = i
            cur.append(ln)
        elif cur:
            paras.append((start, cur))
            cur = []
    if cur:
        paras.append((start, cur))
    return paras


def main():
    repo = sys.argv[1]
    textdir = sys.argv[sys.argv.index("--text") + 1] if "--text" in sys.argv else None
    total_p = 0
    per_file = []
    rows = []
    line_hits_rev3 = {}
    for f in files(repo):
        raw = git(repo, "show", f"{BASE}:{f}").decode("utf-8")
        line_hits_rev3[f] = sum(1 for ln in raw.split("\n") if RX3.search(ln))
        hits = []
        for idx, (start, lines) in enumerate(paragraphs(raw)):
            body = "\n".join(lines)
            ts = [t for t, rx in RX if rx.search(body)]
            if ts:
                pid = f"{f}#{idx}@L{start}"
                dig = hashlib.sha256(body.encode()).hexdigest()[:12]
                hits.append((pid, dig, ts, body))
        if hits:
            per_file.append((f, len(hits)))
            total_p += len(hits)
            for pid, dig, ts, body in hits:
                rows.append(f"{pid}\t{dig}\t{','.join(ts)}")
            if textdir:
                with open(f"{textdir}/{f.replace('/', '__')}.txt", "w", encoding="utf-8") as fh:
                    for pid, dig, ts, body in hits:
                        fh.write(f"=== {pid} [{','.join(ts)}]\n{body}\n\n")
    print(f"BASE {BASE}")
    print(f"TERMS {len(TERMS)}")
    md = [f for f in line_hits_rev3 if f.endswith('.md')]
    outside = [(f, n) for f, n in line_hits_rev3.items() if f.endswith('.md') and f != 'papers/Main.md' and n]
    print(f"REV3-LINES outside-Main {sum(n for _, n in outside)} files {len(outside)} Main {line_hits_rev3.get('papers/Main.md', 0)}")
    print(f"FILES-WITH-HITS {len(per_file)}")
    print(f"HIT-PARAGRAPHS {total_p}")
    for f, n in per_file:
        print(f"FILE {f} {n}")
    for r in rows:
        print(f"PARA {r}")


if __name__ == "__main__":
    main()
