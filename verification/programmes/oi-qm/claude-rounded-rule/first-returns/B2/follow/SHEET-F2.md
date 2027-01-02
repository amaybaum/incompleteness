# SHEET F2 (after the census, before the scores)
59 'distinct' movers, all with 0.2 cells per axis and tick. Many may be several small movers side by side that do not act on each other. Test (split.py): finest split of the start cells into groups whose separate evolutions add up exactly over two periods. One group = one bound mover; more = convoy.
Then M2 for every one-group mover and the 6 largest convoys. Prediction: fewer than 15 one-group movers; exactly-intact score falls with size among one-group movers of one direction, 65 % stays the best.
