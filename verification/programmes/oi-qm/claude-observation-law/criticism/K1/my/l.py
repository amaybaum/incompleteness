import sys; sys.path.insert(0,'my')
exec(open('my/k.py').read().split("go(Z,5")[0].replace("if bin(r).count('1')>n-1: continue","if bin(r).count('1')>MX: continue"))
import time
for n,MX,tm in((6,2,6),(7,2,6),(7,3,4),(8,2,4)):
    for kn in 'cp': go(G,n,kn,tm,'354 ring%d'%n)
