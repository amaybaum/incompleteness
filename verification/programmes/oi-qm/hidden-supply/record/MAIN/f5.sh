cd $(dirname $0)
( timeout 40 ./four 5 .01 1 0 60000 71 20 ) & ( timeout 40 ./four 6 .0004 6 1 14000 72 20 ) & ( timeout 40 ./four 5 .004 .15 .025 60000 73 40 ) & ( timeout 30 ./four 4 .004 .15 .025 120000 74 20; ) & wait
