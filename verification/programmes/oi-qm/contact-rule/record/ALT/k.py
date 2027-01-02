src=open('g.py').read(); exec(src[:src.index('for q,c in')])
rng=np.random.default_rng(11)
print(5,.4,'predicted -0.472',walk(5,(1,1,1,1),-1,.4,9000),walk(5,(1,1,1,-1),1,.4,9000))
