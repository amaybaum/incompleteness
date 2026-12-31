G={0:["100","0s0","001"],1:["111","0n0","111"],2:["001","0.0","100"],3:["101","111","101"]}
def tab(x,y,z,drop=()):
    if not(0<=x<=2 and 0<=y<=2): return None
    if (x,y,z) in drop: return None
    c=G[z%4][y][x]; return int(c) if c in "01" else None
def ok(x,y,z,drop=(),lo=-99,hi=99):
    v=[tab(*m,drop) for m in ((x-1,y,z),(x+1,y,z),(x,y-1,z),(x,y+1,z),(x,y,z-1),(x,y,z+1)) if lo<=m[2]<=hi]
    return v.count(0),v.count(1)
for z in range(4):
  for y in range(3):
    for x in range(3): print((x,y,z),G[z][y][x],ok(x,y,z), "without (1,1,3):",ok(x,y,z,((1,1,3),(1,1,-1))))
