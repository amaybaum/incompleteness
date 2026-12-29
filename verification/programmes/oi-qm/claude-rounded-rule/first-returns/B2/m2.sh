for i in $(seq 1 16); do ./hit m2 pat/e3_$i.txt ${1:-60} 3; done
