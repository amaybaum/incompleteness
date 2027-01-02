"""Run from any directory with Python 3.11+, numpy and Lean 4.33.0."""
import argparse
import hashlib
import itertools
import json
from pathlib import Path
import re
import subprocess
import tempfile
import numpy as np

root = Path(__file__).resolve().parent
parser = argparse.ArgumentParser()
parser.add_argument('--lean', default='lean')
args = parser.parse_args()
if not __debug__:
    raise RuntimeError('Run with assertions enabled')
for manifest in ['FIRST.sha256', 'author.sha256', 'synthesis.sha256', 'checks.sha256']:
    for line in (root / manifest).read_text().splitlines():
        digest, name = line.split('  ', 1)
        assert hashlib.sha256((root / name).read_bytes()).hexdigest() == digest, name
    print(manifest, 'OK')
version = subprocess.check_output([args.lean, '--version'], text=True)
assert 'version 4.33.0' in version, version
print(version.strip())
units = sorted(root.glob('*.lean')) + sorted(root.glob('[ABCD]/*.lean'))
assert len(units) == 6
count = 0
for unit in units:
    src = unit.read_text()
    assert re.findall(r'^import (.*)$', src, re.M) == ['Std']
    assert not re.search(r'\b(sorry|admit|native_decide|axiom|unsafe)\b', src)
    ns = re.search(r'^namespace (\w+)', src, re.M)[1]
    names = [ns + '.' + n for n in re.findall(r'^theorem (\w+)', src, re.M)]
    # Append axiom queries for helper theorems as well.
    with tempfile.TemporaryDirectory() as folder:
        test = Path(folder) / unit.name
        test.write_text(src + '\n' + ''.join('#print axioms ' + n + '\n' for n in names))
        run = subprocess.run([args.lean, '-j1', '--json', str(test)], text=True,
                             capture_output=True, timeout=120)
        assert run.returncode == 0 and not run.stderr, (unit, run.stdout, run.stderr)
        msgs = list(map(json.loads, run.stdout.splitlines()))
        assert all(m['severity'] == 'information' for m in msgs), msgs
        for name in names:
            rows = {m['data'] for m in msgs if m['data'].startswith("'" + name + "' ")}
            assert len(rows) == 1, (name, rows)
            row = rows.pop()
            if 'does not depend on any axioms' not in row:
                deps = row.split('depends on axioms: [')[1].rstrip(']').split(', ')
                assert set(deps) <= {'propext', 'Quot.sound', 'Classical.choice'}, row
            print(row)
    count += len(names)
print(len(units), 'files,', count, 'named theorems')

# A. Two representatives for each target.
for k, expected in [(2, [6, 2, 2]), (3, [10, 2, 2])]:
    full = [tuple([3]*k)]
    covers = list(itertools.product((1, 2, 3), repeat=k))
    pins = [u for u in covers if u.count(3) == k-1]
    def preserves(z, u):
        sets = [{z[2*i+j] for j in (0, 1) if mask & (1 << j)}
                for i, mask in enumerate(u)]
        return all(s == sets[0] for s in sets)
    counts = [sum(all(preserves(z, u) for u in tests)
                  for z in itertools.product((0, 1), repeat=2*k))
              for tests in (full, pins, covers)]
    assert counts == expected
    print('A', k, counts)
for n in range(1, 6):
    signs = list(itertools.product([-1, 1], repeat=n))
    for orientations, expected in [([signs[0], signs[-1]], 2), (signs, 2**n)]:
        by_record = {s: set() for s in signs}
        for x, s in itertools.product(signs, orientations):
            by_record[tuple(a*b for a, b in zip(x, s))].add(x)
        assert all(len(xs) == expected for xs in by_record.values())
print('A orientation supports 1–5 OK')

# B. Rebits and the limiting disk.
I = np.eye(2)
X = np.array([[0,1],[1,0]])
Z = np.diag([1,-1])
Y = 1j*X@Z
T = np.kron
C = np.eye(4)[[0,1,3,2]]
H = T(X@Z, X@Z)
assert np.array_equal(C@H@C.T, T(X,Z))
assert np.allclose(np.linalg.eigvalsh((np.eye(4)+H)/4), [0,0,.5,.5])
for l, r in itertools.product((I, X, Z), repeat=2):
    assert np.trace(T(l,r)@H) == 0
theta = np.arange(3)*2*np.pi/3
disk = np.stack([np.cos(theta), np.sin(theta)])
assert np.allclose(disk.T@disk/3, np.eye(3)/2-1/6)
print('B two-rebit contact, disk OK')

# C. Independent commutator and covariance checks on commuting gates.
P = lambda a: (I+a)/2
charge = T(Z,I)+T(I,Z)
gates = [T(P(a),I)+T(P(-a),Z) for a in (Z,X)] + [np.eye(4)[[0,2,1,3]], np.eye(4)]
assert np.allclose([[np.linalg.norm(u@v-v@u,ord=2) for v in (charge,T(P(X),I))]
                    for u in gates], [[0,1],[2,0],[0,1],[0,0]])
def prob(effect, state):
    return np.trace(effect@state).real
slacks = []
for s in range(1,10):
    alpha = np.pi*s/20
    a,b = [np.sin(alpha)*u+np.cos(alpha)*Z for u in (X,Y)]
    mismatch = T(P(a),P(-X))+T(P(-a),P(X))
    for j,l in itertools.product(range(20), range(23)):
        u = np.diag([1,np.exp(1j*np.pi*j/20),np.exp(1j*np.pi*l/23),-1])
        out = lambda v: u@T(P(v),P(X))@u.conj().T
        ma,mb = [sum(prob(mismatch,out(i*v)) for i in [-1,1])/2 for v in (a,b)]
        assert abs(ma-mb) < 1e-12
        loss = sum(prob(T(P(-i*b),I),out(i*b)) for i in [-1,1])/2
        slacks.append(mb+loss-1+np.sqrt((1+np.cos(alpha)**2)/2))
assert len(slacks)==4140 and abs(min(slacks)-.0122549352207)<1e-12
print('C',len(slacks),'cases, minimum slack', round(min(slacks),12))

# D and synthesis. Compare one-pair and joint tests on the same state.
bell = C@T(P(X),P(Z))@C.T
for v in (0, 1/3, 2/5, .5, 1):
    state = v*bell+(1-v)*np.eye(4)/4
    score = sum(prob(T(q,q),state)*i for q,i in [(X,1),(Y,-1),(Z,1)])
    m = prob(T(P(Z),P(-Z))+T(P(-Z),P(Z)),state)
    W = prob(T(X/2,X/2),state)
    assert np.allclose([score,m,W],[3*v,(1-v)/2,v/4])
    if v==2/5:
        assert score>1 and 2*abs(W)<m
    if v==1/3:
        mix = sum(T(P(i*q),P(i*q.conj())) for q in [X,Y,Z] for i in [-1,1])/6
        assert np.allclose(mix,state)
print('D five visibilities and boundary mixture OK')
states = [I/2,P(Z),P(X),P(Y)]
data = []
for state in states:
    out = C@T(state,P(Z))@C.T
    xx = T(P(X),P(X))
    data.append([prob(P(q),state) for q in (Z,X,Y)] +
                [prob(xx,out),prob(xx,np.diag(np.diag(out)))])
table = (np.array(data[1:])-data[0]).T
assert np.allclose(table[:3],np.eye(3)/2)
assert np.allclose(table[3:],[ [0,.25,0], [0,0,0] ])
block = table[[0,3],:2]
assert np.isclose(np.linalg.det(block),.125)
assert np.linalg.matrix_rank(block-1/6,tol=1e-12)==1
assert np.linalg.matrix_rank(table[:3]-1/6,tol=1e-12)==2
print('S ranks, dephasing and interval boundaries OK')
singular = table[:3]-1/6
contact = np.array([singular[0],-singular[0]/2])
assert np.linalg.matrix_rank(contact, tol=1e-12)==1
assert np.max(np.abs(contact-table[[0,3]])) <= 1/6+1e-12
witness = np.array([[.9,.9,0],[0,0,.9],[.9,.9,.9]])
assert abs(np.linalg.det(witness)) < 1e-12
assert np.isclose(abs(np.linalg.det(witness+np.outer([1,1,-1],[.01,-.01,0]))),.0486)
print('S simultaneous rank loss and 3 by 3 warning OK')
