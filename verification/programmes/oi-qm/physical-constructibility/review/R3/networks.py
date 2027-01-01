"""Independent forward verification of receiver, diagnostic and memory paths.
Every basis bit labels a launch direction. Updates scatter currents across
ordinary undirected edges. The only late interventions are the marked inputs.
"""
import json
from itertools import product

assert __debug__
X,Y,Q,F = 1,2,1<<13,1<<14
DATA = (1<<13)-1
ring = list(range(12))
q0 = {0:X,11:4}
p0 = {0:Y,**{i:4<<i for i in range(1,11)}}
class Host:
    def __init__(self):
        self.edges = []
        self.q = {}
        self.p = {}
        for i in ring:
            self.edge(i,(i+1)%12)
        self.q.update(q0)
        self.p.update(p0)
    def edge(self,u,v):
        assert u!=v
        self.edges.append((u,v))
        for i in (u,v):
            self.q.setdefault(i,0)
            self.p.setdefault(i,0)
    def chain(self,l):
        for i,k in zip(l,l[1:]):
            self.edge(i,k)
    def step(self):
        for i,k in self.edges:
            self.p[i] ^= self.q[k]
            self.p[k] ^= self.q[i]
        self.q,self.p = self.p,self.q
    def size(self):
        assert len({frozenset(e) for e in self.edges}) == len(self.edges)
        return (len(self.q),len(self.edges),max(sum(i in e for e in self.edges) for i in self.q))

def proj(rows):
    """Eliminate nuisance coordinates from effects."""
    b = {}
    for row in rows:
        while row:
            pivot = row.bit_length()
            if pivot not in b:
                b[pivot] = row
                break
            row ^= b[pivot]
    return list(b.values())

def grade(a,j):
    loss = a ^ [X,Y][j]
    if loss & DATA:
        return 4096
    return 8192 * int(bool(loss & F) == bool(loss & Q and j))

bare = Host()
raw = []
for t in range(51):
    raw.append((bare.q.copy(),bare.p.copy()))
    bare.step()

samples = [raw[t][0][9] for t in range(12)]
extra = [raw[t][0][8] for t in range(12)]
ranks = [len(proj(samples + s)) for s in ([],[extra[3]],extra)]
assert ranks == [8,9,13]
assert extra[2] == p0[7]^p0[9]
assert samples[2]^samples[4] == Y^p0[6]
assert len(proj(samples+[Y]))==9 and len(proj(samples+[X]))==8
res = {"log_ranks":ranks}

def b_test(mode):
    g = Host()
    for i,r in product([8,9],range(2)):
        g.chain([i]+[(i,r,d) for d in range(1,36)])
    for root,n in zip("BQK",[16,16,17]):
        g.chain([(root,i) for i in range(n)])
    g.q["B",15] = F
    g.q["K",16] = F
    tap = {"x":[(9,3),(9,9)],"y":[(9,4),(8,3)],"n":[],
           "a":[(8,2)],"b":[(9,2),(9,4)]}
    for r in range(2):
        for out,target in zip("xyr",["x","y",mode]):
            z = (out,r)
            for w in range(2):
                g.chain([z]+[(out,r,w,d) for d in range(1,36)])
            loc = set()
            for i,t in tap[target]:
                loc ^= {(i,0,15-t),(i,0,17-t)}
            for l in sorted(loc):
                g.edge(z,l)
            if out == "r":
                for root in "BQ":
                    g.edge((root,0),z)
        for when in (0,4):
            for out in "xy":
                for d in (when,when+2):
                    g.edge(("use",when,r),(out,0,0,d) if d else (out,0))
    row = {"n":0,"x":X,"y":Y,"a":p0[7]^p0[9],"b":Y^p0[6]}[mode]
    answer = row ^ Q ^ F
    clocks = []
    for t in range(36):
        assert all(g.q[i]==raw[t][0][i] and g.p[i]==raw[t][1][i] for i in ring)
        if g.q["K",0]:
            clocks.append(t)
        if t == 13:
            assert g.q["Q",2] == 0
            for i,r,u in product((8,9),range(2),range(12)):
                assert g.q[i,r,13-u] == raw[u][0][i]
            g.q["Q",2] = Q
        if t >= 16:
            for z,v in zip("xyr",[X,Y,answer]):
                assert g.q[(z,0,0,t-16) if t>16 else (z,0)] == v
                if t==17:
                    assert g.p[z,0]==v
        if t in (17,21):
            assert g.q["use",t-17,0] == X^Y
        g.step()
    assert clocks[:2]==[16,18]
    assert g.size()[:2] == (631,654+2*{"n":0,"x":4,"y":4,"a":2,"b":2}[mode])
    return {"size":g.size(),"clock_through_35":clocks,
            "R_row":answer,"scores_per_8192":[[grade(answer^b,j) for j in range(2)] for b in (F,0)]}

res["B"] = {mode:b_test(mode) for mode in "nxyab"}
assert {tuple(r) for m in "nxy" for r in res["B"][m]["scores_per_8192"]} == {
    (4096,4096),(4096,0),(4096,8192),(0,4096),(8192,4096)}

def c_test(late):
    g = Host()
    stencil = {"a":[0],"b":[11],"c":[1],"x":["a"],"y":[0,"b","c"],
               "ox":["x","qb","kb"],"oy":["y","qb","mb"],"oh":["hb"],
               "ux":["ox"],"uy":["oy"],"uh":["oh"]}
    for root in "QKMH":
        stencil[root.lower()+"a"]=[root]
        stencil[root.lower()+"b"]=[root.lower()+"a"]
    for site,parents in stencil.items():
        for root in parents:
            for r in range(2):
                g.edge((site,r),(root,0) if root in stencil else root)
    K,M = 1<<15,1<<16
    g.q.update(Q=0 if late else Q,K=K,M=M,H=F)
    assert g.size()==(54,62,6)
    seen = []
    for t in range(15):
        assert all(g.q[i]==raw[t][0][i] for i in ring)
        if t in (2,3,4):
            seen.append(len(proj(slot[i]&DATA for i in g.q if type(i)==tuple for slot in (g.q,g.p))))
        if t==2:
            if late:
                assert g.q["qb",0]==0
                g.q["qb",0] ^= Q
            assert (g.q["x",0],g.q["y",0],g.q["qb",0])==(X,Y,Q)
        # Same physical address, but a command-dependent choice of slot.
        if t==3:
            assert g.p["oy",0] == X
            assert g.q["oy",0] == Y^Q^M
            # m=1, j=0 reads p, j=1 reads q.
            assert grade(g.p["oy",0],0)==8192
            assert grade(g.q["oy",0]^M^F,1)==8192
        if t in (3,4):
            for a,z in zip("xyh",[X^Q^K,Y^Q^M,F]):
                assert g.q[("o" if t==3 else "u")+a,0] == z
                if t==4:
                    assert g.p["o"+a,0]==z
        g.step()
    assert seen == [4,6,8]
    return {"size":g.size(),"receiver_ranks":seen}

res["C"] = c_test(False)
res["C_late_single_write"] = c_test(True)

def synth(menu):
    g = Host()
    u,v = ("B",0,3),("B",0,2)
    for r in (0,1):
        for arm,drivers in {"A":[8],"B":[9,("A",0,1)],"C":[u,v],
                            "H":["J"]+[k for k in [u,v] if menu & (1 if k==u else 2)]}.items():
            for root in drivers:
                g.edge(root,(arm,r,1))
            g.chain([(arm,r,d) for d in range(1,9)])
    # Independent coordinates of the 59-check stock. F is reserved for
    # flipping the H-tail sign in a separate load.
    keys = {}
    for arm,r,d in product("ABCH",range(2),range(1,9)):
        for name,slot in zip("qp",(g.q,g.p)):
            twin = 0 if arm in "AB" or d<=6 else r
            dep,var = (7,"p") if arm in "CH" and r==0 and d==8 and name=="q" else (d,name)
            key = (arm,twin,dep,var)
            slot[arm,r,d] = keys.setdefault(key,1<<(15+len(keys)))
    assert len(keys)==70
    g.p["J"] = 1<<85
    g.q["H",0,8] ^= F
    assert g.size()==(77,80+2*menu.bit_count(),6 if menu else 4)
    first = None
    for t in range(11):
        if first is None and any(g.q[i]!=raw[t][0][i] or g.p[i]!=raw[t][1][i] for i in ring):
            first = t
        if t==6:
            assert g.q["J"] == 0
            a,b = g.q[u],g.q[v]
            ea,eb = a^X,b^Y
            assert not ((ea|eb)&(DATA|Q|F)) and len(proj([ea,eb]))==2
            equipment = [slot[i] & ~F for i in g.q if i not in ring for slot in (g.q,g.p)]
            ranks = [len([v for v in proj(equipment + checks) if v<=DATA])
                     for checks in ([],[ea],[eb],[ea^eb],[ea,eb])]
            assert ranks == [0,1,1,1,2]
            assert set(v for v in proj(equipment+[ea,eb]) if v<=DATA)=={X,Y}
            # Cumulative test on the same hardware, beyond the one-use menu.
            assert g.q["B",0,1] == g.q["B",1,1]
            remembered = g.q["A",0,2] ^ g.p["A",0,1]
            g.q["J"] = Q
        if t==7:
            assert (g.p[u],g.p[v]) == (a,b)
            new = g.q["A",0,1]
            distinction = remembered ^ new
            assert distinction == raw[6][0][8] == X ^ p0[1] ^ p0[3] ^ p0[5] ^ p0[7] ^ p0[9]
            assert distinction & p0[7]
            added = [v for v in proj(equipment+[ea,eb,new & ~F]) if v<=DATA]
            assert len(added)==3
            c = g.q["C",0,1]
            h = g.q["H",0,1]
            assert c == a^b
            assert h == Q^F^(a if menu&1 else 0)^(b if menu&2 else 0)
        if t==8:
            assert g.p["C",0,1]==c and g.p["H",0,1]==h
        g.step()
    assert first == 9
    return {"size":g.size(),"first_ring_discrepancy":first,
            "recoverable_dimensions":ranks,"with_A_next":len(added),"H_tail_sign_changes_reply":bool(h & F)}

res["synthesis"] = [synth(m) for m in range(4)]
print(json.dumps(res,sort_keys=True,indent=2))
