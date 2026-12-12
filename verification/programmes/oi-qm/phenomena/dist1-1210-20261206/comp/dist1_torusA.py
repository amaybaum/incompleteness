"""DIST-1, D1 arm A on the torus q = 3, d = 2, L = 5: R = {(0, 0)}, every hidden region of size
1 and 2.  Writes dist1_torusA.json.

Run from this directory:  python3 dist1_torusA.py > dist1_torusA_out.txt
"""
import itertools
import json

from dist1_d1 import armA, setup_torus


def main():
    q, L, d = 3, 5, 2
    sites, N, pows = setup_torus(q, L, d)
    n = len(sites)
    stats = {}
    rows = []
    for ne in (1, 2):
        for E in itertools.combinations(range(1, n), ne):
            c = armA(q, n, pows, N, list(E))
            k = "%s|%d|%d|%s" % (c["label"], c["dimA"], c["best"], c["transparent"])
            stats[(ne, k)] = stats.get((ne, k), 0) + 1
            rows.append(dict(geometry="torus", q=q, L=L, d=d, E=[list(sites[e]) for e in E], armA=c))
    for (ne, k), v in sorted(stats.items()):
        print("torus q=3 d=2 L=5 |E|=%d arm A: %s: %d positions" % (ne, k, v))
    with open("dist1_torusA.json", "w") as fh:
        json.dump(dict(d1=rows), fh, indent=1, sort_keys=True)
        fh.write("\n")
    print("wrote dist1_torusA.json")


if __name__ == "__main__":
    main()
