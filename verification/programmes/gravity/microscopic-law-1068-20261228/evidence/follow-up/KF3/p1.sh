for T in 1 0.25; do ./k3 32 $T 25 2000 4 1e-4 1 t$T.1 m32a; python3 tw.py m32a 32 4 1e9 t$T.1; done
