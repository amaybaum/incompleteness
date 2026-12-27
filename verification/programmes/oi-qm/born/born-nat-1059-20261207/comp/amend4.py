"""BORN-NAT (#1059), AMEND-4: resumption of stages 4 and 5 under bounded memory.

Usage (from the record directory):
  python3 comp/amend4.py controls OUTDIR           every AMEND-3 control (rerun at this code) and the
                                                    AMEND-4 controls K-mem, K-bypass and K-frozen;
                                                    prints 'AMEND-4 controls green: True' when green
  python3 comp/amend4.py run OUTDIR CONTROLS_CPU    stage 4 (the 347 open candidates of
                                                    amend3/order4.json) and stage 5 (all 548), then the
                                                    summary and the replay; only over green controls
  python3 comp/amend4.py summary OUTDIR            counts, coverage and the verdict text of AMEND-4 D8
  python3 comp/amend4.py replay OUTDIR             the independent checker over amend4/certs.jsonl.gz
  python3 comp/amend4.py beta OUTDIR               the development measurement of the guard
                                                    coefficients (D3; off-grid fragments only)

Only what AMEND-4 D5 lists is replaced: the worker entry (address-space cap, handshake,
MemoryError), the scheduler's death handling, isolation test and ledger, the stage-4 guard, and
the budget constants. Every computation step is the frozen AMEND-3 code (amend3, natcore, natalg,
frag, check2, run), imported unchanged. The command processes are schedulers and run under the
parent cap; every computation runs in a worker process under the worker cap. The computation
modules are imported only after the cap of the process is set.
"""

import gzip
import hashlib
import json
import os
import resource
import signal
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
REC = os.path.join(HERE, '..')
A3DIR = os.path.join(REC, 'amend3')

# ---------------------------------------------------------------- memory (D3)

GiB = 2 ** 30
MiB = 2 ** 20
C_W = 3 * GiB                       # worker address-space cap
C_P = 3 * GiB // 2                  # parent address-space cap
B_MAX = 1 * GiB                     # largest worker baseline accepted at the handshake
SLACK = 256 * MiB                   # M_task = C_W - B - SLACK
MEM_LAUNCH = 29 * GiB // 2          # MemAvailable required at launch (13.5 GiB + 1.0 GiB)
MEM_RUN = 1 * GiB                   # MemAvailable below this during the run is S-res
ATTR = 0.75                         # attribution threshold, fraction of C_W
WORKER_ENV = {'OPENBLAS_NUM_THREADS': '1', 'MALLOC_ARENA_MAX': '2'}   # adopted at the freeze
POLL = 0.5
EXIT_MEMORYERROR = 71               # worker exit after an uncaught MemoryError
EXIT_MEMCAP = 72                    # worker exit after sending a memory-cap record
HANDSHAKE_WALL = 300.0
DISK_STOP = 500 * MiB

# Guard coefficients (bytes per unit), fixed by the development test of D3 ('beta' command):
# 1.5 x the largest ratio over the three synthetic sizes d = 4, 6, 8; the L1-L6 ratios are recorded
# beside them (amend4/beta.out).
BETA_ORB = 331.6
BETA_EXP = 91.2
BETA_CHK = 99.7

# ---------------------------------------------------------------- budget (D6)

TOTAL = 39600.0
CPU_BEFORE = 7882.0
RESERVE = 1800.0
CAP4 = 11000.0
CAP5 = 18618.0
MARGIN = 300.0
DEAD_CHARGE = 75.0
FAILED_CONTROLS_CHARGE = 600.0      # the failed first controls attempt at d875d4e4, charged to the reserve
                                    # (owner, #914 comment 7507079897): 1,200 s of the reserve remain
LIMIT = 60

# ---------------------------------------------------------------- the record at 1d13006a (K-frozen)

BASE = '1d13006ab6bf9e30257aa7cb1bf88a2e9e1776a3'
FROZEN = {
    'amend3/certs.jsonl.gz': '744b652c8b23499c76366322a970108bd33afeedd4ea3f802751db9c437d5f7d',
    'amend3/controls.out': '7fc800bdc285ce2a5deaf402097c4ac1d095d199d9d512167a1f3096219f3601',
    'amend3/order4.json': 'ab7d8c828eb273edb439e4bfb1c66aa28efafae3d6ed7a346365d1c055d3a996',
    'amend3/replay.out': 'd8e8dd4f77eb5ea94257ab1f7dc0e17c81dcbf3037ad1b8090f0f40206e6313d',
    'amend3/run.log': '0b226b8bcfb081fc4acb6f21becf0c07b0dc6d5cdffb753500376b627620df80',
    'amend3/sched.json': '752fd65cf30d378f88e5d86e08412312fd21012a20ad4becdf5419a7853cb7e5',
    'amend3/stage1.jsonl': 'bfaf464193ce474a5e6e8ec7a57ca0af13c56bbebb02cf89c575725ec6e9e9b2',
    'amend3/stage1D.jsonl': 'e322d9c0df8812107661f9a524e2c0bcd914a5941b48ceaefc59dfcfce5a527a',
    'amend3/stage2.jsonl': 'c812d26fb9b4ff6051ab9987fb9bc18e279a93480b8662338b6ea469416f401b',
    'amend3/stage4.jsonl': 'f0664b084e1445007552061bd627130c1d97b93ead73775f96b424d9b3a64999',
    'amend3/summary.out': '1e2a3421cfd36b49a8a46ad097cad87f267283319d4fe62ef6ad793e78b927af',
    'comp/amend3.py': '6e6e85d906ecc4240b9d447a821ce1d772eb9dd66d10343571b803a2e4c15121',
    'comp/bornnat.py': 'b6fd3003606bce52302aa4a94b7fa4f06c21a3f00665024d7b0e9579694f9795',
    'comp/check2.py': 'f14b22f4541eb0af3d3c87d22512335bf8e0cd315814f6b50e758334443a2773',
    'comp/frag.py': '29f0c72f1b72fa042ab06c54ae2840ba7205a1fcd177b652275894b45718c755',
    'comp/natalg.py': '7c232752947086ead687597eb76b4d1f351e94b7f651d903f5623e66f8f35895',
    'comp/natcheck.py': '71530882b402745da0a9dd14525b1baafc79f1394c809e5e6faba06bb8c3a609',
    'comp/natcore.py': '27a69e97a91973567ff654d3b4734a758ad26f36662ed9fb1116c2ce1601290b',
    'comp/rules.py': '1e4f027f95d91717f7ae858c5c64803bcccfabfc24de53d36e7b128a2c85469d',
    'comp/run.py': 'a26eda32adaba8ffa3a5886f1c7609e7625555ec8fb15605f64493444d887e38',
}


def frozen_mismatch(prefix=''):
    """Files of FROZEN (those under `prefix`) whose SHA-256 differs from the record at BASE."""
    bad = []
    for path, h in sorted(FROZEN.items()):
        if not path.startswith(prefix):
            continue
        try:
            got = hashlib.sha256(open(os.path.join(REC, path), 'rb').read()).hexdigest()
        except OSError:
            got = None
        if got != h:
            bad.append(path)
    return bad


# ---------------------------------------------------------------- operating-system readings

def set_cap(cap):
    """The parent's cap: soft limit only, so that a spawned worker can set its own (larger) cap."""
    resource.setrlimit(resource.RLIMIT_AS, (cap, resource.getrlimit(resource.RLIMIT_AS)[1]))


def vm(pid='self'):
    """(VmSize, VmPeak) in bytes, or (None, None) if the process has no memory map."""
    out = {}
    try:
        with open('/proc/%s/status' % pid) as fh:
            for line in fh:
                if line.startswith(('VmSize:', 'VmPeak:')):
                    out[line.split(':')[0]] = int(line.split()[1]) * 1024
    except OSError:
        pass
    return out.get('VmSize'), out.get('VmPeak')


def mem_available():
    with open('/proc/meminfo') as fh:
        for line in fh:
            if line.startswith('MemAvailable:'):
                return int(line.split()[1]) * 1024
    return None


def disk_free():
    st = os.statvfs(REC)
    return st.f_bavail * st.f_frsize


def proc_cpu(pid):
    try:
        with open('/proc/%d/stat' % pid) as fh:
            parts = fh.read().rsplit(')', 1)[1].split()
        return (int(parts[11]) + int(parts[12])) / os.sysconf('SC_CLK_TCK')
    except (OSError, IndexError, ValueError):
        return None


def children_cpu():
    r = resource.getrusage(resource.RUSAGE_CHILDREN)
    return r.ru_utime + r.ru_stime


def self_cpu():
    r = resource.getrusage(resource.RUSAGE_SELF)
    return r.ru_utime + r.ru_stime


def machine():
    m = {}
    with open('/proc/meminfo') as fh:
        for line in fh:
            k = line.split(':')[0]
            if k in ('MemTotal', 'MemAvailable', 'SwapTotal'):
                m[k] = int(line.split()[1]) * 1024
    try:
        m['overcommit_memory'] = open('/proc/sys/vm/overcommit_memory').read().strip()
    except OSError:
        m['overcommit_memory'] = None
    paths = [('cgroup v2 memory.max', '/sys/fs/cgroup/memory.max')]
    try:
        for line in open('/proc/self/cgroup'):
            parts = line.strip().split(':', 2)
            if parts[1] == 'memory':
                paths.append(('cgroup v1 memory.limit_in_bytes of this process',
                              '/sys/fs/cgroup/memory%s/memory.limit_in_bytes' % parts[2]))
    except (OSError, IndexError):
        pass
    for k, p in paths:
        try:
            m[k] = open(p).read().strip()
        except OSError:
            m[k] = 'absent'
    m['rlimit_as_self'] = resource.getrlimit(resource.RLIMIT_AS)[0]
    m['cpus'] = os.cpu_count()
    m['disk_free'] = disk_free()
    return m


# ---------------------------------------------------------------- computation modules (lazy)

A3 = NC = CK = RN = FG = None


def _load():
    global A3, NC, CK, RN, FG
    if A3 is None:
        sys.path.insert(0, HERE)
        import amend3
        import natcore
        import check2
        import run
        import frag
        A3, NC, CK, RN, FG = amend3, natcore, check2, run, frag


# ---------------------------------------------------------------- the guard (D3)

def guard_estimates(d, nX, nW):
    n = nX * nW
    return {'float': 2 * 8 * d * d * n, 'orbit': BETA_ORB * n, 'expand': BETA_EXP * n,
            'check': BETA_CHK * d * d * n}


def lp_stage(rays, effs, A, unit, d, X, t_end, out, cert, m_task):
    """After S3: the state-dual generators, the guard, then the AMEND-3 LP under S4 with I1 and
    the checker, unchanged. The generator list W enumerated for the guard is handed to lp_i1's own
    enumeration call (identical arguments, identical result)."""
    W = NC.cone_generators([list(r) for r in rays], d)
    if W is not None and X is not None:
        est = guard_estimates(d, len(X), len(W))
        out['guard'] = {'d': d, 'nX': len(X), 'nW': len(W), 'estimates': est, 'sum': sum(est.values()),
                        'M_task': m_task}
        if sum(est.values()) > m_task:
            out['resource'] = 'resource-limited (guard)'
            return
    orig = NC.cone_generators
    want = [list(r) for r in rays]
    used = [False]

    def cached(cons, dd):
        if not used[0] and dd == d and cons == want:
            used[0] = True
            return W
        return orig(cons, dd)
    NC.cone_generators = cached
    try:
        reading, data, info = A3.lp_i1(rays, effs, A, unit, d, t_end, X=X)
    finally:
        NC.cone_generators = orig
    out['lp_info'] = info
    if reading is None:
        out['why'] = 'no certificate within the limit'
        return
    CK._check_lp(reading, data, rays, effs, d)
    out['embed'] = reading
    out['embed_source'] = 'LP'
    cert['lp'] = data
    cert['ctx'] = RN.jsonable([rays, A, unit, effs, d])


def task_stage4(spec, key, old, limit, m_task):
    """AMEND-3 C6 for one candidate (amend3.task_stage4), with the guard of D3 before S4."""
    f, r, base, psets = A3._model(spec)
    laws = psets[key[5]][1]
    out = {'stage': '4', 'limit': limit}
    cert = {}
    t0 = time.process_time()
    t_end = t0 + limit

    def go():
        rec, res, rj, sm, inst = A3._label(f, r, laws, base, A3.ident(key))
        bad = A3.replay_ok(rec, old)
        if bad:
            out['control_failure'] = 'K-replay mismatch: %s' % bad
            return
        out['replay'] = True
        if rec['label'] != 'mixing':
            out['control_failure'] = 'K-exact: stage-4 candidate not mixing'
            return
        fr = res['fragment']
        if fr['effects'] is None:
            out['why'] = 'effect cap'
            return
        rays, A, unit, effs, d = sm['ctx']
        if len(rays) <= d:
            out['control_failure'] = 'K-exact: candidate with at most d rays'
            return
        pre, pcert = NC.lp_preconditions(rays, effs, unit, d)
        if pre is not None:
            out['control_failure'] = 'K-exact: LP precondition: ' + pre
            return
        CK.check_preconditions(pcert, rays, effs, unit, d)
        out['n_effects'] = len(effs)
        X = NC.cone_generators([list(e) for e in effs], d)
        ext = [p['cert'] for p in rj['points'] if p['status'] == 'infeasible']
        ok3, c3 = A3.s3_attempt(rays, effs, d, X=X, sep_in=ext if len(ext) == len(rays) else None)
        out['s3_applies'] = ok3
        if ok3:
            try:
                CK.check_s3(c3, rays, effs, unit, d)
                out['nonclassical_by_S3'] = True
                out['embed'] = 'nonclassical'
                out['embed_source'] = 'S3'
                cert['s3'] = c3
                cert['ctx'] = RN.jsonable([rays, A, unit, effs, d])
                return
            except AssertionError as e:
                out['s3_rejected'] = repr(e)
        else:
            out['s3_reason'] = c3.get('reason')
        lp_stage(rays, effs, A, unit, d, X, t_end, out, cert, m_task)
    st, _ = A3._run_limited(limit, go)
    out['status'] = st if 'control_failure' not in out else 'control failure'
    if st.startswith('checker'):
        out['control_failure'] = 'K-exact: ' + st
    if 'embed' not in out and 'control_failure' not in out:
        out['status'] = 'undecided' if st == 'done' else st
    if out.get('resource') and 'control_failure' not in out and st == 'done':
        out['status'] = out['resource']
    out['cpu_in_task'] = time.process_time() - t0
    return out, (cert or None)


# ---------------------------------------------------------------- synthetic fragments (D3, D7)

def parabola_polygon(n):
    """The convex polygon with vertices (t, t^2), t = 0..n-1, and its facet functionals (off-grid)."""
    from fractions import Fraction as Fr
    rays = [[Fr(1), Fr(t), Fr(t * t)] for t in range(n)]
    effs = [[Fr(t * (t + 1)), Fr(-(2 * t + 1)), Fr(1)] for t in range(n - 1)]
    effs.append([Fr(0), Fr(n - 1), Fr(-1)])
    unit = [Fr(1), Fr(0), Fr(0)]
    A = [[Fr(int(i == j)) for j in range(3)] for i in range(3)]
    return rays, effs, unit, A, 3


HEXV = [(1, 0), (1, 1), (0, 1), (-1, 0), (-1, -1), (0, -1)]
HEXL = [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]      # l(a, b) <= 1 on the hexagon


def hex_product(nhex, eta):
    """Hexagon^nhex x segment (d = 2 nhex + 2), with the facet effects mixed with u/2 at weight eta,
    and the map rotating every hexagon (order 6). Off-grid."""
    from fractions import Fraction as Fr
    m = 2 * nhex + 1
    d = m + 1
    verts = [[]]
    for _ in range(nhex):
        verts = [v + list(h) for v in verts for h in HEXV]
    verts = [v + [c] for v in verts for c in (0, 1)]
    rays = [[Fr(1)] + [Fr(x) for x in v] for v in verts]
    effs = []
    for h in range(nhex):
        for la, lb in HEXL:
            e = [Fr(1, 2)] + [Fr(0)] * m
            e[1 + 2 * h], e[2 + 2 * h] = Fr(-la, 2), Fr(-lb, 2)
            effs.append(e)
    i = 2 * nhex + 1
    e = [Fr(0)] * d
    e[i] = Fr(1)
    effs.append(e)
    e = [Fr(1)] + [Fr(0)] * m
    e[i] = Fr(-1)
    effs.append(e)
    unit = [Fr(1)] + [Fr(0)] * m
    effs = [[(1 - eta) * a + eta * b / 2 for a, b in zip(e, unit)] for e in effs] + [unit]
    A = [[Fr(int(i_ == j)) for j in range(d)] for i_ in range(d)]
    for h in range(nhex):
        a, b = 1 + 2 * h, 2 + 2 * h
        A[a][a], A[a][b], A[b][a], A[b][b] = Fr(1), Fr(-1), Fr(1), Fr(0)
    return rays, effs, unit, A, d


KMEM_POLYGON = 1500


def task_kmem(kind, args, m_task):
    import numpy as np
    out = {'stage': kind}
    if kind == 'kmem-guard':
        # the stage-4 path after S3 on an off-grid fragment: the guard must refuse before S4 and the LP
        rays, effs, unit, A, d = parabola_polygon(args)
        cert = {}
        t0 = time.process_time()

        def go():
            X = NC.cone_generators([list(e) for e in effs], d)
            lp_stage(rays, effs, A, unit, d, X, t0 + LIMIT, out, cert, m_task)
        st, _ = A3._run_limited(LIMIT, go)
        out['status'] = out.get('resource') or ('done' if 'embed' in out else st)
        out['vm_peak'] = vm()[1]
        return out, None
    if kind == 'kmem-alloc':
        arrs = []
        while True:
            arrs.append(np.empty(256 * MiB, dtype=np.uint8))
    if kind == 'kmem-abort':
        arrs = []
        while vm()[0] < 0.8 * C_W:
            arrs.append(np.empty(256 * MiB, dtype=np.uint8))
        t0 = time.process_time()
        while time.process_time() - t0 < 1.0:
            pass
        time.sleep(2.0)
        os.abort()
    if kind == 'kmem-large':
        arrs = []
        while vm()[0] < 0.8 * C_W:
            arrs.append(np.empty(256 * MiB, dtype=np.uint8))
        time.sleep(1.5)
        del arrs
        out['status'] = 'done'
        out['vm_after'] = vm()[0]
        return out, None
    if kind == 'kmem-segv':
        time.sleep(1.5)
        os.kill(os.getpid(), signal.SIGSEGV)
        time.sleep(5)
    if kind == 'kmem-exit3':
        time.sleep(1.5)
        os._exit(3)
    if kind == 'kmem-kill9':
        import subprocess
        time.sleep(1.5)
        subprocess.run(['kill', '-9', str(os.getpid())])
        time.sleep(5)
    raise ValueError(kind)


# ---------------------------------------------------------------- worker (D3, D4)

_B = [None]


def run_task(kind, args):
    m_task = C_W - _B[0] - SLACK
    if kind == '4':
        spec, key, old, limit = args
        return task_stage4(spec, key, old, limit, m_task)
    if kind == '5':
        spec, key, old, limit = args
        return A3.task_stage5(spec, key, old, limit)
    if kind == 'burn':
        return A3.task_burn(None, None, args)
    if kind.startswith('kmem-'):
        return task_kmem(kind, args, m_task)
    if kind == 'controls3':
        ok, cpu = A3.controls(args)
        return {'stage': kind, 'status': 'done', 'green': ok, 'cpu': cpu}, None
    if kind == 'summary':
        lines = summary(args)
        return {'stage': kind, 'status': 'done', 'n_lines': len(lines)}, None
    if kind == 'replay':
        ok = A3.replay(args)
        return {'stage': kind, 'status': 'done', 'accepted': ok}, None
    if kind == 'beta':
        beta(args)
        return {'stage': kind, 'status': 'done'}, None
    raise ValueError(kind)


def worker_boot(conn, cfg):
    """Process entry of a worker. cfg['src'], set only by K-bypass, is a mutant of this module's
    source built in memory; it is executed in place of this module."""
    if cfg.get('src'):
        ns = {'__name__': 'amend4_mutant', '__file__': os.path.abspath(__file__)}
        exec(compile(cfg['src'], 'amend4-mutant', 'exec'), ns)
        return ns['worker_entry'](conn, cfg)
    return worker_entry(conn, cfg)


def worker_entry(conn, cfg):
    resource.setrlimit(resource.RLIMIT_AS, (C_W, C_W))
    resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
    try:
        _load()
        import numpy                                    # noqa: F401
        from scipy.optimize import linprog
        linprog([1.0, 1.0], A_eq=[[1.0, 1.0]], b_eq=[1.0], bounds=(0, None), method='highs-ds')
        _B[0] = vm()[0]
        conn.send(('hello', {'rlimit_as': resource.getrlimit(resource.RLIMIT_AS)[0], 'B': _B[0],
                             'vm_peak': vm()[1], 'pid': os.getpid(), 'cpu': self_cpu(),
                             'env': {k: os.environ.get(k) for k in WORKER_ENV}}))
        while True:
            msg = conn.recv()
            if msg is None:
                return
            tid, kind, args = msg
            t0 = time.process_time()
            try:
                out, cert = run_task(kind, args)
                payload = (tid, RN.jsonable(out), RN.jsonable(cert) if cert else None)
            except MemoryError:
                RN.disarm()
                out = cert = payload = None
                conn.send((tid, {'stage': kind, 'status': 'resource-limited (memory cap)',
                                 'cpu_in_task': time.process_time() - t0}, None))
                conn.close()
                os._exit(EXIT_MEMCAP)
            except Exception as e:      # an implementation outside its specification: S-sys
                RN.disarm()
                payload = (tid, {'stage': kind, 'status': 'error', 'exception': repr(e)}, None)
            conn.send(payload)
            payload = out = cert = None
    except MemoryError:
        os._exit(EXIT_MEMORYERROR)


class StopRun(Exception):
    def __init__(self, cat, detail):
        Exception.__init__(self, '%s: %s' % (cat, detail))
        self.cat, self.detail = cat, detail


class Worker:
    def __init__(self, env=True, src=None):
        import multiprocessing as mp
        ctx = mp.get_context('spawn')
        self.conn, child = ctx.Pipe()
        cfg = {'src': src}
        saved = {k: os.environ.get(k) for k in WORKER_ENV}
        if env:
            os.environ.update(WORKER_ENV)
        try:
            self.p = ctx.Process(target=worker_boot, args=(child, cfg), daemon=True)
            self.p.start()
        finally:
            for k, v in saved.items():
                if v is None:
                    os.environ.pop(k, None)
                else:
                    os.environ[k] = v
        child.close()
        self.task = None
        self.cpu0 = 0.0
        self.vmax = 0
        self.peak_seen = 0
        self.killed = False
        self.hello = None
        self.ntask = 0

    def handshake(self):
        """D3: RLIMIT_AS = C_W and B <= 1.0 GiB, or S-res."""
        if not self.conn.poll(HANDSHAKE_WALL):
            raise StopRun('S-res', 'worker handshake not received')
        try:
            tag, info = self.conn.recv()
        except (EOFError, OSError):
            self.p.join(timeout=10)
            raise StopRun('S-res', 'worker ended during the handshake (exit %s)' % self.p.exitcode)
        self.hello = info
        if info['rlimit_as'] != C_W:
            raise StopRun('S-res', 'handshake: RLIMIT_AS %s != C_W' % info['rlimit_as'])
        if info['B'] is None or info['B'] > B_MAX:
            raise StopRun('S-res', 'handshake: B %s > 1.0 GiB' % info['B'])
        return info

    def cpu(self):
        c = proc_cpu(self.p.pid)
        return c if c is not None else 0.0

    def sample(self):
        s, pk = vm(self.p.pid)
        if s is not None:
            self.vmax = max(self.vmax, s)
        if pk is not None:
            self.peak_seen = max(self.peak_seen, pk)

    def kill(self):
        """Termination sent by the parent (SIGTERM); CPU read before it."""
        c = self.cpu()
        self.killed = True
        self.p.terminate()
        self.p.join()
        return c

    def reap(self):
        """Join a worker that ended by itself. Returns (exit code, lifetime CPU or None): the change
        in RUSAGE_CHILDREN across the reaping; None if the process was already reaped elsewhere."""
        if self.p._popen is not None and self.p._popen.returncode is not None:
            self.p.join(timeout=10)
            return self.p.exitcode, None
        r0 = children_cpu()
        self.p.join(timeout=30)
        if self.p.is_alive():
            return None, None
        r1 = children_cpu()
        return self.p.exitcode, r1 - r0


def start_worker(env=True, src=None):
    w = Worker(env=env, src=src)
    w.handshake()
    return w


# ---------------------------------------------------------------- scheduler (D4, D6)

class Ledger:
    def __init__(self, before):
        self.before = before
        self.tasks = 0.0
        self.t0 = time.process_time()

    def master(self):
        return time.process_time() - self.t0

    def total(self):
        return self.before + self.tasks + self.master()


def run_stage(name, queue, cap, ledger, out_path, cert_path, nworkers=4, log=print, total_limit=TOTAL - MARGIN,
              mem_reader=mem_available, src=None, checks=None):
    """queue: list of (stratum, kind, args, key), in the frozen order. Writes one record per task.
    Returns a report; a whole-run stop is reported in rep['stop'] = (category, detail)."""
    used = 0.0
    used_st = {}
    pending = list(range(len(queue)))
    workers = []
    stopped, notrun, done = [], [], []
    events = []
    hs = []
    stop = None
    cap_hit = total_hit = False
    fo = open(out_path, 'a')
    fc = gzip.open(cert_path, 'at') if cert_path else None
    sizes = {'rec': os.path.getsize(out_path), 'cert': os.path.getsize(cert_path) if cert_path else None}
    watch = []          # (workers to watch, polls left) for I-2
    wid = {}

    def charge(st, c):
        nonlocal used
        used += c
        used_st[st] = used_st.get(st, 0.0) + c
        ledger.tasks += c

    def write(rec, cert=None):
        fo.write(json.dumps(rec, sort_keys=True) + '\n')
        fo.flush()
        sizes['rec'] = os.path.getsize(out_path)
        if cert and fc:
            fc.write(json.dumps({'key': rec['key'], 'stage': name, 'cert': cert}, sort_keys=True) + '\n')
            fc.flush()
            sizes['cert'] = os.path.getsize(cert_path)

    def new_worker():
        w = Worker(src=src)
        try:
            w.handshake()
        finally:
            c = w.cpu()
            charge('worker start', c)
            hs.append({'pid': w.p.pid, 'hello': w.hello, 'cpu': c})
        wid[w.p.pid] = len(wid)
        w.cpu0 = w.cpu()
        return w

    def live_cpu():
        return sum(max(w.cpu() - w.cpu0, 0.0) for w in workers if w.task is not None)

    def isolation(failed_key, others):
        """D4 isolation test after a memory-cap or worker-death event; I-2's two polls follow."""
        res = {}
        s, _ = vm()
        res['I-1'] = s is not None and s < C_P
        if not res['I-1']:
            raise StopRun('S-sys', 'I-1: parent VmSize %s' % s)
        res['I-2 alive'] = all(w.p.is_alive() for w in others)
        if not res['I-2 alive']:
            raise StopRun('S-sys', 'I-2: another running worker is not alive')
        ok3 = os.path.getsize(out_path) == sizes['rec'] and (
            cert_path is None or os.path.getsize(cert_path) == sizes['cert'])
        last = None
        if sizes['rec']:
            with open(out_path, 'rb') as fh:
                fh.seek(max(sizes['rec'] - 2 ** 20, 0))
                lines = fh.read().splitlines()
            try:
                last = json.loads(lines[-1]) if lines else None
            except ValueError:
                last = None
            ok3 = ok3 and isinstance(last, dict) and 'key' in last
        res['I-3'] = ok3
        if not ok3:
            raise StopRun('S-int', 'I-3: record or certificate file size or last line')
        fk = list(failed_key)
        res['I-4'] = all(json.loads(l).get('key') != fk for l in open(out_path))
        if not res['I-4']:
            raise StopRun('S-int', 'I-4: a record exists for the failed task')
        ma = mem_reader()
        res['I-5'] = ma is not None and ma >= MEM_RUN
        if not res['I-5']:
            raise StopRun('S-res', 'I-5: MemAvailable %s' % ma)
        return res

    try:
        for _ in range(nworkers):
            workers.append(new_worker())
        while pending or any(w.task is not None for w in workers):
            # dispatch in the fixed order
            for w in workers:
                if w.task is not None or stop or cap_hit or total_hit or not pending:
                    continue
                i = pending.pop(0)
                st, kind, args, key = queue[i]
                w.task = i
                w.ntask += 1
                w.cpu0 = w.cpu()
                w.vmax = 0
                w.sample()
                w.conn.send((i, kind, args))
            ready = wait_conns([w.conn for w in workers], POLL)
            for w in workers:
                if w.task is not None:
                    w.sample()
            # I-2: no other worker dies within two polls after an event
            for ws, left in list(watch):
                if not all(x.p.is_alive() or x.killed for x in ws):
                    raise StopRun('S-sys', 'I-2: a worker died within two polls of an isolation event')
                watch.remove((ws, left))
                if left > 1:
                    watch.append((ws, left - 1))
            for wi, w in enumerate(list(workers)):
                if w.conn not in ready:
                    continue
                if w.task is None:
                    raise StopRun('S-sys', 'an idle worker ended')
                tid = w.task
                st, kind, args, key = queue[tid]
                try:
                    _, out, cert = w.conn.recv()
                    msg_ok = True
                except (EOFError, OSError):
                    msg_ok = False
                if msg_ok and out.get('status') != 'resource-limited (memory cap)':
                    c = max(w.cpu() - w.cpu0, 0.0)
                    charge(st, c)
                    rec = {'key': list(key), 'stratum': st, 'stage': name, 'task_cpu': c,
                           'worker': wid[w.p.pid], 'worker_task_no': w.ntask, 'task_vmax': w.vmax}
                    rec.update(out)
                    write(rec, cert)
                    done.append(tid)
                    w.task = None
                    if rec.get('status') == 'error':
                        raise StopRun('S-sys', '%s at %s: exception in task code: %s'
                                      % (name, A3.ident(key) if A3 else key, rec.get('exception')))
                    if rec.get('control_failure') or any(p.get('control_failure') for p in rec.get('parts', [])):
                        raise StopRun('S-int', '%s at %s: %s' % (name, A3.ident(key) if A3 else key,
                                                                 rec.get('control_failure')))
                    continue
                # a memory-cap record followed by the worker's exit, or a worker that ended without one
                others = [x for x in workers if x is not w and x.task is not None]
                vmax, peak = w.vmax, w.peak_seen
                code, life = w.reap()
                if code is None:
                    raise StopRun('S-sys', 'a worker did not exit after its task ended')
                if life is None:
                    c, csrc = DEAD_CHARGE, 'charged (not measurable)'
                else:
                    c, csrc = max(life - w.cpu0, 0.0), 'RUSAGE_CHILDREN'
                charge(st, c)
                w.task = None
                base = {'key': list(key), 'stratum': st, 'stage': name, 'task_cpu': c, 'cpu_source': csrc,
                        'exit': code, 'task_vmax': vmax, 'worker': wid[w.p.pid], 'worker_task_no': w.ntask}

                def halt(cat_, why):
                    write(dict(base, status='stopped', stop=cat_))
                    stopped.append(tid)
                    raise StopRun(cat_, why)
                if msg_ok:
                    if code != EXIT_MEMCAP:
                        halt('S-sys', 'worker exit %s after a memory-cap record' % code)
                    cat = 'resource-limited (memory cap)'
                else:
                    sig_attr = code in (-signal.SIGABRT, -signal.SIGSEGV, -signal.SIGBUS) or code == EXIT_MEMORYERROR
                    if code == -signal.SIGKILL:
                        halt('S-res', 'worker killed by SIGKILL not sent by the parent (task VmSize max %d MiB)'
                             % (vmax // MiB))
                    if not (sig_attr and vmax >= ATTR * C_W):
                        halt('S-sys', 'unattributed worker death: exit %s, worker %d task %d, task VmSize max '
                             '%d MiB, VmPeak seen %d MiB' % (code, wid[w.p.pid], w.ntask, vmax // MiB, peak // MiB))
                    cat = 'resource-limited (worker death)'
                res = isolation(key, others)
                try:
                    nw = new_worker()
                    res['I-6'] = True
                except StopRun as e:
                    raise StopRun('S-res', 'I-6: ' + e.detail)
                workers[workers.index(w)] = nw
                watch.append((others, 2))
                rec = dict(base, status=cat, reading='undecided', isolation=res)
                if msg_ok:
                    rec['cpu_in_task'] = out.get('cpu_in_task')
                write(rec)
                events.append({'key': list(key), 'category': cat, 'exit': code, 'cpu': c, 'cpu_source': csrc,
                               'task_vmax': vmax, 'isolation': res, 'replacement': nw.hello})
                done.append(tid)
            # whole-run conditions
            ma = mem_reader()
            if ma is None or ma < MEM_RUN:
                raise StopRun('S-res', 'MemAvailable %s below 1.0 GiB' % ma)
            if disk_free() < DISK_STOP:
                raise StopRun('S-res', 'free disk below 500 MB')
            if checks is not None:
                why = checks()
                if why:
                    raise StopRun(*why)
            if used + live_cpu() >= cap:
                cap_hit = True
            if ledger.total() + live_cpu() >= total_limit:
                total_hit = True
            if cap_hit or total_hit:
                for w in workers:
                    if w.task is None:
                        continue
                    st = queue[w.task][0]
                    c = max(w.kill() - w.cpu0, 0.0)
                    charge(st, c)
                    write({'key': list(queue[w.task][3]), 'stratum': st, 'stage': name, 'status': 'stopped',
                           'task_cpu': c})
                    stopped.append(w.task)
                    w.task = None
                notrun.extend(pending)
                pending = []
    except StopRun as e:
        stop = (e.cat, e.detail)
        for w in workers:
            if w.task is None or not w.p.is_alive():
                continue
            st = queue[w.task][0]
            c = max(w.kill() - w.cpu0, 0.0)
            charge(st, c)
            write({'key': list(queue[w.task][3]), 'stratum': st, 'stage': name, 'status': 'stopped',
                   'task_cpu': c})
            stopped.append(w.task)
            w.task = None
        notrun.extend(pending)
        pending = []
    finally:
        for w in workers:
            if w.p.is_alive():
                try:
                    w.conn.send(None)
                except (BrokenPipeError, OSError):
                    pass
                w.p.join(timeout=10)
                if w.p.is_alive():
                    w.kill()
            else:
                w.p.join(timeout=1)
        fo.close()
        if fc:
            fc.close()
    rep = {'stage': name, 'cap': cap, 'used': used, 'used_stratum': used_st, 'n_tasks': len(queue),
           'done': len(done), 'stopped': [list(queue[i][3]) for i in stopped],
           'not_run': [list(queue[i][3]) for i in notrun], 'cap_hit': cap_hit, 'total_hit': total_hit,
           'stop': stop, 'events': events, 'workers': hs, 'sizes': sizes}
    log('stage %s: %d of %d tasks done, %d stopped, %d not run; CPU %.0f s of cap %.0f s; total so far %.0f s%s'
        % (name, len(done), len(queue), len(stopped), len(notrun), used, cap, ledger.total(),
           ('; STOP %s: %s' % stop) if stop else ''))
    return rep


def wait_conns(conns, timeout):
    from multiprocessing.connection import wait
    return wait(conns, timeout=timeout)


def controls3_entry(conn, outdir):
    """The AMEND-3 controls under their original memory conditions: no address-space cap on this
    process (the soft limit inherited from the parent is lifted to the hard limit), so their own
    K-cap workers are uncapped as in AMEND-3. stderr goes to amend4/controls3.stderr."""
    import traceback
    hard = resource.getrlimit(resource.RLIMIT_AS)[1]
    resource.setrlimit(resource.RLIMIT_AS, (hard, hard))
    fd = os.open(os.path.join(outdir, 'controls3.stderr'), os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o644)
    os.dup2(fd, 2)
    os.close(fd)
    try:
        _load()
        ok, cpu = A3.controls(outdir)
        rec = {'status': 'done', 'green': ok, 'cpu': cpu}
    except BaseException as e:
        traceback.print_exc()
        sys.stderr.flush()
        rec = {'status': 'exception', 'exception': repr(e)}
    try:
        conn.send(rec)
    except BaseException:
        traceback.print_exc()
        sys.stderr.flush()


def run_controls3(outdir, mem_reader=mem_available):
    """Runs controls3_entry in its own process while the parent watches MemAvailable (stop below
    1.0 GiB: the process is terminated). Returns (record or None, exit code, lifetime CPU, note)."""
    import multiprocessing as mp
    ctx = mp.get_context('spawn')
    conn, child = ctx.Pipe()
    p = ctx.Process(target=controls3_entry, args=(child, outdir), daemon=False)
    p.start()
    child.close()
    rec, note = None, None
    while True:
        if conn.poll(POLL):
            try:
                rec = conn.recv()
            except (EOFError, OSError):
                note = 'process ended without a record'
            break
        ma = mem_reader()
        if ma is None or ma < MEM_RUN:
            note = 'MemAvailable %s below 1.0 GiB: process terminated by the parent' % ma
            p.terminate()
            break
        if not p.is_alive() and not conn.poll(0):
            note = 'process ended without a record'
            break
    r0 = children_cpu()
    p.join(timeout=60)
    r1 = children_cpu()
    return rec, p.exitcode, r1 - r0, note


def run_single(kind, args, env=True):
    """One computation in one capped worker; returns (record, lifetime CPU of the worker)."""
    w = start_worker(env=env)
    w.conn.send((0, kind, args))
    try:
        _, out, cert = w.conn.recv()
    except (EOFError, OSError):
        out = {'stage': kind, 'status': 'worker ended without a result'}
    try:
        w.conn.send(None)
    except (BrokenPipeError, OSError):
        pass
    code, life = w.reap()
    out['exit'] = code
    return out, (life if life is not None else DEAD_CHARGE)


# ---------------------------------------------------------------- K-mem, K-bypass, K-frozen (D7)

def kmem_positive(mod, outdir, say):
    """K-mem (a)-(c) with mod's scheduler and workers (mod is this module or a mutant)."""
    tmp = os.path.join(outdir, 'kmem.tmp')
    ctmp = os.path.join(outdir, 'kmem-certs.tmp.gz')
    for p in (tmp, ctmp):
        if os.path.exists(p):
            os.remove(p)
    gzip.open(ctmp, 'wt').close()
    q = [('K', 'burn', 8.0, ('burn', 0)), ('K', 'kmem-guard', KMEM_POLYGON, ('a', 0)),
         ('K', 'kmem-alloc', None, ('b', 0)), ('K', 'kmem-abort', None, ('c', 0))]
    q += [('K', 'burn', 0.3, ('next', i)) for i in range(4)]
    led = mod.Ledger(0.0)
    src = getattr(mod, '_SRC', None)
    rep = mod.run_stage('K-mem', q, 10 ** 9, led, tmp, ctmp, nworkers=4, log=lambda s: None, total_limit=10 ** 9,
                        src=src)
    recs = {tuple(r['key']): r for r in (json.loads(l) for l in open(tmp))}
    nlines = sum(1 for _ in open(tmp))
    ncert = sum(1 for _ in gzip.open(ctmp, 'rt'))
    sizes_ok = os.path.getsize(tmp) == rep['sizes']['rec'] and nlines == len(q) == len(recs) and ncert == 0
    os.remove(tmp)
    os.remove(ctmp)
    hello = {h['pid']: h['hello'] for h in rep['workers'] if h['hello']}
    ra, rb, rc = recs.get(('a', 0), {}), recs.get(('b', 0), {}), recs.get(('c', 0), {})
    Bs = {i: h['B'] for i, h in enumerate(x['hello'] for x in rep['workers']) if h}
    B_a = Bs.get(ra.get('worker'))
    ok_a = ra.get('status') == 'resource-limited (guard)' and B_a is not None and ra.get('vm_peak') is not None \
        and ra['vm_peak'] - B_a <= 64 * MiB and ra.get('guard', {}).get('sum', 0) > ra.get('guard', {}).get('M_task', 0)
    ok_b = rb.get('status') == 'resource-limited (memory cap)'
    ok_c = rc.get('status') == 'resource-limited (worker death)' and rc.get('cpu_source') == 'RUSAGE_CHILDREN' \
        and rc.get('task_cpu', 0) > 0
    ok_burn = recs.get(('burn', 0), {}).get('status') == 'done'
    ok_next = all(recs.get(('next', i), {}).get('status') == 'done' for i in range(4))
    ev = rep['events']
    ok_iso = len(ev) == 2 and all(all(e['isolation'].get(k) for k in ('I-1', 'I-2 alive', 'I-3', 'I-4', 'I-5', 'I-6'))
                                  for e in ev)
    ok_fresh = ra.get('worker_task_no') == 1 and rc.get('worker_task_no') == 1
    ok = (rep['stop'] is None and ok_a and ok_b and ok_c and ok_burn and ok_next and ok_iso and sizes_ok and ok_fresh)
    say('  K-mem run: stop %s; worker baselines B %s MiB; handshakes %d'
        % (rep['stop'], [round(b / MiB) for b in Bs.values()], len(rep['workers'])))
    H_a = [x['hello'] for x in rep['workers']][ra['worker']] if ra.get('worker') is not None else None
    say('  (a) %s; guard sum %s > M_task %s; task VmPeak - B = %s MiB (handshake VmPeak - B = %s MiB)' % (
        ra.get('status'), ra.get('guard', {}).get('sum'), ra.get('guard', {}).get('M_task'),
        None if B_a is None or ra.get('vm_peak') is None else (ra['vm_peak'] - B_a) / MiB,
        None if not H_a else (H_a['vm_peak'] - H_a['B']) / MiB))
    say('  (b) %s (exit %s)' % (rb.get('status'), rb.get('exit')))
    say('  (c) %s (exit %s; task VmSize max %s MiB; CPU %s s from %s)' % (
        rc.get('status'), rc.get('exit'), (rc.get('task_vmax') or 0) // MiB, round(rc.get('task_cpu', 0), 2),
        rc.get('cpu_source')))
    say('  burn task %s; next tasks done %s; isolation events %d, all items passed %s (I-6: replacement '
        'handshake); record file size equals the recorded size, one record per task, no certificate %s; (a) and (c) '
        'on fresh workers %s'
        % (recs.get(('burn', 0), {}).get('status'), ok_next, len(ev), ok_iso, sizes_ok, ok_fresh))
    return ok, {'a': ok_a, 'b': ok_b, 'c': ok_c, 'rep_stop': rep['stop']}


def kmem_negative(name, q, expect, outdir, mem_reader=None):
    tmp = os.path.join(outdir, 'kmem.tmp')
    if os.path.exists(tmp):
        os.remove(tmp)
    led = Ledger(0.0)
    rep = run_stage('K-mem ' + name, q, 10 ** 9, led, tmp, None, nworkers=4, log=lambda s: None,
                    total_limit=10 ** 9, mem_reader=mem_reader or mem_available)
    recs = [json.loads(l) for l in open(tmp)]
    os.remove(tmp)
    return rep['stop'] is not None and rep['stop'][0] == expect, rep, recs


def mutant(old, new):
    src = open(os.path.abspath(__file__)).read()
    assert src.count(old) == 1, old
    msrc = src.replace(old, new)
    ns = {'__name__': 'amend4_mutant', '__file__': os.path.abspath(__file__)}
    exec(compile(msrc, 'amend4-mutant', 'exec'), ns)
    ns['_load']()
    ns['worker_boot'] = worker_boot        # the process entry stays this module's (picklable)
    import types
    m = types.SimpleNamespace(**ns)
    m._SRC = msrc
    return m


def controls(outdir):
    lines = []
    green = {}

    def say(s):
        lines.append(s)
        print(s, flush=True)

    def mark(name, ok, text):
        green[name] = bool(ok)
        say('%s: %s -> %s' % (name, text, 'green' if ok else 'FAILED'))
    _load()
    # --- every AMEND-3 control, at this code, in its own process under AMEND-3's memory conditions
    rec, code3, cpu3, note3 = run_controls3(outdir)
    diag = {'exit': code3, 'record': rec, 'note': note3, 'cpu': cpu3,
            'controls_out_present': os.path.exists(os.path.join(outdir, 'controls.out'))}
    with open(os.path.join(outdir, 'controls3.json'), 'w') as fh:
        json.dump(diag, fh, indent=1, sort_keys=True)
    say('AMEND-3 controls process: exit %s; record %s; note %s; CPU %.1f s; stderr in controls3.stderr (%d bytes)'
        % (code3, rec, note3, cpu3, os.path.getsize(os.path.join(outdir, 'controls3.stderr'))
           if os.path.exists(os.path.join(outdir, 'controls3.stderr')) else -1))
    if not (code3 == 0 and rec is not None and rec.get('status') == 'done' and rec.get('green') is True
            and diag['controls_out_present']):
        mark('AMEND-3 controls rerun', False, 'the AMEND-3 controls did not complete green; no further control '
             'is run (diagnostics in controls3.json and controls3.stderr)')
        cpu = self_cpu() + children_cpu()
        say('failed controls: %s' % [k for k, v in green.items() if not v])
        say('AMEND-4 controls CPU %.1f s (controls process and its reaped children, AMEND-3 controls included)' % cpu)
        say('AMEND-4 controls green: False')
        with open(os.path.join(outdir, 'controls-amend4.out'), 'w') as fh:
            fh.write('\n'.join(lines) + '\n')
        return False, cpu
    a3 = open(os.path.join(outdir, 'controls.out')).read().splitlines()
    ref = open(os.path.join(A3DIR, 'controls.out')).read().splitlines()
    cpu_line = lambda l: l.startswith('controls CPU ')
    diff = [i for i, (x, y) in enumerate(zip(a3, ref)) if x != y and not (cpu_line(x) and cpu_line(y))]
    same = not diff and len(a3) == len(ref)
    for l in a3:
        say(l)
    say('== AMEND-4 controls ==')
    mark('AMEND-3 controls rerun', rec.get('green') is True and a3[-1] == 'AMEND-3 controls green: True' and same,
         'green %s; equal to amend3/controls.out except the CPU line: %s (%d lines; differing %s); worker CPU %.1f s'
         % (rec.get('green'), same, len(a3), diff[:5], cpu3))
    # --- K-frozen
    bad = frozen_mismatch()
    mark('K-frozen files', not bad, 'SHA-256 of the %d amend3/ and comp/ files at %s: equal %s'
         % (len(FROZEN), BASE[:8], bad or 'all'))
    rl = [l for l in a3 if l.startswith('K-replay positive')]
    mark('K-frozen K-replay', len(rl) == 1 and '68 regenerated label stages equal their records' in rl[0]
         and rl[0].endswith('green'), (rl[0] if rl else 'no K-replay line'))
    budget = (TOTAL, CPU_BEFORE, RESERVE, CAP4, CAP5, MARGIN) == (39600.0, 7882.0, 1800.0, 11000.0, 18618.0, 300.0) \
        and RESERVE + CAP4 + CAP5 + MARGIN == TOTAL - CPU_BEFORE == 31718.0
    mark('K-frozen budget', budget, 'TOTAL %.0f, CPU_BEFORE %.0f, reserve %.0f, stage 4 %.0f, stage 5 %.0f, '
         'margin %.0f; sum %.0f' % (TOTAL, CPU_BEFORE, RESERVE, CAP4, CAP5, MARGIN, RESERVE + CAP4 + CAP5 + MARGIN))
    say('guard coefficients: beta_orb %s, beta_exp %s, beta_chk %s; C_W %d MiB, C_P %d MiB' % (
        BETA_ORB, BETA_EXP, BETA_CHK, C_W // MiB, C_P // MiB))
    # --- K-mem positive
    ok, _ = kmem_positive(sys.modules[__name__], outdir, say)
    mark('K-mem (a)-(c)', ok, 'guard, memory cap and worker death read as specified; isolation, sizes, '
         'replacement and the next task as specified')
    # --- K-mem negatives
    ok, rep, _ = kmem_negative('d', [('K', 'burn', 3.0, ('burn', 0)), ('K', 'kmem-kill9', None, ('d', 0))],
                               'S-res', outdir)
    mark('K-mem (d) SIGKILL from a third process', ok, 'stop %s' % (rep['stop'],))
    ok, rep, _ = kmem_negative('e', [('K', 'burn', 3.0, ('burn', 0)), ('K', 'kmem-exit3', None, ('e', 0))],
                               'S-sys', outdir)
    mark('K-mem (e) exit status 3 at low VmSize', ok, 'stop %s' % (rep['stop'],))
    n_calls = [0]

    def inject():
        n_calls[0] += 1
        return mem_available() if n_calls[0] <= 3 else GiB // 2
    ok, rep, _ = kmem_negative('f', [('K', 'burn', 3.0, ('burn', i)) for i in range(4)], 'S-res', outdir,
                               mem_reader=inject)
    mark('K-mem (f) injected MemAvailable 0.5 GiB', ok, 'stop %s' % (rep['stop'],))
    q = [('K', 'kmem-large', None, ('large', 0))] + [('K', 'burn', 6.0, ('burn', i)) for i in range(3)] + \
        [('K', 'kmem-segv', None, ('g', 0))]
    ok, rep, recs = kmem_negative('g', q, 'S-sys', outdir)
    lg = [r for r in recs if r['key'] == ['large', 0]]
    sg = [r for r in recs if r['key'] == ['g', 0]]
    same_w = bool(lg) and bool(sg) and lg[0].get('status') == 'done' and sg[0].get('worker') == lg[0].get('worker') \
        and sg[0].get('worker_task_no') == 2 and 'unattributed' in (rep['stop'] or ('', ''))[1]
    peak_hi = False
    if rep['stop']:
        try:
            peak_hi = int(rep['stop'][1].split('VmPeak seen ')[1].split(' MiB')[0]) * MiB >= ATTR * C_W
        except (IndexError, ValueError):
            peak_hi = False
    mark('K-mem (g) SIGSEGV at low task VmSize after a large task', ok and same_w and peak_hi,
         'stop %s; on the worker of the large task: %s; its lifetime VmPeak above 0.75 C_W: %s'
         % (rep['stop'], same_w, peak_hi))
    # --- K-bypass: two mutants built in memory
    m1 = mutant('        if sum(est.values()) > m_task:\n', '        if False:\n')
    ok1, parts = kmem_positive(m1, outdir, lambda s: say('  [mutant: guard comparison removed]' + s))
    mark('K-bypass guard comparison removed', not ok1 and not parts['a'],
         'K-mem fails: %s; (a) reads guard: %s' % (not ok1, parts['a']))
    m2 = mutant('    resource.setrlimit(resource.RLIMIT_AS, (C_W, C_W))\n', '    pass\n')
    ok2, parts = kmem_positive(m2, outdir, lambda s: say('  [mutant: setrlimit skipped]' + s))
    hs_fail = parts['rep_stop'] is not None and parts['rep_stop'][0] == 'S-res' and 'RLIMIT_AS' in parts['rep_stop'][1]
    mark('K-bypass setrlimit skipped', not ok2 and hs_fail, 'K-mem fails: %s; handshake stop: %s'
         % (not ok2, parts['rep_stop']))
    failed = [k for k, v in green.items() if not v]
    cpu = self_cpu() + children_cpu()
    say('failed controls: %s' % (failed or 'none'))
    say('AMEND-4 controls CPU %.1f s (controls process and its reaped children, AMEND-3 controls included)' % cpu)
    say('AMEND-4 controls green: %s' % (not failed))
    with open(os.path.join(outdir, 'controls.out'), 'w') as fh:
        fh.write('\n'.join(lines) + '\n')
    return not failed, cpu


# ---------------------------------------------------------------- the run (D5, D6)

def load_jsonl(path):
    return [json.loads(l) for l in open(path)] if os.path.exists(path) else []


def queues():
    """Stage-4 queue (D5): order4 entries without an AMEND-3 stage-4 record 'done' or 'cpu limit';
    stage-5 queue: all order4 entries. The label record each task replays (K-replay) is the one
    AMEND-3's run used: its stage-1 or stage-1D record, or the AMEND-2 record."""
    new, old, pres, models, meta = A3.instance_plan()
    spec_of = {k: spec for spec, keys in models.items() for k in keys}
    lab, st1, col = A3.label_state(A3DIR, pres)
    order4 = json.load(open(os.path.join(A3DIR, 'order4.json')))
    rec4 = {A3.tkey(r['key']): r['status'] for r in load_jsonl(os.path.join(A3DIR, 'stage4.jsonl'))}
    ent = []
    for st, k in order4:
        k = tuple(k)
        r = lab[k] if k in lab else pres[k]
        oldr = {x: r[x] for x in list(RN.REC_KEYS) + ['ctl5'] if x in r}
        ent.append((st, k, oldr))
    q4 = [(st, '4', (spec_of[k], k, oldr, LIMIT), k) for i, (st, k, oldr) in enumerate(ent)
          if rec4.get(k) not in ('done', 'cpu limit')]
    q5 = [(st, '5', (spec_of[k], k, oldr, LIMIT), k) for st, k, oldr in ent]
    first = next(i for i, (st, k, oldr) in enumerate(ent) if rec4.get(k) not in ('done', 'cpu limit'))
    return q4, q5, first


def run(outdir, controls_cpu):
    log_path = os.path.join(outdir, 'run.log')

    def log(s):
        with open(log_path, 'a') as fh:
            fh.write(s + '\n')
        print(s, flush=True)
    co = os.path.join(outdir, 'controls.out')
    if not os.path.exists(co) or open(co).read().splitlines()[-1] != 'AMEND-4 controls green: True':
        log('no run: the controls are not green')
        return
    sched = {'cpu_before': CPU_BEFORE, 'controls_cpu': controls_cpu, 'machine': machine(), 'stages': {},
             'budget': {'TOTAL': TOTAL, 'reserve': RESERVE, 'cap4': CAP4, 'cap5': CAP5, 'margin': MARGIN}}
    ledger = Ledger(CPU_BEFORE + FAILED_CONTROLS_CHARGE + controls_cpu)
    sched['failed_controls_charge'] = FAILED_CONTROLS_CHARGE

    def save():
        sched['total_cpu'] = ledger.total()
        with open(os.path.join(outdir, 'sched.json'), 'w') as fh:
            json.dump(sched, fh, indent=1, sort_keys=True)

    def a3_check():
        bad = frozen_mismatch('amend3/')
        return ('S-int', 'files under amend3/ changed: %s' % bad) if bad else None
    stop = None
    m = sched['machine']
    log('launch: MemTotal %d MiB, MemAvailable %d MiB, swap %d MiB, cgroup %s, disk free %d MiB'
        % (m['MemTotal'] // MiB, m['MemAvailable'] // MiB, m['SwapTotal'] // MiB,
           {k: v for k, v in m.items() if k.startswith('cgroup')}, m['disk_free'] // MiB))
    log('aggregate cap of the run (4 C_W + C_P): %d MiB' % ((4 * C_W + C_P) // MiB))
    if m['MemAvailable'] < MEM_LAUNCH:
        stop = ('S-res', 'MemAvailable %d MiB below 14.5 GiB at launch' % (m['MemAvailable'] // MiB))
    elif m['disk_free'] < DISK_STOP:
        stop = ('S-res', 'free disk below 500 MB at launch')
    else:
        stop = a3_check()
    certs = os.path.join(outdir, 'certs.jsonl.gz')
    if stop is None:
        _load()
        q4, q5, first = queues()
        log('stage-4 queue: %d candidates from order4 index %d; stage-5 queue: %d' % (len(q4), first, len(q5)))
        sched['queue4'] = {'n': len(q4), 'first_index': first}
        cap4 = CAP4 - max(controls_cpu - (RESERVE - FAILED_CONTROLS_CHARGE), 0.0)
        rep = run_stage('4', q4, cap4, ledger, os.path.join(outdir, 'stage4.jsonl'), certs, log=log,
                        total_limit=TOTAL - MARGIN)
        sched['stages']['4'] = rep
        save()
        stop = rep['stop'] or a3_check()
        if stop is None and rep['total_hit']:
            stop = ('S-bud', 'ledger total reached TOTAL - 300 s')
        if stop is None:
            carry = max(cap4 - rep['used'], 0.0) if not rep['cap_hit'] else 0.0
            rep = run_stage('5', q5, CAP5 + carry, ledger, os.path.join(outdir, 'stage5.jsonl'), certs, log=log,
                            total_limit=TOTAL - MARGIN)
            rep['carry_in'] = carry
            sched['stages']['5'] = rep
            save()
            stop = rep['stop'] or a3_check()
            if stop is None and rep['total_hit']:
                stop = ('S-bud', 'ledger total reached TOTAL - 300 s')
    sched['stop'] = list(stop) if stop else None
    sched['end'] = ('STOP %s: %s' % stop) if stop else 'all stages finished or reached their caps'
    save()
    log('stages ended: %s; total CPU %.0f s' % (sched['end'], ledger.total()))
    # the reserve: summary, then the replay of the new certificates
    rec, c = run_single('summary', outdir)
    ledger.tasks += c
    sched['summary_cpu'] = c
    log('summary: %s; CPU %.1f s' % (rec.get('status'), c))
    rec, c = run_single('replay', outdir)
    ledger.tasks += c
    sched['replay_cpu'] = c
    sched['replay_accepted'] = rec.get('accepted')
    log('replay: all accepted %s; CPU %.1f s' % (rec.get('accepted'), c))
    bad = frozen_mismatch('amend3/')
    sched['amend3_unchanged_at_end'] = not bad
    save()
    log('run ended; amend3/ unchanged: %s; total CPU %.0f s of %.0f s' % (not bad, ledger.total(), TOTAL))


# ---------------------------------------------------------------- summary and verdict (D8)

SUBS = ('simplex-embeddable', 'nonclassical')
BAD = ('stopped', 'not run')
UCAT = {'undecided': 'routine', 'cpu limit': 'CPU limit', 'orbit cap': 'routine',
        'resource-limited (guard)': 'resource-limited', 'resource-limited (memory cap)': 'resource-limited',
        'resource-limited (worker death)': 'resource-limited'}


def merged_state(outdir):
    """amend3/ and amend4/ together (D5): an AMEND-4 record overrides the AMEND-3 one."""
    S, pres, models, meta = A3.instance_state(A3DIR)
    r4 = {A3.tkey(r['key']): r for r in load_jsonl(os.path.join(A3DIR, 'stage4.jsonl'))}
    r4.update({A3.tkey(r['key']): r for r in load_jsonl(os.path.join(outdir, 'stage4.jsonl'))})
    r5 = {A3.tkey(r['key']): r for r in load_jsonl(os.path.join(outdir, 'stage5.jsonl'))}
    for k, e in S.items():
        if e['l1'] != 'mixing':
            continue
        pse = k in pres and pres[k].get('embed') == 'simplex-embeddable'
        r = r4.get(k)
        e['sub_u'] = None
        if pse:
            e['sub'], e['sub_src'] = 'simplex-embeddable', 'LP (AMEND-2)'
        elif r is not None and r.get('embed'):
            e['sub'], e['sub_src'] = r['embed'], r['embed_source']
        elif r is not None and r['status'] in UCAT:
            e['sub'], e['sub_u'] = 'undecided', UCAT[r['status']]
        elif r is not None and r['status'] == 'stopped':
            e['sub'] = 'stopped'
        elif r is not None:
            e['sub'], e['sub_u'] = 'undecided', 'other: ' + r['status']
        elif k in pres:
            e['sub'], e['sub_u'] = 'undecided', 'CPU limit'          # AMEND-2 reading at the 60 s limit
        else:
            e['sub'] = 'not run'
        r = r5.get(k)
        e['head_u'] = None
        e['exponent'] = None
        if pse:
            e['head'], e['exponent'] = pres[k]['head'], pres[k].get('exponent')
            if e['head'] == 'undecided':
                e['head_u'] = 'routine'                                # AMEND-2 B8 routine reading
        elif r is not None and r['status'] == 'done':
            e['head'], e['exponent'] = r['head'], r.get('exponent')
            if e['head'] == 'undecided':
                e['head_u'] = 'routine'
        elif r is not None and r['status'] in UCAT:
            e['head'], e['head_u'] = 'undecided', UCAT[r['status']]
        elif r is not None and r['status'] == 'stopped':
            e['head'] = 'stopped'
        elif r is not None:
            e['head'], e['head_u'] = 'undecided', 'other: ' + r['status']
        else:
            e['head'] = 'not run'
        ex = e['exponent'] or {}
        e['p2'] = ex.get('R2') == 'yes' or ex.get('C2') == 'yes'
        e['p2_excluded'] = ex.get('R2') == 'no' and ex.get('C2') == 'no'
    return S, pres, models, meta


def summary(outdir):
    from collections import Counter, defaultdict
    _load()
    t0 = time.process_time()
    lines = []

    def P(s=''):
        lines.append(s)
        print(s, flush=True)
    co = os.path.join(outdir, 'controls.out')
    green = os.path.exists(co) and open(co).read().splitlines()[-1] == 'AMEND-4 controls green: True'
    sp = os.path.join(outdir, 'sched.json')
    sched = json.load(open(sp)) if os.path.exists(sp) else {}
    S, pres, models, meta = merged_state(outdir)
    fails = []
    for st in ('4', '5'):
        for r in load_jsonl(os.path.join(outdir, 'stage%s.jsonl' % st)):
            if r.get('control_failure'):
                fails.append((st, r['key']))
    stop = sched.get('stop')
    ended = 'stop' in sched
    P('AMEND-4 controls green: %s; AMEND-4 instance control failures: %d; run end: %s'
      % (green, len(fails), sched.get('end', 'run not finished')))
    ok_verdict = green and not fails and ended and (stop is None or stop[0] == 'S-bud')
    by = defaultdict(list)
    for e in S.values():
        by[e['fam']].append(e)
    STR = A3.STRATA
    mx_all = [e for e in S.values() if e['l1'] == 'mixing']
    P('')
    P('stage-4 and stage-5 coverage per family (mixing instances; 18 preserved simplex-embeddable included):')
    for fm in STR:
        mx = [e for e in by[fm] if e['l1'] == 'mixing']
        c4 = Counter('decided' if e['sub'] in SUBS else (e['sub_u'] if e['sub'] == 'undecided' else e['sub'])
                     for e in mx)
        c5 = Counter('decided' if e['head'] not in ('undecided',) + BAD else
                     (e['head_u'] if e['head'] == 'undecided' else e['head']) for e in mx)
        P('  %-5s mixing %3d  stage 4: %s' % (fm, len(mx), dict(sorted(c4.items(), key=lambda kv: str(kv[0])))))
        P('  %-5s            stage 5: %s' % (fm, dict(sorted(c5.items(), key=lambda kv: str(kv[0])))))
    for st, rep in sorted(sched.get('stages', {}).items()):
        P('  stage %s CPU %.0f s of cap %.0f s; per stratum %s; done %d, stopped %d, not run %d; events %d'
          % (st, rep['used'], rep['cap'], {b: round(v) for b, v in rep['used_stratum'].items()}, rep['done'],
             len(rep['stopped']), len(rep['not_run']), len(rep['events'])))
    if 'total_cpu' in sched:
        P('  total CPU (AMEND-3 run 7,882 s, AMEND-4 controls and stages): %.0f s of %.0f s'
          % (sched['total_cpu'], TOTAL))
    # ---- objective 1: classicality sub-label of the mixing instances
    P('')
    P('objective 1, classicality sub-label of the mixing instances, per family '
      '(established: certified reading; undecided by category; not run or stopped):')
    for fm in STR:
        mx = [e for e in by[fm] if e['l1'] == 'mixing']
        P('  %-5s %s' % (fm, dict(Counter((e['sub'], e.get('sub_src') or e.get('sub_u') or '-') for e in mx))))
    nc = [e for e in mx_all if e['sub'] == 'nonclassical']
    P('  nonclassical (certified, by source): %s; distinct fragments are reported in the record'
      % dict(Counter(e['sub_src'] for e in nc)))
    # ---- objective 2: exponent readings
    P('')
    P('objective 2, exponent readings (stage 5) over successfully evaluated instances, per family:')
    for fm in STR:
        mx = [e for e in by[fm] if e['l1'] == 'mixing']
        ev = [e for e in mx if e['head'] not in ('undecided',) + BAD]
        P('  %-5s evaluated %d of %d; heads %s; p=2 compatible %d; p=2 excluded over R and C %d; '
          'by sub-label %s' % (fm, len(ev), len(mx), dict(Counter(e['head'] for e in ev)),
                               sum(1 for e in mx if e['p2']), sum(1 for e in mx if e['p2_excluded']),
                               dict(Counter((e['head'], e['sub']) for e in ev))))
    bt = [e for e in mx_all if e['head'] == 'Born-type candidate']
    P('  Born-type candidates (selection within the tested p in {2,3,4}, F in {R,C}): %d%s'
      % (len(bt), ''.join('\n    %s (%s; sub-label %s)' % (A3.ident(e['key']), e['fam'], e['sub']) for e in bt)))
    P('')
    if not ok_verdict:
        P('no verdict: AMEND-4 controls not green, an instance control failed, the run did not end, or it '
          'stopped on a whole-run stop other than S-bud; readings only')
        P('summary CPU %.1f s' % (time.process_time() - t0))
        open(os.path.join(outdir, 'summary.out'), 'w').write('\n'.join(lines) + '\n')
        return lines
    N_GRID, N_PRES = A3.N_GRID, A3.N_PRES
    n = sum(1 for e in S.values() if e['l1'] not in BAD)
    u = sum(1 for e in S.values() if e['l1'] == 'undecided')
    cov = 'over %d of 13,136 instances (3,485 preserved, %d new); %d undecided at stage 1; %d not run or stopped' % (
        n, n - N_PRES, u, N_GRID - n)

    def ucount(mx, f, fu):
        und = [e for e in mx if e[f] == 'undecided']
        c = Counter(e[fu] for e in und)
        return len(und), c.get('routine', 0), c.get('CPU limit', 0), c.get('resource-limited', 0), \
            len(und) - c.get('routine', 0) - c.get('CPU limit', 0) - c.get('resource-limited', 0)

    def s1cov(es):
        return 'stage 1: %d of %d completed, %d undecided, %d stopped or not run, C3.1 seeded model order' % (
            sum(1 for e in es if e['l1'] not in ('undecided',) + BAD), len(es),
            sum(1 for e in es if e['l1'] == 'undecided'), sum(1 for e in es if e['l1'] in BAD))

    def s4cov(es):
        mx = [e for e in es if e['l1'] == 'mixing']
        un, u1, u2, u3, uo = ucount(mx, 'sub', 'sub_u')
        return ('stage 4: %d of %d mixing instances decided (LP %d, S3 %d), %d undecided (routine %d, CPU limit %d, '
                'resource-limited %d%s), %d stopped or not run, (n_rays, dimQ) order of C6' % (
                    sum(1 for e in mx if e['sub'] in SUBS), len(mx),
                    sum(1 for e in mx if e['sub'] in SUBS and e.get('sub_src', '').startswith('LP')),
                    sum(1 for e in mx if e.get('sub_src') == 'S3'), un, u1, u2, u3,
                    (', other %d' % uo) if uo else '', sum(1 for e in mx if e['sub'] in BAD)))

    def s5cov(es):
        mx = [e for e in es if e['l1'] == 'mixing']
        un, u1, u2, u3, uo = ucount(mx, 'head', 'head_u')
        return ('stage 5: %d of %d mixing instances with a head, %d undecided (routine %d, CPU limit %d, '
                'resource-limited %d%s), %d stopped or not run, (n_rays, dimQ) order of C6' % (
                    sum(1 for e in mx if e['head'] not in ('undecided',) + BAD), len(mx), un, u1, u2, u3,
                    (', other %d' % uo) if uo else '', sum(1 for e in mx if e['head'] in BAD)))
    LABS1 = A3.LABS1

    def row(fm, label):
        es = by[fm]
        mx = [e for e in es if e['l1'] == 'mixing']
        if label in LABS1:
            w = [e for e in es if e['l1'] == label]
            incomplete = any(e['l1'] in BAD for e in es)
            und = sum(1 for e in es if e['l1'] == 'undecided')
            covs = s1cov(es)
        elif label in SUBS:
            w = [e for e in mx if e['sub'] == label]
            incomplete = any(e['l1'] in BAD for e in es) or any(e['sub'] in BAD for e in mx)
            und = sum(1 for e in es if e['l1'] == 'undecided') + sum(1 for e in mx if e['sub'] == 'undecided')
            covs = s1cov(es) + '; ' + s4cov(es)
        else:
            w = [e for e in mx if e['head'] == label]
            incomplete = any(e['l1'] in BAD for e in es) or any(e['head'] in BAD for e in mx)
            und = sum(1 for e in es if e['l1'] == 'undecided') + sum(1 for e in mx if e['head'] == 'undecided')
            covs = s1cov(es) + '; ' + s5cov(es)
        if not any(e['l1'] not in ('undecided',) + BAD for e in es):
            incomplete = True
        if w:
            wsel = sorted(w, key=lambda e: e['preserved'])[0]
            return 1, '%s exists in %s (witness: %s)' % (label, fm, A3.ident(wsel['key'])), wsel, covs
        if incomplete:
            return 2, '%s not found within the investigated subset of %s (%s)' % (label, fm, covs), None, covs
        if und:
            return 3, '%s in %s: unresolved (%d undecided)' % (label, fm, und), None, covs
        return 4, 'no %s in %s' % (label, fm), None, covs
    P('VERDICT (AMEND-3 C10 table with AMEND-4 D8; generated from the measurements over green controls%s)'
      % ('; coverage-qualified at the budget stop' if stop else ''))
    P('Coverage prefix: ' + cov)
    rows = {}
    for fm in STR:
        P('')
        P('%s:' % fm)
        for label in LABS1 + SUBS + ('Born-type candidate',):
            rw, text, wit, covs = row(fm, label)
            rows[(fm, label)] = rw
            P('  [%s] %s' % (cov, text))
            if rw == 1:
                P('      (%s)' % covs)
                src = wit.get('src1') if label in LABS1 else wit.get('sub_src', 'stage 5')
                P('      witness source: %s' % src)
    P('')
    P('Family lines (template of AMEND-3 C10 with the representability clause of AMEND-4 D8):')
    t = lambda v: {True: 'T', False: 'F', None: 'u'}[v]
    for fm in STR:
        es = by[fm]
        mx = [e for e in es if e['l1'] == 'mixing']
        c = Counter(e['l1'] for e in es)
        parts = []
        if not mx and not c['classical-noisy'] and not c['stochastic']:
            parts.append('no non-monomial action found')
        if c['classical-noisy']:
            parts.append('classical-noisy (simplex by theorem: %d)'
                         % sum(1 for e in es if e['l1'] == 'classical-noisy' and e['sbt']))
        if c['stochastic']:
            parts.append('stochastic')
        if mx:
            b1 = sum(1 for e in mx if e['sub'] == 'nonclassical' and e.get('sub_src') == 'LP')
            b2 = sum(1 for e in mx if e['sub'] == 'nonclassical' and e.get('sub_src') == 'S3')
            un, u1, u2, u3, uo = ucount(mx, 'sub', 'sub_u')
            parts.append('mixing: %d instances, of which simplex-embeddable %d, nonclassical %d (by LP %d, by S3 %d), '
                         'undecided %d (routine %d, CPU limit %d, resource-limited %d), stopped or not run %d' % (
                             len(mx), sum(1 for e in mx if e['sub'] == 'simplex-embeddable'), b1 + b2, b1, b2,
                             un, u1, u2, u3, sum(1 for e in mx if e['sub'] in BAD)))
        rc = lambda f_: dict(Counter(t(e[f_]) for e in es if e['l1'] not in ('undecided',) + BAD))
        reach = {}
        for label in LABS1 + SUBS + ('Born-type candidate',):
            if not any(e['l1'] not in ('undecided',) + BAD for e in es):
                reach[label] = 'reach-undetermined'
            elif rows[(fm, label)] == 1:
                reach[label] = 'a'
            elif label == 'stochastic' and RN.BIJ[fm]:
                reach[label] = 'b (G4)'
            else:
                reach[label] = 'c'
        h = Counter(e['head'] for e in mx)
        un, u1, u2, u3, uo = ucount(mx, 'head', 'head_u')
        P('  Over %s, %s supplies %s; record classes: signed %s, pt %s, prep %s; representability classification, '
          'reported separately from classicality, over successfully evaluated instances only: p=2 compatible %d; '
          'Born-type candidate (selection within the tested p in {2,3,4}, F in {R,C}) %d; exponent-other %d; '
          'non-Born rule %d; represents %d; undecided %d (routine %d, CPU limit %d, resource-limited %d); not run '
          'or stopped %d. No reading bears on physical derivation of the Born rule; G1: proved; G2: refuted '
          '(g2_bij_counter); reach: %s.'
          % (cov[len('over '):], fm, '; '.join(parts), rc('signed'), rc('pt'), rc('prep'),
             sum(1 for e in mx if e['p2']), h['Born-type candidate'], h['exponent-other'], h['non-Born rule'],
             h['represents'], un, u1, u2, u3, sum(1 for e in mx if e['head'] in BAD), reach))
    done = [e for e in S.values() if e['l1'] not in ('undecided',) + BAD]
    mx = [e for e in done if e['l1'] == 'mixing']
    open_ = [e for e in S.values() if e['l1'] in ('undecided',) + BAD] + [e for e in mx if e['sub'] not in SUBS]
    if any(e['sub'] == 'nonclassical' for e in mx):
        v = 'native mixing / nonclassical'
    elif any(e['sub'] not in SUBS for e in mx):
        v = 'native mixing; sub-label undetermined for %d instances' % sum(1 for e in mx if e['sub'] not in SUBS)
    elif mx:
        v = 'native mixing / simplex-embeddable'
    else:
        v = 'undecided'
    P('')
    P('Unit verdict (B6 precedence over the completed instances): %s%s' % (
        v, ('; %d instances undecided, stopped or not run at a stage the label depends on: labels above the stated '
            'one are not excluded' % len(open_)) if open_ else ''))
    P('Representability readings at p = 2 are not read as quantum nonclassicality or as physical selection of the '
      'Born rule (Q4 ruling); a Born-type candidate is selection within the tested grid only, not a physical '
      'derivation (AMEND-4 D8).')
    P('summary CPU %.1f s' % (time.process_time() - t0))
    open(os.path.join(outdir, 'summary.out'), 'w').write('\n'.join(lines) + '\n')
    return lines


def replay(outdir):
    rec, c = run_single('replay', outdir)
    print('replay worker: %s; CPU %.1f s' % (rec, c))


# ---------------------------------------------------------------- guard coefficients (D3, development)

def beta(outdir):
    """Peak traced bytes per unit of the S4 setup, the certificate expansion and the checker's column
    list, on L1-L6 and three synthetic sizes (d = 4, 6, 8). Off-grid only."""
    import tracemalloc
    from fractions import Fraction as Fr
    _load()
    L = A3.lfrags()
    frs = [(nm, L[nm][0], L[nm][1], L[nm][2], L[nm][4], 3) for nm in ('L1', 'L2', 'L3', 'L4', 'L5', 'L6')]
    for nh, eta in ((1, Fr(2, 3)), (2, Fr(4, 5)), (3, Fr(9, 10))):
        rays, effs, unit, A, d = hex_product(nh, eta)
        frs.append(('synthetic d=%d' % d, rays, effs, unit, A, d))
    lines = []
    ratios = {}
    for nm, rays, effs, unit, A, d in frs:
        X = NC.cone_generators([list(e) for e in effs], d)
        W = NC.cone_generators([list(r) for r in rays], d)
        n = len(X) * len(W)
        tracemalloc.start()
        tracemalloc.reset_peak()
        setup, why = A3.s4_setup(X, W, A, rays, unit, d)
        orb = tracemalloc.get_traced_memory()[1]
        tracemalloc.stop()
        reading, data, info = A3.lp_i1(rays, effs, A, unit, d, time.process_time() + 600, X=X)
        exp = None
        if reading == 'simplex-embeddable':
            vals = [Fr(t) for t in data['vec']]
            orbits = setup['orbits']
            J = [o for o, O in enumerate(orbits) if vals[O[0]]]
            v = [vals[orbits[o][0]] for o in J]
            tracemalloc.start()
            tracemalloc.reset_peak()
            vec = [Fr(0)] * n
            for o, t in zip(J, v):
                for j in orbits[o]:
                    vec[j] = t
            s = [str(t) for t in vec]
            exp = tracemalloc.get_traced_memory()[1]
            tracemalloc.stop()
            del vec, s
        tracemalloc.start()
        tracemalloc.reset_peak()
        CK._check_lp(reading, data, rays, effs, d)
        chk = tracemalloc.get_traced_memory()[1]
        tracemalloc.stop()
        ratios[nm] = (orb / n, None if exp is None else exp / n, chk / (d * d * n))
        lines.append('%-15s d=%d nX=%d nW=%d %s: orbit %.1f B/col, expansion %s B/col, checker %.1f B/(d^2 col)'
                     % (nm, d, len(X), len(W), reading, ratios[nm][0],
                        'n/a' if exp is None else '%.1f' % ratios[nm][1], ratios[nm][2]))
    syn = [k for k in ratios if k.startswith('synthetic')]
    b = [1.5 * max(ratios[k][i] for k in syn) for i in range(3)]
    lines.append('rule (D3): beta = 1.5 x the largest of the three synthetic ratios: beta_orb %.1f, beta_exp %.1f, '
                 'beta_chk %.1f' % tuple(b))
    lines.append('largest ratio over L1-L6: orbit %.1f, expansion %.1f, checker %.1f' % (
        max(ratios[k][0] for k in ratios if k not in syn),
        max(ratios[k][1] for k in ratios if k not in syn and ratios[k][1] is not None),
        max(ratios[k][2] for k in ratios if k not in syn)))
    for l in lines:
        print(l)
    with open(os.path.join(outdir, 'beta.out'), 'w') as fh:
        fh.write('\n'.join(lines) + '\n')


if __name__ == '__main__':
    set_cap(C_P)
    cmd, outdir = sys.argv[1], sys.argv[2]
    os.makedirs(outdir, exist_ok=True)
    if cmd == 'controls':
        controls(outdir)
    elif cmd == 'run':
        run(outdir, float(sys.argv[3]))
    elif cmd == 'summary':
        print(run_single('summary', outdir))
    elif cmd == 'replay':
        replay(outdir)
    elif cmd == 'beta':
        beta(outdir)
    else:
        raise SystemExit('unknown command')
