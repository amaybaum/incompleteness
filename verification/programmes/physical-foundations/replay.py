"""Replay every Lean file and every program of these six records in temporary copies.

    python3 replay.py --lean <path to the Lean 4.33.0 binary> [--jobs 4] [--record 06]

Expected last line: "38 Lean files, 73 programs, 19 stored outputs: ALL PASS"; with --record 06: "3 Lean files, 2 programs, 2 stored outputs: ALL PASS".
Lean: exit code 0, no error, no declared axiom, no sorry, axioms only propext, Quot.sound, Classical.choice.
Programs: exit code 0. Stored outputs: same lines (order ignored for A3/graph.out).
The hash seed is fixed: A3/graph.py prints the first five of several minimal input sets, and sets of equal
size otherwise come out in random order. Its loops and counts don't depend on the seed.
Needs numpy, sympy and mpmath. No file of the records is changed.
"""
import argparse, os, re, shutil, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
H = os.path.dirname(os.path.abspath(__file__))
P = argparse.ArgumentParser(); P.add_argument('--lean', required=True); P.add_argument('--jobs', type=int, default=4); P.add_argument('--record', default='0', help='first digits of the record folders to replay')
A = P.parse_args(); LEAN = os.path.abspath(A.lean)
OWN = {'A4/k2.py', 'A/v.py'}                     # run in the file's own folder
ARG = {'C2/c3a.py': ['A3'], 'agree.py': ['.']}   # C2/c3a.py needs the folder of graph.csv
STORED = {'A2/calc.py': 'A2/calc.out', 'A3/graph.py': 'A3/graph.out', 'A3/check.py': 'A3/check.out',
          'B/chk.py': 'B/chk.out', 'B/chk2.py': 'B/chk2.out', 'B/count.py': 'B/out.txt', 'A3/Graph.lean': 'A3/lean.out',
          'agree.py': 'AGREE.out', 'X/graph.py': 'X/graph.out'}
OK = {'propext', 'Quot.sound', 'Classical.choice'}
CODE = ("import sys,os,runpy;f=sys.argv[1];sys.argv=sys.argv[1:];"
        "sys.path.insert(0,os.path.dirname(os.path.abspath(f)));runpy.run_path(f,run_name='__main__')")
clean = lambda t: sorted(l for l in t.splitlines() if l.strip() and not l.startswith('[exit'))

def one(job):
    rec, f = job
    with tempfile.TemporaryDirectory() as t:
        root = os.path.join(t, rec); shutil.copytree(os.path.join(H, rec), root)
        if f.endswith('.lean'): cmd, cwd = [LEAN, '-j1', os.path.basename(f)], os.path.join(root, os.path.dirname(f))
        elif f in OWN: cmd, cwd = [sys.executable, '-c', CODE, os.path.basename(f)], os.path.join(root, os.path.dirname(f))
        else: cmd, cwd = [sys.executable, '-c', CODE, f] + ARG.get(f, []), root
        r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, env=dict(os.environ, OMP_NUM_THREADS='1', PYTHONHASHSEED='1'))
        out, why = r.stdout + r.stderr, []
        if r.returncode: why.append('exit %d' % r.returncode)
        if f.endswith('.lean'):
            src = open(os.path.join(root, f)).read()
            if re.search(r'^\s*(@\[[^\]]*\]\s*)*((private|protected|noncomputable|unsafe)\s+)*axiom\s', src, re.M): why.append('declares an axiom')
            if re.search(r'native_decide|\+native', src): why.append('native_decide')
            if re.search(r'(^|: )error', out) or 'sorry' in out: why.append('error or sorry')
            for m in re.findall(r"depends on axioms: \[([^\]]*)\]", out):
                if not {a.strip() for a in m.split(',')} <= OK: why.append('axiom ' + m)
        s = STORED.get(f) or (f[:-5] + '.out' if f.endswith('.lean') and os.path.exists(os.path.join(H, rec, f[:-5] + '.out')) else None)
        same = 0
        if s and os.path.exists(os.path.join(H, rec, s)):
            same = 1
            if clean(open(os.path.join(H, rec, s)).read()) != clean(out): why.append('differs from ' + s)
        return rec, f, why, same

jobs = [(rec, os.path.relpath(os.path.join(d, x), os.path.join(H, rec))) for rec in sorted(os.listdir(H)) if re.match(r'0\d-', rec) and rec.startswith(A.record)
        for d, _, fs in os.walk(os.path.join(H, rec)) for x in fs if x.endswith(('.lean', '.py'))]
with ThreadPoolExecutor(A.jobs) as ex: res = sorted(ex.map(one, jobs))
for rec, f, why, _ in res: print('FAIL' if why else 'ok  ', rec + '/' + f, '; '.join(why))
nl = sum(f.endswith('.lean') for _, f, _, _ in res); bad = [r for r in res if r[2]]
print(f"{nl} Lean files, {len(res)-nl} programs, {sum(r[3] for r in res)} stored outputs: " + (f"{len(bad)} FAIL" if bad else "ALL PASS"))
sys.exit(bool(bad))
