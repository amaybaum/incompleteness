from lev import *
m0=[(0,1,0),(0,0,-1)]; m1=[(0,0,0)]
def show(m0,m1,T,sh=(1,2)):
    zc=T+2
    for t,D in sim(m0,m1,T,sh,zc):
        yield t,[ [int(z)-zc for z in np.where(D[0,y])[0]] for y in range(2)]
if __name__=="__main__":
    for t,c in show(m0,m1,26): print(t,c)
