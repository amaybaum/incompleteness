import sys,numpy as np
src=open('gas3.py').read(); a,b=src.split("s0=s.copy()")
for start,seed in (("both","41"),("A","42"),("B","43")):
    sys.argv=["x","1","0",start,seed]; g={}
    if start=="both": exec(a,g); g['tab'].astype(np.uint16).tofile("tab.bin")
    else:
        g=dict(g0); exec("import numpy as np,sys\nstart=sys.argv[3]\n"+a.split("rng=np.random.default_rng(int")[1].join(["rng=np.random.default_rng(int",""]),g)
    if start=="both": g0=dict(g)
    g['s'].astype(np.uint16).tofile(f"s_{start}.bin")
