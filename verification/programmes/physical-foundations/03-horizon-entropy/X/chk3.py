import itertools
free=lambda x,y:(x,y) in (('a','a'),('m','b'),('b','m'))
for L in (5,7,9):
    S={0:[],1:[]}
    for w in itertools.product('amb',repeat=L):
        e=sum(not free(w[i],w[(i+1)%L]) for i in range(L))
        if e<2:S[e].append(w)
    print("ring g=1",L,len(S[0]),len(S[1]),"least cells to change for one step down",min(sum(x!=y for x,y in zip(u,v)) for u in S[1] for v in S[0]))
