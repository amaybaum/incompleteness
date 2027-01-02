./k3c 32 .125 20 60 1 1e-4 5 c1 ma 0.05; python3 tw.py ma 32 1 40 c1
printf '0 2 0\n' > m1; ./k3 32 0 0 600 4 0.5 5 a1 m1; python3 tw.py m1 32 4 600 a1
./dem 1024 .25 8 300; ./dem 8192 .25 8 300
./dem 8192 .25 0 60
