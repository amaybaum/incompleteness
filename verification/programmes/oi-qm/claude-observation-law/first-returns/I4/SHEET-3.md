# SHEET-3 (I4) — sealed before run 6 and the Lean compile
6a. Present values of the whole world (current slice only), half-known supply: they show exactly m of the 2m past quantities of an m-cell
    target, mutually commuting, at every t. Fully known supply: may show more. Unknown supply: fewer or equal.
6b. Two successive slices show all 2m in every supply.
6c. Clock: a decoder that must work at t AND t+1 without knowing which. Prediction: whole ring, unknown supply: 0 quantities; a reader with a
    clock: 2. Half-known: fewer than 2 at least sometimes. Fully known: 2.
6d. "Beam splitter" u=c_T+c_M,p_T+p_M ; v=c_T-c_M,p_T-p_M, q=3: fully known M gives 2+2, half-known 1+1, unknown 0+0 (single outputs).
Decision: 6a false if one instance differs. Control: t=0 current slice shows c only.
Lean: leapfrog preserves the pairing for symmetric A; quantities recovered from commuting readings with isotropic supply commute.
