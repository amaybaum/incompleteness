exec(open('go11.py').read().split("bl=(1,0,0)")[0])
rng=np.random.default_rng(3)
for law in('ordinary','quantum'):
    print(law,'two cells (1,1,-1): S =',round(best([(1,1,-1)]*2,law)[0],4),'| 60 random starts of two cells, largest S',round(max(best([tuple(rng.uniform(-1,1,3).round(3)) for _ in range(2)],law)[0] for _ in range(60)),4))
