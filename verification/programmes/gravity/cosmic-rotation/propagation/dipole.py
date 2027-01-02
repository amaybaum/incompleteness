"""python3 -I -B dipole.py. Requires a C++17 compiler g++ on PATH; no network."""
from pathlib import Path
import subprocess
import json
import tempfile
if not __debug__:
    raise RuntimeError("Run without -O")

def collect(exe, *args):
    result = subprocess.check_output([exe, *map(str, args)], text=True)
    out = {}
    for line in result.splitlines()[1:]:
        a, t, z, w, raw, *values = map(int, line.split(','))
        key = a,t,z,raw
        out[key] = tuple(map(sum,zip(out.get(key,(0,)*6),values)))
        out[key+(w,)] = tuple(values)
    return out

def score(data):
    n,x,y,_,pp,_ = data
    return (x*x+y*y)/(2*n*pp) if pp else 0

def report(v):
    # All reported x and y are detector numerator sums. Divide by 2n.
    fronts, maxima = {}, {}
    for a in (1,2,3):
        assert v[a,0,0,0][:3] == (3072,6144*a,0)
        for t in range(33):
            assert v[a,t,t,0][2] == v[a,t,t,1][2] == 0
            if t>=4:
                assert v[a,t,t,1][-1]==0
        fronts[str(a)] = [v[a,t,t,1][-1] for t in range(1,5)]
        maxima[str(a)] = [max((round(score(v[a,t,z,r]),10),t,z)
                       for t in range(6,33) for z in range(6,t+1)) for r in (0,1)]
    best = []
    for z in range(1,13):
        t = max(range(z,33), key=lambda t: score(v[2,t,z,0]))
        best.append([z,t,v[2,t,z,0],v[2,t,z,1]])
    assert v[2,26,6,0]==(3072,744,-20,11860,62920,2960)
    assert v[2,26,6,1]==(3072,808,12,14452,77512,2960)
    print(json.dumps(dict(fronts=fronts, maxima=maxima, best=best,
                    groups=[v[2,26,6,0,w] for w in (0,1)])))
    assert v[2,32,10,0][1:3]==(-1640,-48)
    assert v[2,32,10,1][1:3]==(-520,32)

with tempfile.TemporaryDirectory() as folder:
    exe=Path(folder)/'wave'
    subprocess.run(['g++','-std=c++17','-O3',str(Path(__file__).with_name('wave.cpp')),'-o',exe],check=True)
    v,m,y = [collect(exe,*args) for args in [(1,),(-1,),(1,1)]]
    for k,(n,a,b,d,p,ac) in v.items():
        assert m[k]==(n,a,-b,d,p,ac)
        assert y[k]==(n,-b,a,d,p,ac)
    for args in [(0,),(1,0,1),(1,0,-1)]:
        s=collect(exe,*args)
        assert all(row[2]==0 for row in s.values())
    report(v)
