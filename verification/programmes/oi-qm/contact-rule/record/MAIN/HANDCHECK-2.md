# Coordinator's hand check of LAW/REPORT-2.md
Step 1: right. For w turned on cell 1: x1x2 = A ab, p1p2 = F ab, p1x2 = b, x1p2 = a, so h = B a + A b; exchanging the signs of a and b together changes only h, hence |A|+|B| <= 1-|A|-|F|. Then A(B+F) <= |A|(1-2|A|) < 1.
Step 2: right. (tilt, x) and (x, tilt) remove the parts of h in y1, y1x2, y2, x1y2; turned: y1p2, p1y2; (tilt, tilt): y1y2. Sorting by answers of partners is allowed because contacts act linearly on the unnormalised tables.
Step 3: right. Extra parts in x1 or a constant would give definite x, even p and y /= 0 after start (x,p); a part in p1 the turned case after (p,p). Erasing y leaves x and p parts of w unchanged.
Step 4: right. With g = +-1 the parts of new y1 in x2 and y1x2 vanish on start (y,x).
Step 5: right; |entries| <= 1, so a product 1 means both are +1 or both -1.
Step 6: right; needs C invertible with bounded powers, which the reversible class gives.
Step 7: the 16 sign choices were tested by MAIN/three.py independently: the same two survive.
