"""DIST-1, D1 arm B on the ring q = 3, L = 8: every maximal H-ISO-loc law, every hidden region
of size 1 and 2.  Writes dist1_armB8.json.

Run from this directory:  python3 dist1_armB8.py > dist1_armB8_out.txt
"""
import itertools
import json

from dist1_d1 import armA, armB_all, setup_ring


def main():
    q, L = 3, 8
    n, N, pows = setup_ring(q, L)
    rows = []
    for ne in (1, 2):
        for E in itertools.combinations(range(1, L), ne):
            cA = armA(q, n, pows, N, E)
            b = armB_all(q, n, pows, N, E, cA["label"] == "sufficient")
            rows.append(dict(geometry="ring", q=q, L=L, E=list(E), armA=cA, armB=b))
            print("ring q=%d L=%d E=%s | arm A: %s | arm B (%d laws): %s" % (
                q, L, list(E), cA["label"], b["laws"],
                "; ".join("%s: %d" % (k, v) for k, v in sorted(b["stats"].items()))), flush=True)
    with open("dist1_armB8.json", "w") as fh:
        json.dump(dict(d1=rows), fh, indent=1, sort_keys=True)
        fh.write("\n")
    print("wrote dist1_armB8.json")


if __name__ == "__main__":
    main()
