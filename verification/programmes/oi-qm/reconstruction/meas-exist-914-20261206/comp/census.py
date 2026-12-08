"""MEAS-EXIST Step 0 census (plan section 4): records on `main` and open Issues that use
"unsourced", "producer" or "NOT PASSED".

Usage, from the repository root: python3 <this file> <main commit>  (expected output census.out
for commit 2f8544bbd283031068d58b85402967915ad7ea9e).

For each record directory under verification/ with a hit, the script quotes its first stop line
(the first line matching 'first (missing|unsupported|absent|outstanding|executing|physical|
unresolved)' or 'STOPPED' or 'first stop', else the first hit) and attaches mechanical keyword
tags; repository links in a quoted line are shortened to commit:path. The tags are a first pass
for the blind reviewer's classification (plan Step 0), not a classification: F = origin or
supply of a configuration, law or resource; T = measure or typicality; a = another law, external
or private access; b = execution, retention or read.
The open-Issue part reads census_issues.json, a snapshot of the REST search API.
"""

import json
import os
import re
import subprocess
import sys

TERMS = re.compile(r"unsourced|producer|not passed", re.I)
STOP = re.compile(r"first (missing|unsupported|absent|outstanding|executing|physical|unresolved|"
                  r"stop)|STOPPED|first overall", re.I)
TAGS = [
    ("F", re.compile(r"producer|produc|source of|sourc|supply|supplied|origin|preparer|factory|"
                     r"bank|precursor", re.I)),
    ("T", re.compile(r"measure|typical|prior|\bmu\b|μ|selection principle|law selection", re.I)),
    ("a", re.compile(r"external|another law|different rule|imported|private|laboratory|"
                     r"billiard|Fredkin", re.I)),
    ("b", re.compile(r"retain|retention|persist|read|record|clock|timing|execut|hold", re.I)),
]
MEASURE = re.compile(r"prepar|ready|readiness|record|read|measure|observer|apparatus|controller|"
                     r"detector|request|herald|access|retention|memory|latch", re.I)

# record directories reached by an inventory item (plan section 3), by path fragment
INVENTORY = {
    "controller-preparation-1-20261108": "4", "native-preparation-source-1-20261110": "5",
    "native-interaction-source-2-20261110": "6", "repeatable-measurement-feasibility": "15",
    "diffusion-readiness": "15", "o-acc-native-record": "15", "o-acc2": "15",
    "native-apparatus-source": "15", "physical-source-hypotheses": "15", "accrec": "15/11",
    "native-later-operand": "15", "native-preparation-quantum-behaviour": "16",
    "native-producer-capture-marker": "16", "two-path-interference": "16",
    "organized-preparation": "16", "access-detection-erasure": "16", "hobs-": "16",
    "a1-": "17", "physical-coupling-pc1": "18", "measurement-record-formation": "18",
    "physical-law-selection-1059": "18", "pair-operation-source": "19",
    "prep-regress-1": "20/24", "readiness-budget": "20", "native-producer-2": "24/25",
    "sourcing-criteria-audit": "audit", "qcon-1794": "1", "observer-foundations": "2",
    "oi-qm-ext-1": "4-6 (sources)", "physical-controller-20261107": "4 (context)",
    "geiger-muller-recovery": "15 (applies SC-04)", "observer-access-20261106": "24 (applies SC-03)",
}
ISSUE_INV = {866: "21", 1147: "8", 1794: "1/23", 914: "9-14", 1363: "15", 1059: "18",
             868: "19", 1324: "17", 1325: "17", 1329: "17", 1330: "17", 1334: "17",
             1342: "17", 1597: "FORM", 1735: "FORM", 1062: "FORM", 1236: "15 (SC-18)",
             1032: "10", 1031: "8/9"}


GHLINK = re.compile(r"https://github\.com/[\w.-]+/[\w.-]+/(?:blob|tree)/([0-9a-f]{7,40})/")


def unlink(text):
    """Quote repository links as commit:path, so that the census output carries no long URL."""
    return GHLINK.sub(lambda m: m.group(1)[:12] + ":", text)


def recdir(path):
    parts = path.split("/")
    return "/".join(parts[:-1]) if len(parts) > 1 else path


def main(commit):
    r = subprocess.run(["git", "grep", "-n", "-i", "-I", "-E", "unsourced|producer|not passed",
                        commit, "--", "verification"], capture_output=True, text=True, check=True)
    hits = {}
    for line in r.stdout.splitlines():
        _, path, ln, text = line.split(":", 3)
        hits.setdefault(recdir(path), []).append((path, int(ln), unlink(text.strip())))
    rows = []
    for d in sorted(hits):
        hs = hits[d]
        stop = next((h for h in hs if STOP.search(h[2])), hs[0])
        tags = "".join(t for t, rx in TAGS if rx.search(stop[2])) or "-"
        inv = next((v for k, v in INVENTORY.items() if k in d), "")
        meas = bool(MEASURE.search(" ".join(h[2] for h in hs)))
        rows.append((d, len(hs), stop, tags, inv, meas))
    print(f"census commit {commit}")
    print(f"record directories with a hit: {len(rows)}; hit lines: {sum(r[1] for r in rows)}")
    print(f"  reached by an inventory item: {sum(1 for r in rows if r[4])}")
    print(f"  not reached, measurement-interface vocabulary present: "
          f"{sum(1 for r in rows if not r[4] and r[5])}")
    print(f"  not reached, no measurement-interface vocabulary: "
          f"{sum(1 for r in rows if not r[4] and not r[5])}")
    print()
    for d, n, (path, ln, text), tags, inv, meas in rows:
        q = text if len(text) <= 220 else text[:217] + "..."
        print(f"[{inv or ('-' if not meas else 'NOT IN INVENTORY')}] {d} ({n} lines) tags={tags}")
        print(f"    {os.path.basename(path)}:{ln}: {q}")
    print()
    here = os.path.dirname(os.path.abspath(__file__))
    iss = json.load(open(os.path.join(here, "census_issues.json"), encoding="utf-8"))
    print(f"open Issues matching a term (snapshot {iss['fetched']}): {len(iss['issues'])}")
    for it in iss["issues"]:
        inv = ISSUE_INV.get(it["number"], "")
        tags = "".join(t for t, rx in TAGS if rx.search(it["title"])) or "-"
        meas = bool(MEASURE.search(it["title"]))
        print(f"  #{it['number']} [{inv or ('-' if not meas else 'NOT IN INVENTORY')}] "
              f"tags={tags} terms={','.join(it['terms'])}: {it['title']}")


if __name__ == "__main__":
    main(sys.argv[1])
