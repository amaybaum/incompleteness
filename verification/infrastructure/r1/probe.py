"""Only the R1 synthetic pilot. An automatic, ordinary PR-run step."""
from pathlib import Path
import datetime as dt
import hashlib
import json
import os
import re
import resource
import sys
import tempfile
import time

here = Path(__file__).resolve().parent
sys.path.insert(0, str(here))
from guard import Meter, digest, hard, require
from control import controls

EXPECTED_PARENT = "9dddd49742d76290523112e0dec4d75ca5ff51fa"
EXPECTED_PRIOR = "7577d191d64c214db0fe18f1592e145168cf03b679d2792b7285ace9b586d5a5"
EXPECTED_PHASE = "clean"
BRANCH = "ci/qm-r1-metered-verification"
REPO = "amaybaum/incompleteness"
BASE = "e32ddbdb21bfc13af19d3c0856761958b3ad71fc"
TARGET = {"R1.debit": "R1Debit", "R1.combine": "R1Debit", "R1.allocation": "R1Pair"}
UNITS = ["R1Debit", "R1Pair"]
FY = ["R1Debit.lean", "R1Pair.lean", "Inventory.lean"]
BUNDLE = FY + ["guard.py", "control.py", "probe.py", "Toolchain.sha256"]
ALLOW = {"Quot.sound", "Classical.choice", "propext"}
PINS = {line.split()[1]: line.split()[0] for line in (here/"Toolchain.sha256").read_text().splitlines()}


def utc():
    return dt.datetime.now(dt.timezone.utc).isoformat()


def hashtext(text):
    return hashlib.sha256(text.encode()).hexdigest()


def bundle():
    ids = {f: digest(here/f) for f in BUNDLE}
    ids["verify.yml"] = digest(Path(".github/workflows/verify.yml"))
    return hashtext(json.dumps(ids, sort_keys=True)), ids


def admit(event, attempt, ticket, used, now):
    p = event["pull_request"]
    require(event["number"] == 2068 and event["sender"]["login"] == "amaybaum"
            and os.environ["GITHUB_ACTOR"] == "amaybaum"
            and os.environ["GITHUB_REF"] == "refs/pull/2068/merge", "identity")
    phase, head, source, expiry, previous = ticket.split()
    require(event["action"] in ("opened", "synchronize") and attempt == "1", "event")
    require(p["head"]["repo"]["full_name"] == REPO == p["base"]["repo"]["full_name"]
            and p["head"]["ref"] == BRANCH and p["base"]["ref"] == "main"
            and p["user"]["login"] == "amaybaum" and p["base"]["sha"] == BASE, "scope")
    require(phase in ("primary", "clean", "contingency") and head == p["head"]["sha"]
            and source == bundle()[0] and int(expiry) > now + 60, "binding")
    require((phase == "primary" and previous == "none" and event["action"] == "opened")
            or (phase != "primary" and event["action"] == "synchronize"
                and re.fullmatch("[0-9a-f]{64}", previous)), "parent")
    require(head not in used, "duplicate admission")
    require(event["before"] == EXPECTED_PARENT and event["after"] == head
            and previous == EXPECTED_PRIOR and phase == EXPECTED_PHASE, "series")
    used.add(head)
    return phase, previous


def inventory(text):
    entries = {}
    for line in text.splitlines():
        if line.startswith("R1|"):
            _, mod, name, raw = line.split("|", 3)
            require(name not in entries and TARGET.get(name) == mod, "extra/wrong local declaration")
            expr = json.loads(raw)
            require(isinstance(expr, str) and len(expr) > 10, "empty type")
            entries[name] = dict(module=mod, type=expr, type_sha256=hashtext(expr))
    require(set(entries) == set(TARGET), "missing declarations")
    for name, axs in re.findall(r"^'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)$", text, re.M):
        require(name in entries and "axioms" not in entries[name], "unexpected axiom row")
        values = [v.strip() for v in axs.split(",")] if axs else []
        require(set(values) <= ALLOW, "axiom")
        entries[name]["axioms"] = values
    require(all("axioms" in x for x in entries.values()), "missing axiom row")
    return entries


def receipt(q):
    require(q.get("schema") == 1 and q.get("result") == "pass", "status")
    require({"toolchain", "grant", "host", "ticket", "checkouts", "object_sha256",
             "worker_controls", "admission_controls", "inventory", "replayed", "pins"} <= q.keys(),
            "incomplete")
    require(q["toolchain"] == PINS and q["pins"] == bundle()[1]
            and q["host"]["RUN_ATTEMPT"] == "1" and q["host"]["JOB"] == "bridge"
            and q["prior"] == EXPECTED_PRIOR and q["phase"] == EXPECTED_PHASE
            and q["parent"] == EXPECTED_PARENT, "bad identity")
    require(set(q["inventory"]) == set(TARGET) and len(q["checkouts"]) == 2, "coverage")
    require(q["replayed"] == UNITS and set(q["object_sha256"]) == set(UNITS), "replay list")
    require(q["worker_controls"] == q["admission_controls"] == q["distribution_check"]
            == q["axiom_control"] == "pass", "missing control")
    jobs = ["deny","overflow","cancel"] + [n+"-"+k for n in ["first","fresh"] for k in
            ["version", "build-R1Debit","check-R1Debit","build-R1Pair","check-R1Pair","inventory"]]
    require([r["id"] for r in q["jobs"]] == jobs, "job sequence")
    limits = [1]*3 + [1,2,2,2,2,2]*2
    require(all(r["reaped"] and r["cpu_s"] <= r["reserved_s"] == lim+1
                and lim == r["cpu_hard_s"] for r,lim in zip(q["jobs"],limits)), "meter")
    require(all(r["exit"] == 0 and not r["reason"] for r in q["jobs"][3:]), "exit")


def refused(code, fn):
    try:
        fn()
    except RuntimeError as e:
        require(str(e) == code, f"wrong failure {e}")
        return
    raise RuntimeError("accepted invalid input")


def sources(files, pins):
    require(set(files) == set(FY), "missing import")
    require(all(hashtext(v) == pins[k] for k, v in files.items()), "source changed")


def main(out, meter):
    event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text())
    tickets = re.findall(r"^R1-ticket (.+)$", event["pull_request"]["body"], re.M)
    require(len(tickets) == 1, "ticket count")
    ticket = tickets[0]
    now = time.time()
    used = set()
    phase, prior = admit(event, os.environ["GITHUB_RUN_ATTEMPT"], ticket, used, now)
    out.update(phase=phase, prior=prior, ticket=ticket, head=event["pull_request"]["head"]["sha"],
               base=BASE, pins=bundle()[1], toolchain=PINS, replayed=[], diagnostics={},
               object_sha256={}, kernel="Lean v4.33.0", pilot_only=True)
    refused("duplicate admission", lambda: admit(event, "1", ticket, used, now))
    refused("event", lambda: admit(event, "2", ticket, set(), now))
    refused("binding", lambda: admit(event, "1", ticket, set(), now+7200))
    refused("status", lambda: receipt({}))
    refused("incomplete", lambda: receipt(dict(schema=1, result="pass")))
    expected = out["pins"]
    files = {f: (here/f).read_text() for f in FY}
    sources(files, expected)
    refused("missing import", lambda: sources({k:v for k,v in files.items() if k != FY[0]}, expected))
    refused("source changed", lambda: sources(dict(files, **{FY[0]: "altered"}), expected))
    out["admission_controls"] = "pass"
    base = Path.home()/".elan/toolchains/leanprover--lean4---v4.33.0"
    require(len(PINS) == 6 and all(digest(base/f) == s for f,s in PINS.items()), "distribution")
    out["distribution_check"] = "pass"
    require(resource.getrlimit(resource.RLIMIT_CPU)[1] == 2, "parent limits")
    out.update(run_author=os.environ["GITHUB_ACTOR"], event_sender=event["sender"]["login"],
               workflow_ref=os.environ["GITHUB_WORKFLOW_REF"], nonce=EXPECTED_PHASE+":"+out["head"],
               parent=EXPECTED_PARENT, pull=event["number"], actions_ref=os.environ["GITHUB_REF"],
               checkout=os.environ["GITHUB_SHA"], grant=dict(lean=34,other_workers=6,parent=3))
    out["checkouts"] = []
    for tag in ["first", "fresh"]:
        replica = dict(tag=tag, replayed=[], diagnostics={}, object_sha256={})
        out["checkouts"].append(replica)
        verify(replica, meter, base, expected, files, tag == "first")
    first, fresh = out["checkouts"]
    for key in ["inventory", "replayed", "object_sha256", "axiom_control"]:
        require(first[key] == fresh[key], "disagreement "+key)
        out[key] = first[key]
    out.update(result="pass", worker_controls=first["worker_controls"])
    receipt(out)
    for remove in ["toolchain", "grant", "host", "ticket", "checkouts", "object_sha256",
                   "worker_controls", "admission_controls", "inventory", "replayed", "pins"]:
        refused("incomplete", lambda: receipt({k:v for k,v in out.items() if k!=remove}))


def verify(out, meter, base, expected, files, first):
    with tempfile.TemporaryDirectory() as tmp:
        parent = Path(tmp)
        inputs = parent/"src"
        work = parent/"out"
        work.mkdir()
        inputs.mkdir()
        for name, value in files.items():
            (inputs/name).write_text(value)
        require(not list(work.iterdir()), "dirty output")
        if first:
            controls(meter, work)
            out["worker_controls"] = "pass"
        require(not list(work.iterdir()), "controls modified output")
        paths = ["/usr", "/lib", "/lib64", "/etc/ld.so.cache", "/dev/urandom", base, inputs]
        env = dict(LEAN_SYSROOT=str(base), LEAN_PATH=str(work), LEAN_NUM_THREADS="1",
                   LANG="C.UTF-8", HOME=str(work), TMPDIR=str(work))
        def run(key, seconds, exe, *argv):
            row, output = meter.run(out["tag"]+"-"+key, "lean", seconds, [str(base/"bin"/exe), *argv],
                                    work, env, paths)
            out["diagnostics"][key] = output[:6000]
            require(row["exit"] == 0 and not row["reason"], key)
            return output
        require("4.33.0" in run("version", 1, "lean", "--version"), "version mismatch")
        for mod in UNITS:
            dest = mod+".olean"
            run("build-"+mod, 2, "lean", "-j1", "-R", str(inputs), "-o", dest,
                str(inputs/(mod+".lean")))
            out["object_sha256"][mod] = digest(work/dest)
            text = run("check-"+mod, 2, "leanchecker", "-v", mod)
            require([a for a in text.splitlines() if a.startswith("replaying ")] ==
                    ["replaying "+mod], "unexpected replay scope")
            out["replayed"].append(mod)
        raw = run("inventory", 2, "lean", "-j1", "-R", str(inputs), str(inputs/FY[2]))
        out["inventory"] = inventory(raw)
        bad = re.sub(r"^'R1.debit' .*", "'R1.debit' depends on axioms: [sorryAx]", raw, flags=re.M)
        refused("axiom", lambda: inventory(bad))
        out["axiom_control"] = "pass"
        require(all(digest(inputs/f) == expected[f] for f in FY), "input mutation")
        require(all(digest(work/(m+".olean")) == out["object_sha256"][m] for m in UNITS),
                "object mutation")
        require(sorted(w.name for w in work.glob("*.olean")) == ["R1Debit.olean", "R1Pair.olean"],
                "extra object")


if __name__ == "__main__":
    start = time.monotonic()
    hard(resource.RLIMIT_CPU, 2)
    output = Path(os.environ["RUNNER_TEMP"])/"r1-receipt.json"
    ledger = Meter({"lean": 34, "other": 6}, isolated=True)
    q = dict(schema=1, start=utc(), result="incomplete", jobs=ledger.rows,
             host={k: os.environ.get("GITHUB_"+k) for k in
                   ("RUN_ID", "RUN_ATTEMPT", "SHA", "JOB", "EVENT_NAME", "WORKFLOW_SHA")})
    try:
        main(q, ledger)
    except BaseException as exc:
        q.update(result="fail", failure=str(exc)[:650])
        raise
    finally:
        u = resource.getrusage(resource.RUSAGE_SELF)
        q.update(end=utc(), wall_s=time.monotonic()-start, supervisor_user=u.ru_utime,
                 supervisor_system=u.ru_stime, unallocated=ledger.left)
        with output.open("x") as f:
            json.dump(q, f, indent=2)
