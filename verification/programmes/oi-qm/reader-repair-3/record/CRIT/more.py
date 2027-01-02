import json,sys
J=json.load(open('out/long_V3x2o0_p4e2_c16D4n_col10_1_m3.json'))
# m=2 : drop layers 8..11
K=dict(J); K['h']=J['h']-4
f=lambda S:[[x,y,z if z<8 else z-4] for x,y,z in S if not 8<=z<12]
K['contents']=[f(c) for c in J['contents']]; K['store']=f(J['store'])
json.dump(K,open('CRIT/m2.json','w'))
