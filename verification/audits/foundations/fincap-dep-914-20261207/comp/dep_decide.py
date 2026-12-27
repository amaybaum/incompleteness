"""FINCAP-DEP decision (plan sections 7 and 8).

Reads rows.json (rows and the assignment of every hit paragraph), re-runs the
trace of trace_hits.py, runs the controls K, T1-T5, HOM, MUT, DEC and P, and
prints the plan section 7 outcome only when every control is green.
Run from the repository root:  python3 -I <record>/comp/dep_decide.py
"""
import hashlib, json, os, re, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
REC = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import trace_hits as T

FOUND = "verification/audits/foundations/"
PRED = {  # predecessor Lean file, recorded SHA-256, out file
    "FinCapMin": ("fincap-min-914-20261206/lean/FinCapMin", "af9b599868c9104003159133924cf3a8c8dc7d8a40f295776f8073aca5b952df"),
    "FinCap2": ("fincap2-914-20261207/lean/FinCap2", "4a6c90263144b6ac35456f3e8024b62eb8b8d5ccacb650558012a55ba7f7872d"),
    "FinCap3": ("fincap3-914-20261207/lean/FinCap3", "66378d17b69dff8c7ecaa97cba1358c32746fe56de8ba4b4515dfd1f78fef868"),
    "FinCap4": ("fincap4-914-20261207/lean/FinCap4", "d384c4a0651345eba3bff4b42830571748b3a236923d41539bf89d629d1de4e9"),
}
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
FORBIDDEN = re.compile(r"\b(sorry|admit|native_decide)\b|^\s*axiom\s", re.M)
# witnessed implications (plan section 4): stronger -> weaker
CHAIN = ["XV", "FC3", "FC2", "FC1"]
IMPL = {(CHAIN[i], CHAIN[j]) for i in range(4) for j in range(i + 1, 4)}
IMPL |= {("WF-comb", "FS"), ("WF-comb", "FHs")}
SEEDS = ["I%d" % i for i in range(1, 21)]
A1_R = ["01", "02", "03", "04", "06", "07", "08", "09", "10", "11", "12", "13", "14", "15", "16",
        "17", "18", "19", "22", "23", "24", "25", "26"]
RECORD_ONLY = {  # A1-FCLASS claims stated only in verification records outside the trace scope
    "06": "nr1-near-return record NR-1.md l.69-105", "11": "REC-1.md l.43-70", "12": "NR-1.md l.155-183",
    "13": "NR-1.md l.237-255", "14": "NR-1.md l.293-333", "15": "NR-1.md l.335-390",
    "16": "P6-RECIPROCITY.md l.81-98", "17": "P6-RECIPROCITY.md l.20-39", "18": "P7-BOUNDARY-COUNT.md l.47-83"}
W0_A1 = {"01": "Lemma 1 (W0)"}
REMARK62 = {"stochastic-inverse lemma": ["R-I1a"], "readback lemma": ["R-I2a"],
            "equivalence of section 3.4 with its process and intervention dilations": ["R-I5f", "R-I5r", "R-I5pa", "R-I9"]}
HOM = [("papers/Main.md", 312), ("papers/Main.md", 334), ("papers/Main.md", 338),
       ("book/appendix-b-derivations.md", 64), ("book/appendix-b-derivations.md", 86), ("book/appendix-b-derivations.md", 90),
       ("book/The-Incompleteness-of-Observation-FULL.md", 5754), ("book/The-Incompleteness-of-Observation-FULL.md", 5776),
       ("book/The-Incompleteness-of-Observation-FULL.md", 5780),
       ("verification/lean-mathlib/OIBridge/BoundaryRank.lean", 2), ("verification/lean-mathlib/OIBridge/BoundaryRank.lean", 359)]


def git(*a):
    return subprocess.run(["git", *a], check=True, capture_output=True).stdout


def axioms_of(text):
    out = {}
    for m in re.finditer(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", text):
        out[m.group(1)] = {x.strip() for x in (m.group(2) or "").split(",") if x.strip()}
    return out


def para_map(base, path):
    text = git("show", f"{base}:{path}").decode()
    pids = T.all_pids(text, path)
    return list(zip(pids, T.paragraphs(text)))


def containing(pm, line):
    for pid, (start, para) in pm:
        if start <= line < start + para.count("\n") + 1:
            return pid
    return None


# ---------- decision rule (plan section 7) ----------
def reduce_conj(terms):
    """terms: list of frozensets (disjunctions). Drop a single-condition term implied by another."""
    terms = list(dict.fromkeys(terms))
    keep = []
    for t in terms:
        implied = len(t) == 1 and any(len(u) == 1 and u != t and (next(iter(u)), next(iter(t))) in IMPL for u in terms)
        if not implied:
            keep.append(t)
    return keep


def decide(rows, t_ok=True):
    cls = {r["id"]: r["cls"] for r in rows}
    if any(c == "X_g" for c in cls.values()):
        return ("KEEP", sorted(i for i, c in cls.items() if c == "X_g"))
    u = sorted(i for i, c in cls.items() if c == "U")
    if u or not t_ok:
        return ("INCOMPLETE", u + ([] if t_ok else ["T1-T5"]))
    w = [r for r in rows if r["cls"] == "W"]
    if w:
        cstar = reduce_conj([frozenset(r["conditions"]) for r in w])
        if any(t == frozenset(["XV"]) for t in cstar):
            return ("JOINTLY-XV", [r["id"] for r in w])
        if all(r.get("models_failing_xv") for r in w):
            return ("RESTATE-CANDIDATE", " AND ".join("(" + " OR ".join(sorted(t)) + ")" if len(t) > 1 else next(iter(t)) for t in cstar))
        return ("INCOMPLETE", ["no witness model for c*"])
    if all(c in ("N", "X_l") for c in cls.values()):
        return ("NOT-CONSUMED", [])
    return ("INCOMPLETE", [])


def dec_control():
    def R(i, c, conds=(), m=True):
        return {"id": i, "cls": c, "conditions": list(conds), "models_failing_xv": ["m"] if m else []}
    cases = [
        ([R("a", "X_g")], ("KEEP", ["a"])),
        ([R("a", "X_g"), R("b", "U")], ("KEEP", ["a"])),
        ([R("a", "W", ["WF"]), R("b", "W", ["FCR"])], ("RESTATE-CANDIDATE", "WF AND FCR")),
        ([R("a", "W", ["FC2"]), R("b", "W", ["FC1"])], ("RESTATE-CANDIDATE", "FC2")),
        ([R("a", "W", ["FSS", "WF"])], ("RESTATE-CANDIDATE", "(FSS OR WF)")),
        ([R("a", "N"), R("b", "X_l")], ("NOT-CONSUMED", [])),
        ([R("a", "U")], ("INCOMPLETE", ["a"])),
    ]
    res = [(decide(t), e) for t, e in cases]
    return all(a == e for a, e in res), res


def main():
    d = json.load(open(os.path.join(REC, "rows.json"), encoding="utf-8"))
    base, rows, asg = d["base"], d["rows"], d["assignments"]
    rid = {r["id"]: r for r in rows}
    ctl = {}
    # K
    ax = {}
    kmsg = []
    for unit, (stem, sha) in PRED.items():
        lean = git("show", f"HEAD:{FOUND}{stem}.lean")
        if hashlib.sha256(lean).hexdigest() != sha:
            kmsg.append(f"{unit}: lean digest differs")
        ax.update(axioms_of(git("show", f"HEAD:{FOUND}{stem}.out").decode()))
    own = open(os.path.join(HERE, "kernel_axioms.lean"), encoding="utf-8").read()
    if FORBIDDEN.search(own):
        kmsg.append("forbidden token in kernel_axioms.lean")
    op = os.path.join(HERE, "kernel_axioms.out")
    outp = open(op, encoding="utf-8").read() if os.path.exists(op) else ""
    if not outp.strip():
        kmsg.append("kernel_axioms.out missing or empty")
    if "error" in outp.lower():
        kmsg.append("error in kernel_axioms.out")
    ax.update(axioms_of(outp))
    for r in rows:
        for k in r["kernel"] + [m for m in r["models_failing_xv"] if re.match(r"^[A-Za-z][\w.]*$", m)]:
            if k not in ax:
                kmsg.append(f"{r['id']}: no axiom line for {k}")
            elif not ax[k] <= ALLOWED:
                kmsg.append(f"{r['id']}: {k} uses {sorted(ax[k] - ALLOWED)}")
    ctl["K"] = (not kmsg, kmsg or [f"{len(ax)} axiom lines read; every cited witness within {sorted(ALLOWED)}"])
    # T1 / T4: a fresh run of the trace
    tr = T.run(base)
    hits = {h["id"]: h for h in tr["hits"]}
    t1 = [f"unassigned {i}" for i in hits if i not in asg] + [f"assigned non-hit {i}" for i in asg if i not in hits]
    ctl["T1"] = (not t1, t1 or [f"{len(hits)} hit paragraphs, {len(asg)} assigned, per file equal"])
    ctl["T4"] = ctl["T1"]
    # T2
    kn = set()
    for r in rows:
        kn |= {k.split(".")[-1] for k in r["kernel"]}
    t2, pm_cache, cited = [], {}, set()
    for pid, v in asg.items():
        if v["kind"] != "S":
            continue
        p = v["path"]
        pm_cache.setdefault(p, dict((a, b[1]) for a, b in para_map(base, p)))
        for g in [pm_cache[p][pid]]:
            for ident in re.findall(r"`([A-Za-z_][\w'.]*)`", g):
                if ident.endswith(".lean") or "/" in ident or ident.endswith(".py") or "_probes" in ident:
                    continue
                cited.add(ident)
                if ident.split(".")[-1] not in kn:
                    t2.append(f"{pid}: {ident} maps to no row")
    ctl["T2"] = (not t2, t2 or [f"{len(cited)} backticked identifiers cited by S paragraphs, each mapped to a row"])
    # T3
    t3 = [f"seed {s} unmapped" for s in SEEDS if not any(s in r["seed"] for r in rows)]
    for a in A1_R:
        if not (any(a in r["a1"] for r in rows) or a in RECORD_ONLY or a in W0_A1):
            t3.append(f"A1-FCLASS {a} unmapped")
    t3 += [f"Remark l.62 consumer '{k}' unmapped" for k, v in REMARK62.items() if not all(x in rid for x in v)]
    ctl["T3"] = (not t3, t3 or ["seeds I1-I20, A1-FCLASS F3=R rows and Remark l.62 consumers mapped"])
    # T5
    t5f = os.path.join(REC, "T5-review.json")
    nuse = [i for i in sorted(asg, key=lambda i: (asg[i]["path"], asg[i]["line"])) if asg[i]["kind"] == "N-use"]
    sample = nuse[9::10]
    if os.path.exists(t5f):
        rv = json.load(open(t5f, encoding="utf-8"))
        bad = [i for i in sample if rv.get(i) != "confirmed"]
        ctl["T5"] = (not bad, bad or [f"reviewer confirmed {len(sample)} sampled N-use assignments"])
    else:
        ctl["T5"] = (False, [f"pending: reviewer sample of {len(sample)} N-use assignments (every tenth of {len(nuse)})"])
    # HOM
    hm = []
    hom_ids = set()
    for p, l in HOM:
        pid = containing(para_map(base, p), l)
        hom_ids.add(pid)
    for p in ("papers/SM.md", "papers/Substratum.md"):
        for pid, (s, para) in para_map(base, p):
            if "Lemma 1c" in para:
                hom_ids.add(pid)
    for pid in sorted(x or "None" for x in hom_ids):
        v = asg.get(pid)
        if not v or v["kind"] != "N-use" or "homonym" not in (v["reason"] or ""):
            hm.append(f"{pid}: {v and v['kind']}")
    ctl["HOM"] = (not hm, hm or [f"{len(hom_ids)} listed paragraphs, each N-use (homonym)"])
    # MUT
    text = git("show", f"{base}:papers/Main.md").decode()
    paras = list(T.paragraphs(text))
    hitset = {h["line"] for h in tr["hits"] if h["path"] == "papers/Main.md"}
    lines = text.split("\n")
    idx = next(i for i in range(len(paras) - 1) if paras[i][0] not in hitset and paras[i + 1][0] not in hitset)
    end = paras[idx][0] + paras[idx][1].count("\n")
    mut = "\n".join(lines[:end] + ["", "By Lemma 1 the alphabet is finite."] + lines[end:])
    with tempfile.NamedTemporaryFile("w", suffix=".md", delete=False, encoding="utf-8") as f:
        f.write(mut)
    tm = T.run(base, ("papers/Main.md", f.name))
    os.unlink(f.name)
    before = T.all_pids(text, "papers/Main.md")
    after = T.all_pids(mut, "papers/Main.md")
    new = [h["id"] for h in tm["hits"] if h["id"] not in hits]
    ok = (len(tm["hits"]) == len(tr["hits"]) + 1 and len(new) == 1 and new[0] not in asg
          and [x for x in after if x not in new] == before)
    ctl["MUT"] = (ok, [f"inserted after Main l.{end}; hits {len(tr['hits'])} -> {len(tm['hits'])}; new unassigned {new}"])
    # DEC
    ok, res = dec_control()
    ctl["DEC"] = (ok, [f"case {i + 1}: {a} (expected {e})" for i, (a, e) in enumerate(res)])
    # P
    pm = []
    a1f3 = {}
    for ln in git("show", f"{base}:{FOUND}a1-finiteness-classes-20261117/CLASSIFICATION.md").decode().split("\n"):
        c = [x.strip() for x in ln.split("|")]
        if len(c) > 8 and re.match(r"^(\d\d|U\d) ", c[1]):
            a1f3[c[1][:2]] = c[6]
    for r in rows:
        for a in r["a1"]:
            if r["cls"].startswith("X") and a1f3.get(a, "").startswith("N"):
                pm.append(f"{r['id']}: X while A1-FCLASS {a} F3 = N")
        for p in r["pred"]:
            if r["cls"].startswith("X") and p["verdict"] in ("W", "N"):
                pm.append(f"{r['id']}: X while {p['unit']} gives {p['verdict']} {p['cond']}")
    ctl["P"] = (not pm, pm or ["no row contradicts a predecessor verdict or an A1-FCLASS F3 entry"])
    # report
    for k in ["K", "T1", "T2", "T3", "T4", "T5", "HOM", "MUT", "DEC", "P"]:
        print(f"{k:4s} {'GREEN' if ctl[k][0] else 'RED'}")
        for m in ctl[k][1]:
            print("      " + m)
    counts = {}
    for r in rows:
        counts[r["cls"]] = counts.get(r["cls"], 0) + 1
    print("rows by class:", dict(sorted(counts.items())))
    prod = [r["id"] for r in rows if any(a1f3.get(a, "").startswith("R") for a in r["a1"]) and r["cls"] in ("W", "N")]
    prod += [r["id"] for r in rows if any(p["verdict"] not in ("W", "N") for p in r["pred"]) and r["cls"] in ("W", "N")]
    if all(v[0] for v in ctl.values()):
        o = decide(rows)
        print("OUTCOME", o[0], o[1])
        print("PRODUCTIVITY", "productive" if prod else "CONFIRMING", sorted(set(prod)))
    else:
        red = [k for k, v in ctl.items() if not v[0]]
        print("OUTCOME not printed: controls not green:", " ".join(red))


if __name__ == "__main__":
    main()
