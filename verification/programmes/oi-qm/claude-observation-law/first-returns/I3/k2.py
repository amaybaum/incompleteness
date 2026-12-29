PO=((1,0,0,-1),(3,0,0,1),(0,1,1,-1),(2,1,1,1))
def put(a,q,v=1):
    for port,dx,dy,s in PO:a[port,q[0]+dx,q[1]+dy]+=s*v
def ok(a,q): return all(a[port,q[0]+dx,q[1]+dy]==s for port,dx,dy,s in PO)
