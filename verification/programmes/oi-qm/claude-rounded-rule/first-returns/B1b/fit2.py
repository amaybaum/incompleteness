src=open('fit.py').read().split("w1=load(")[0]; exec(src)
D=load(['W1a.txt']); rep(D,'WARM B=1, L=16..64 only (all exactly returned)')
