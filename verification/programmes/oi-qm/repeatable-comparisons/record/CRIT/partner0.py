"""Flag rules, r=1-1/sqrt2: a far half compared with an own cell x=p=0, flag e. Chance that both notes are true; for XX,PP and XP,PX."""
r=1-2**-.5
for e in(0,1):
    ch={0:1-r,1:r}; print('own flag',e,'both notes true with chance',round(sum(c for d,c in ch.items() if not(d and e)),4))
print('thresholds of (e):',[(N,round(2+2/N**.5,3)) for N in(2,3,4,5,6)])
