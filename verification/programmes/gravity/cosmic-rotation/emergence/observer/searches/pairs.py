def cross(C,D):
    r=(C-D)%6
    return (C+26,D+26) if r==0 else (C-4,D) if r==2 else (C,D-4)
def pp(g,e,a):
    C=[a,a+g];D=[0,e]
    # order: C1D1, then C1D2 & C2D1 (commute, disjoint), then C2D2
    C[0],D[0]=cross(C[0],D[0]); C[0],D[1]=cross(C[0],D[1]); C[1],D[0]=cross(C[1],D[0]); C[1],D[1]=cross(C[1],D[1])
    return C[1]-C[0],D[1]-D[0],(C[1]-C[0]-g)%4==0,(D[1]-D[0]-e)%4==0
if __name__=="__main__":
  for g in (0,2,4):
    for e in (0,2,4): print(g,e,[(x%6,y%6,p,q,x-g,y-e) for x,y,p,q in (pp(g,e,a) for a in (0,2,4))])
