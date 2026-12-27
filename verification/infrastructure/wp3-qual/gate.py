"""WP-3 proof-free gate or approved fixture. Rendered inline, no PR checkout."""
import base64
import hashlib
import json
import os
from pathlib import Path
import re
import resource
import signal
import sys
import tempfile
import time
import urllib.request
import zlib

# A qualification caller is separately inspected by the sole off-run issuer.
# No data from an investigator selects the controller, limits or entry point.
CONFIG = None  # replace with the registered phase in the tools workflow
REPO = "amaybaum/incompleteness"
BRANCH = "ci/qm-r1-metered-verification"
API = "https://api.github.com/repos/" + REPO + "/"
TOKEN = os.environ.pop("WP_READ")
TEMP = Path(os.environ["RUNNER_TEMP"])
record = {"schema": "wp3-v1", "started": time.time(), "result": "deny", "jobs": []}


def need(condition, message):
    if not condition:
        raise ValueError(message)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def get(path, size=300000):
    request = urllib.request.Request(API + path, headers={
        "Authorization": "Bearer " + TOKEN, "Accept": "application/vnd.github+json",
        "User-Agent": "WP3-limited-read", "Cache-Control": "no-cache"})
    with urllib.request.urlopen(request, timeout=12) as response:
        need(response.url == API + path, "unexpected redirect")
        result = response.read(size + 1)
        need(len(result) <= size, "response too large")
        return json.loads(result)


def take(item, expected, directory):
    need(item == expected, "wrong activation")
    need(int(time.time()) + 60 < expected["expires"], "expired")
    # First attempt, one hosted job id and its host-issued unique runner identity.
    # Another invocation on the same runner cannot reuse this immutable spend.
    marker = directory / ("wp3." + str(expected["run"]) + ".spent")
    with marker.open("xb") as f:
        f.write(json.dumps(expected, sort_keys=True).encode())
        f.flush()
        os.fsync(f.fileno())


def check_job():
    e = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_bytes())
    pr = e["pull_request"]
    need(e["action"] == "synchronize" and e["number"] == 2068, "event")
    need(e["sender"]["id"] == pr["user"]["id"] == 7273571 and
         os.environ["GITHUB_ACTOR"] == "amaybaum", "actor")
    need(pr["head"]["repo"]["full_name"] == pr["base"]["repo"]["full_name"] == REPO
         and pr["head"]["ref"] == BRANCH and pr["base"]["ref"] == "main"
         and e["before"] == CONFIG["parent"] and e["after"] == pr["head"]["sha"], "ancestry")
    need(os.environ["GITHUB_JOB"] == "wp3" and os.environ["GITHUB_RUN_ATTEMPT"] == "1"
         and os.environ["GITHUB_REF"] == "refs/pull/2068/merge", "attempt or ref")
    runner = os.environ["RUNNER_NAME"]
    run = int(os.environ["GITHUB_RUN_ID"])
    job = [j for j in get(f"actions/runs/{run}/attempts/1/jobs?per_page=100", 2500000)["jobs"]
           if j["name"] == "WP3 restricted qualification" and j["status"] == "in_progress"]
    need(len(job) == 1 and runner == job[0]["runner_name"] == "GitHub Actions " + str(job[0]["runner_id"]),
         "ambiguous hosted identity")
    merge = os.environ["GITHUB_SHA"]
    commit = get("git/commits/" + merge)
    parents = [p["sha"] for p in commit["parents"]]
    need(commit["sha"] == merge and len(parents) == 2 and parents[1] == e["after"], "parent pair")
    return dict(run=run, attempt=1, job=job[0]["id"], runner=runner,
                base=parents[0], event_base=pr["base"]["sha"],
                head=e["after"], merge=os.environ["GITHUB_SHA"], **CONFIG["ticket"])


def admit(key):
    record["key"] = key
    prefix = "WP3 activation " + str(key["run"]) + "\n\n```json\n"
    for _ in range(46):
        comments = get("issues/2068/comments?per_page=100", 2500000)
        need(len(comments) < 100, "comment pagination")
        matches = [c for c in comments if c["user"]["id"] == 7273571 and c["body"].startswith(prefix)]
        if matches:
            need(len(matches) == 1, "duplicate approval")
            c = matches[0]
            need(c["created_at"] == c["updated_at"] and c["user"]["login"] == "amaybaum"
                 and c["body"] == prefix + json.dumps(key, sort_keys=True) + "\n```", "approval fields")
            identified = json.loads(c["body"].splitlines()[3])
            take(identified, key, TEMP)
            record["approval"] = [c["id"], sha(c["body"].encode())]
            try:
                take(identified, key, TEMP)
            except FileExistsError:
                record["replay"] = "denied"
            else:
                raise ValueError("reused")
            return
        time.sleep(5)
    raise ValueError("no live activation")


def fetch(pin, target):
    ref, path, expected = pin
    item = get("contents/" + path + "?ref=" + ref)
    need(item["type"] == "file" and item["path"] == path and item["encoding"] == "base64", "file")
    raw = base64.b64decode(item["content"])
    need(sha(raw) == expected, "source pin")
    target.write_bytes(raw)


def gate_controls(meter, scratch):
    import control
    # One extra synthetic job exercises the kernel hard limit itself.
    src = ("import signal,resource\n"
           "assert resource.getrlimit(resource.RLIMIT_CPU)==(1,1)\n"
           "signal.signal(signal.SIGPROF, signal.SIG_IGN)\n"
           "print('hard-limit',flush=True)\nwhile True: pass")
    row, msg = meter.run("hard", "other", 1, [sys.executable, "-I", "-S", "-c", src],
                         scratch, {}, ["/usr", "/lib", "/lib64", "/etc/ld.so.cache"])
    need(msg.strip() == "hard-limit" and row["exit"] == -signal.SIGKILL
         and not row["reason"] and 0.9 <= row["cpu_s"] < 2, "hard CPU enforcement")
    need(meter.left["other"] == 6, "control budget")
    control.controls(meter, scratch)


def main():
    cap = CONFIG["parent_cpu"]
    need(resource.getrlimit(resource.RLIMIT_CPU) == (cap, cap), "no outer limit")
    os.sched_setaffinity(0, {min(os.sched_getaffinity(0))})
    signal.alarm(min(420, max(1, CONFIG["ticket"]["expires"] - int(time.time()) - 5)))
    need(sha(json.dumps(CONFIG["pins"], sort_keys=True).encode()) == CONFIG["ticket"]["pins"], "manifest")
    key = check_job()
    admit(key)
    with tempfile.TemporaryDirectory(dir=TEMP) as tmp:
        tools = Path(tmp)
        for name, pin in CONFIG["pins"].items():
            need(re.fullmatch(r"[A-Za-z0-9_.-]+", name) and not name.startswith("."), "path")
            selected = key['head'] if pin[0] == 'ADMITTED_HEAD' else pin[0]
            need(re.fullmatch(r'[a-f0-9]{40}', selected), 'input revision')
            fetch([selected, pin[1], pin[2]], tools / name)
        record['fetched'] = {n: sha((tools / n).read_bytes()) for n in CONFIG['pins']}
        sys.path.insert(0, str(tools))
        import guard
        meter = guard.Meter(dict(other=key["worker"], lean=key["lean"]), isolated=True)
        record.update(jobs=meter.rows, remaining=meter.left)
        scratch = tools / "scratch"
        scratch.mkdir()
        if key["phase"] == "gate":
            gate_controls(meter, scratch)
            record["worker_policy"] = "fork and network denial, shared thread CPU stop, cancellation"
        else:
            need(key['phase'] in ('primary','clean'), 'unapproved phase')
            import qualify
            qualify.run(record, tools, meter)
        need(all(v == 0 for v in meter.left.values()), "incomplete ticket set")
    record["result"] = "pass"


def publish():
    own = resource.getrusage(resource.RUSAGE_SELF)
    kids = resource.getrusage(resource.RUSAGE_CHILDREN)
    record.update(ended=time.time(), own=[own.ru_utime, own.ru_stime],
                  children=[kids.ru_utime, kids.ru_stime])
    raw = json.dumps(record, sort_keys=True).encode()
    data = base64.b64encode(zlib.compress(raw, 6)).decode()
    parts = [data[i:i+3600] for i in range(0, len(data), 3600)]
    need(0 < len(parts) <= 8, "receipt overflow")
    for i, part in enumerate(parts):
        print(f"::notice title=WP3::WP3v1.{sha(raw)}.{i}.{len(parts)}.{part}", flush=True)


try:
    main()
except BaseException as exc:
    record.update(result="deny", error=(type(exc).__name__ + " " + str(exc))[:360])
finally:
    publish()
sys.exit(0 if record["result"] == "pass" else 1)
