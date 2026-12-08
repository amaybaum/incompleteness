"""FINCAP-DEP trace (plan section 6): list hit paragraphs with stable identifiers.

Reads every file in scope with `git show BASE:path`, splits it into paragraphs
(maximal runs of non-blank lines), and reports each paragraph that contains a
term of plan section 6.1, matched case-insensitively.  A paragraph identifier
is `path#sha256(paragraph text)[:16]`; a repeated identical paragraph in one
file takes a suffix `.k` (k = 2, 3, ...) in file order.

Usage:
  trace_hits.py [--base SHA] [--json OUT] [--file PATH LOCALCOPY]
The --file option replaces the base text of PATH by a local file (MUT control).
"""
import hashlib, json, subprocess, sys

BASE = "3bc7a92607d793196d4be94d2a38f09d34bff0d4"
TERMS = ["(xv)", "Lemma 1", "finite-capacity", "finite capacity",
         "finitely many distinguishable", "finite distinguishab", "finite visible",
         "visible configuration space", "finite alphabet", "finite resolution",
         "\\mathcal{C}_V", "\\mathcal C_V", "n_V", "|\\mathcal{C}_V|", "Fintype V"]
OIBRIDGE = ["verification/lean-mathlib/OIBridge/Finiteness.lean",
            "verification/lean-mathlib/OIBridge/OIRealization.lean",
            "verification/lean-mathlib/OIBridge/BoundaryRank.lean"]


def git(*args):
    return subprocess.run(["git", *args], check=True, capture_output=True).stdout


def scope(base):
    names = git("ls-tree", "--name-only", "-r", base, "papers", "book",
                "verification/lean").decode().split("\n")
    out = []
    for n in names:
        if (n.startswith("papers/") or n.startswith("book/")) and n.endswith(".md"):
            out.append(n)
        elif n.startswith("verification/lean/") and n.endswith(".lean") and n.count("/") == 2:
            out.append(n)
    return sorted(out) + OIBRIDGE


def paragraphs(text):
    """Yield (first line number, paragraph text)."""
    lines = text.split("\n")
    cur, start = [], None
    for i, ln in enumerate(lines, 1):
        if ln.strip() == "":
            if cur:
                yield start, "\n".join(cur)
            cur, start = [], None
        else:
            if not cur:
                start = i
            cur.append(ln)
    if cur:
        yield start, "\n".join(cur)


def hits_in(path, text):
    terms = [t.lower() for t in TERMS]
    seen, out = {}, []
    for start, para in paragraphs(text):
        h = hashlib.sha256(para.encode()).hexdigest()[:16]
        k = seen.get(h, 0) + 1
        seen[h] = k
        pid = f"{path}#{h}" + (f".{k}" if k > 1 else "")
        low = para.lower()
        found = [TERMS[i] for i, t in enumerate(terms) if t in low]
        if found:
            out.append({"id": pid, "path": path, "line": start, "terms": found,
                        "head": para[:160].replace("\n", " ")})
    return out


def all_pids(text, path):
    seen, out = {}, []
    for _, para in paragraphs(text):
        h = hashlib.sha256(para.encode()).hexdigest()[:16]
        k = seen.get(h, 0) + 1
        seen[h] = k
        out.append(f"{path}#{h}" + (f".{k}" if k > 1 else ""))
    return out


def run(base=BASE, override=None):
    res = {"base": base, "terms": TERMS, "files": {}, "hits": []}
    for p in scope(base):
        if override and p == override[0]:
            text = open(override[1], encoding="utf-8").read()
        else:
            text = git("show", f"{base}:{p}").decode("utf-8")
        h = hits_in(p, text)
        res["files"][p] = len(h)
        res["hits"].extend(h)
    return res


if __name__ == "__main__":
    a = sys.argv[1:]
    base, out, override = BASE, None, None
    while a:
        if a[0] == "--base":
            base, a = a[1], a[2:]
        elif a[0] == "--json":
            out, a = a[1], a[2:]
        elif a[0] == "--file":
            override, a = (a[1], a[2]), a[3:]
        else:
            sys.exit("unknown argument " + a[0])
    r = run(base, override)
    for p, n in r["files"].items():
        if n:
            print(f"{n:5d}  {p}")
    print(f"{len(r['hits']):5d}  total hit paragraphs; files in scope {len(r['files'])}")
    if out:
        with open(out, "w", encoding="utf-8") as f:
            json.dump(r, f, indent=1, ensure_ascii=False)
            f.write("\n")
