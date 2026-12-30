cd "$(dirname "$0")"
for v in "3 1 2 A 100" "3 1 2 R 100" "2 2 2 A 100" "2 2 2 R 100" "4 1 2 A 100" "4 1 2 R 100" "3 1 3 A 100" "3 1 3 R 40"; do timeout 9 ./h.bin $v || echo "cut $v"; done
