exec(open('m4.py').read().split("# longer")[0])
# free starts (constraints violated): max|h| against t, exact rule with h/6 : predict t^3; allowed: t^1 (minus waves)
for st in("allowed","free"):
    z=lambda:r.integers(-3,4,(6,)+(L,)*3)
    p=incc(z()).astype(float) if st=="allowed" else z().astype(float);h=np.zeros((6,)+(L,)*3) if st=="allowed" else z().astype(float);o=[]
    for t in range(1,801):
        h=h+Kc(p);p=p-incc(h/6)
        if t in(100,200,400,800):o.append(round(float(np.sqrt((h**2).mean())),1))
    print(st,"rms h at 100,200,400,800",o,"rms p",round(float(np.sqrt((p**2).mean())),1))
