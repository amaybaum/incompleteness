import numpy as np, itertools
G=[((0, 4, 11), (1, 3, 9)), ((0, 5, 12), (2, 3, 10)), ((0, 7, 13), (1, 6, 10)), ((0, 8, 14), (2, 6, 9)), ((1, 5, 14), (2, 4, 13)), ((1, 8, 12), (2, 7, 11)), ((3, 7, 14), (4, 6, 12)), ((3, 8, 13), (5, 6, 11)), ((4, 8, 10), (5, 7, 9)), ((9, 12, 13), (10, 11, 14))]
rows=[sum(1<<i for i in a+b) for a,b in G]
im=set()
for s in range(1<<15): im.add(tuple(bin(s&r).count('1')&1 for r in rows))
print(len(im)); print(sorted(im,key=lambda t:sum(t)))
