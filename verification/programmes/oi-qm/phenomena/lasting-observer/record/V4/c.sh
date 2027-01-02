g++ -std=c++17 -O3 -march=native -Wno-ignored-attributes $1.cpp -o $1 2>&1 | grep -E "error" | head
