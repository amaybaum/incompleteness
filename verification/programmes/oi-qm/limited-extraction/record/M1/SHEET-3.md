# SHEET-3 (faults found in the measuring programs, rule unchanged)
1. Image count showed fewer images than states (257028 of 259308) while the inverse program undid everything. The two cannot both be right.
   Suspected: the image key leaves out the second kind of bond (arm y) and places in y. Remeasure with the complete state as key. If images<states stays: rule dead.
2. "Broken" was read off from the number of bonds; one opened and one newly made cancel. Now: broken = one of the ORIGINAL bonds opened.
3. "Ahead of front" now counted only before the first change of any bond. Expect 0.
