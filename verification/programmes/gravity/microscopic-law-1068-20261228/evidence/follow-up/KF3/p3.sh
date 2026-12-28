for s in 1 2; do ./k3 64 0.5 14 1400 8 1e-4 $s v.5.$s m64a; done; echo T=.5; python3 tw.py m64a 64 8 1400 v.5.*
