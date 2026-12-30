"""exch.py long.json: exchange test. Middle value cells from one content, everything else from the other, at each tick of a round; what is the middle at round ends after that?"""
import sys,os; sys.path.insert(0,os.path.dirname(__file__)); from tfollow import *
d=json.load(open(sys.argv[1])); T=Tube(d); mid={tuple(p) for p in d['store']}
for q in (0,1):
    for t0 in range(4):
        X=frozenset(p for p in T.H[q][t0] if p in mid)|frozenset(p for p in T.H[1-q][t0] if p not in mid); D=X; w=[]
        for t in range(t0,80):
            D=T.step(D,t)
            if (t+1)%4==0: H=T.H; w.append((len((D^H[q][0])&mid),len((D^H[1-q][0])&mid)))
            if len(D)>600: break
        print('middle of content',q,'exchanged at tick',t0,'| wrong cells against own / other content at round ends 1,5,10,15,20:',[w[i] for i in (0,4,9,14,19) if i<len(w)])
