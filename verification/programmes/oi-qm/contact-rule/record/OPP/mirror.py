# third law "turn-, Z1, xp<-..." = quantum copy between a cell and a mirrored cell (y renamed -y on one of them)?
F=[list(map(int,l.split())) for l in open("found3.txt")]
Z=[v for v in F if v[2]==1 and v[6]==1]; q=[v for v in Z if v[0]==1][0]; T=[0]+q[7:]
def tw(T,f):  # flip y names by sign function f on questions
    return [0]+[ (1 if T[k]>0 else -1)*f(k)*f(abs(T[k]))*abs(T[k]) for k in range(1,16)]
f1=lambda k:-1 if k//4==3 else 1
f2=lambda k:-1 if k%4==3 else 1
print("quantum",T[1:]); print("mirror 1",tw(T,f1)[1:],"mirror 2 same:",tw(T,f1)==tw(T,f2))
for v in Z: print("ok3" if v[0]==1 else "no3",v[7:],"= mirror" if [0]+v[7:]==tw(T,f1) else "= quantum" if v is q else "")
print("mirror contacts among the 32+: ",sum(any([0]+v[7:]==tw([0]+w[7:],g) for w in F if w[0]==1 and w[2]==1 for g in(f1,f2)) for v in F if v[0]==0 and v[2]==1),"of",sum(v[0]==0 and v[2]==1 for v in F))
