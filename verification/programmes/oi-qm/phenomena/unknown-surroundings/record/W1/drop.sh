# 8x8 background: melting at density rho; does a melted block grow (a) in the clean background (b) in density rho
r(){ echo "## $*"; nice -n 5 timeout 40 ./sim "$@" ; }
for d in 0.012 0.014 0.016 0.02 0.03; do r 8x8 indep $d 12000 64 24192 1 1.35 -; done
r 8x8 drop 0 3000 64 8192 1 2 - 10
r 8x8 drop 0.005 3000 64 8192 1 2 - 10
r 8x8 drop 0.01 3000 64 8192 1 2 - 10
r 8x8 indep 0.01 3000 64 8192 1 2 -
r diag drop 0.01 3000 64 8192 1 2 - 10
r diag indep 0.01 3000 64 8192 1 2 -
r diag indep 0.03 3000 64 8192 1 2 -
r diag indep 0.04 3000 64 8192 1 2 -
r stripes drop 0 3000 64 8192 1 2 - 10
