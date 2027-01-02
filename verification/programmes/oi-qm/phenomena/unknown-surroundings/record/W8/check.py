"""W8 checks. Raw rounded rule on two full slices in 3-D (numpy), independent of the C++ programs."""
import numpy as np, os, subprocess, tempfile, time
here=os.path.dirname(os.path.abspath(__file__)); bad=0; t00=time.time()
def say(name,ok,info=''):
    global bad; bad+=not ok; print(('ok   ' if ok else 'FAIL ')+name,info,flush=True)
def step(O,C):                         # X(t+1) = (floor((S+1)/3) - X(t-1)) mod 2 ; x,y periodic, z closed by zeros
    S=np.roll(C,1,2)+np.roll(C,-1,2)+np.roll(C,1,1)+np.roll(C,-1,1)
    S[1:]+=C[:-1]; S[:-1]+=C[1:]
    return C,((S+1)//3-O)%2
def dirty(shape,rho,g): return (g.random(shape)<rho).astype(np.int8)
g=np.random.default_rng(8)
# 1. second program: the raw rule and the fast half-world program agree cell by cell
sh=(40,64,64); O=dirty(sh,.01,g); C=dirty(sh,.01,g)
for A in (O,C): A[:12]=g.integers(0,2,(12,64,64))
z,y,x=np.indices(sh); par=(x+y+z)%2
s0=np.where(par==0,O,C).astype(np.uint8)
T=300
for _ in range(T): O,C=step(O,C)      # now O = X(T), C = X(T+1), T even
raw=np.where(par==0,O,C).astype(np.uint8)
with tempfile.TemporaryDirectory() as d:
    subprocess.run(['g++','-std=c++17','-O2','-march=native',os.path.join(here,'cross.cpp'),'-o',d+'/cross'],check=True)
    out=subprocess.run([d+'/cross','64','64','40',str(T)],input=s0.tobytes(),capture_output=True,check=True).stdout
fast=np.frombuffer(out,np.uint8).reshape(sh)
say('raw rule = fast program after 300 ticks, 163,840 cells',bool((raw==fast).all()),'ones %.3f'%raw.mean())
# 2. clean zeros: a random seed never leaves its box (Lean: seed_never_grows)
ok=True
for k in range(5):
    O=np.zeros((24,24,24),np.int8); C=O.copy(); b=(slice(8,15),slice(7,16),slice(9,14))
    O[b]=g.integers(0,2,O[b].shape); C[b]=g.integers(0,2,C[b].shape); inside=np.zeros(O.shape,bool); inside[b]=1; act=0
    for _ in range(300):
        O,C=step(O,C); ok&=not C[~inside].any(); act+=C[b].mean()
say('rho = 0: seed stays in its box and stays active',ok and act/300>.2,'mean ones %.2f'%(act/300))
# 3. dirty zeros: bit 1 arrives, bit 0 does not; raw rule, seed, way and reader dirty
rd=(slice(62,70),slice(28,36),slice(28,36))
for bit in (0,1):
    n=0
    for w in range(3):
        O,C=dirty((80,64,64),.004,g),dirty((80,64,64),.004,g)
        if bit: O[:12]=g.integers(0,2,(12,64,64)); C[:12]=g.integers(0,2,(12,64,64))
        for _ in range(500): O,C=step(O,C)
        n+=(O[rd].mean()+C[rd].mean())/2>.25
    say('rho = 0.004: bit %d read over 54 cells'%bit,n==3*bit,'%d of 3 readers active'%n)
# 4. AND by timing at rho = 0.002, depth 20, read at tick 90
for A in (0,1):
    for B in (0,1):
        O,C=dirty((72,96,64),.002,g),dirty((72,96,64),.002,g)
        for S in (O,C):
            if A: S[:12]=g.integers(0,2,S[:12].shape)
            if B: S[:,:12]=g.integers(0,2,S[:,:12].shape)
        for _ in range(90): O,C=step(O,C)
        q=(slice(28,36),slice(28,36),slice(20,44)); m=(O[q].mean()+C[q].mean())/2
        say('AND by timing, A=%d B=%d'%(A,B),(m>.25)==bool(A and B),'ones %.3f'%m)
# 5. Lean
L=os.environ.get('LEAN')
if L:
    r=subprocess.run([L,os.path.join(here,'Front.lean')],capture_output=True,text=True); o=r.stdout+r.stderr
    say('Lean Front.lean',r.returncode==0 and 'error' not in o and 'sorry' not in o and o.count('depends on axioms: [propext, Classical.choice, Quot.sound]')==4)
else: print('Lean skipped (set LEAN)')
print('%.0f s'%(time.time()-t00)); print('all as expected' if not bad else '%d FAILED'%bad)
