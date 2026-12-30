# Card 2, expectations before calculating
World: 3 visible cells (card 1) + store of M digits. Decision by cell c: a store digit e is used once: Z_c^e on the picture and e added to the reserve at c; optionally the digit of c is added to store place 0; then a fixed one-to-one map of the 2^M patterns.
1. With independent even e the chances are exactly right for every plan (95 %); so any map whose first T digits are independent is exact for T decisions, at most M.
2. Random map of all patterns: error of a random plan about 2^(-M/2) or smaller, flat in time until about 2^(M/2)..2^M decisions (85 %).
3. No stirring and position-only: error does not fall with M (id) or only for M decisions (85 %).
4. Linear stirring: random plans look fine or fair, but a chosen plan of about M+1 decisions gives error of full size (90 %). For the random map the best chosen parity plan of T decisions has error about sqrt(T/2^M) (80 %).
5. Paper: there is a map+label such that ALL plans of T acts have error <= e with T about (e^2 2^M / log a)^(1/3), a = number of kinds of acts; upper end 2^M decisions (85 %).
