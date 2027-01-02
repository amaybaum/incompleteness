"""Independent two-slice algebra controls. Python 3.11+, NumPy."""
import numpy as np

# Arrays indexed by (label, longitudinal, transverse 1, transverse 2).
L = 96
shape = (1,L,4,4)
labels = np.arange(256,dtype=np.int16)
marker = np.zeros(shape,dtype=np.int16)
turn = np.zeros_like(marker)
data = np.zeros((256,L,4,4),dtype=np.int16)
contacts = [12+24*j+offset for offset in (-3,3) for j in range(4)]
for i,w in enumerate(contacts):
    for x,y,sign in [(0,0,1),(1,3,-1),(2,2,1),(3,1,-1)]:
        data[:,w,x,y] = sign*(1-((labels>>i)&1))
        for offset in (-1,1):
            marker[:,w+offset,x,y] = sign
            turn[:,w+offset,x,y] = -offset*sign*(-1)**i
drives = {-4:marker,-3:data,0:turn}
for e in range(2):
    for x in range(2):
        assert sorted((2*j+e+1-x)%8 for j in range(4))==[
            2*j+1-(x^e) for j in range(4)]
print('low-bit identity and high-part permutations, 4/4 classes')

def rounded(f,wrap):
    # Direct axial slices. Exterior neighbours are zero unless periodic.
    t = f[:,:,:,[1,2,3,0]] + f[:,:,:,[3,0,1,2]]
    t += f[:,:,[1,2,3,0],:]
    t += f[:,:,[3,0,1,2],:]
    t[:,1:] += f[:,:-1]
    t[:,:-1] += f[:,1:]
    if wrap:
        t[:,0] += f[:,-1]
        t[:,-1] += f[:,0]
    return (t+1)//3

def check(e,wrap):
    # Vary representatives, keeping them fixed over labels.
    m = np.arange(16*L).reshape(shape)
    c = ((31*m+17*e+37)%97%8).astype(np.int16)
    z = ((23*m+11*e+13)%107%8).astype(np.int16)
    for i,w in enumerate(contacts):
        z[:,w,0,0] = 2*(z[:,w,0,0]//2)+((e>>i)&1)
    v = (rounded(c,wrap)-z)&7
    u = (rounded(v,wrap)-c+marker)&7
    for tick in range(-4,5):
        u,v = v,(rounded(v,wrap)+drives.get(tick,0)-u)&7
    for tick in range(4,-3,-1):
        u,v = (rounded(u,wrap)+drives.get(tick,0)-v)&7,u
    assert np.all(u==c) and np.all(v==((z+data)&7))
    recovered = sum((1-(v[:,w,0,0]&1))<<i for i,w in enumerate(contacts))
    assert np.array_equal(recovered,labels^e)

G = []
for t in range(16):
    errors = [i+4*((t>>((i+1)%4))&1) for i in range(4) if (t>>i)&1]
    G.append(sum(2**j for j in errors))
H = [0,3,5,6,9,10,12,15]+[16*j for j in (1,3,5,6,8,10,12,15)]
for wrap in (False,True):
    for e in G+H:
        check(e,wrap)
    print('periodic' if wrap else 'fixed zero exterior',len(G+H)*len(labels),
          'label/support cases restored')
