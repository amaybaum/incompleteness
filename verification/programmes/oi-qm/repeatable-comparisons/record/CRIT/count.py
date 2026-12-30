"""Price in digits: digit p + counter of k digits, known 0. XX reverses p iff counter 0; PP adds 1 to the counter. How many rounds does the false note hold up? And: the memory sits in the half itself."""
for k in range(1,11):
    p,c=0,0; note=None; n=0
    while True:
        if c==0: p^=1
        if note is None: note=p
        if p!=note: break
        c=(c+1)%2**k; n+=1
    print(k,'known digits:',n,'rounds',end='; ')
print()
