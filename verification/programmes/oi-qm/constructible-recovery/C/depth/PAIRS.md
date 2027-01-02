# Before checking the compact arrangements

On paper I found a smaller stock example preserving the visible tag distribution as well as the active stock spectrum. Use a single tag bit. Predict rows out of eight

    P    3 2 1 0       Q   3 1 1 1
         1 0 1 0           2 0 0 0

with tag frequencies 3/4 and 1/4, equal marginal predictions when the tag is ignored, and loaded qubit gaps zero and 1/8. After the external common flip of 3/20 I predict gaps zero and 1/20. Independent clipping by tag should overestimate the last answer. Check the exact upper simulation by routing singleton and triple entries across tags.

Try a stronger negative control requiring the same marginal response laws even conditional on the same tag. At the special simultaneous score 3/4 a compatible distribution must saturate the joint trace bound and have no joint double-error. Holding both conditional marginals then forces any increase of the double error in one tag to increase the sum of squared masses there. This would conflict with a fixed stock spectrum if all relative errors remain bounded in the same construction. Seek a small exact example off that boundary without generalizing from a search.
