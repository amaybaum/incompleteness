# Two independent additions after exposure

These sharpen the interpretation of the supplied mathematics. Neither is needed to validate the claimed inequalities.

## The information guarantee needs no spanning assumption

Use the notation of ACCESS §5, normalize each nonzero branch by tr E = 1 and put R = √E. Let D be its ordinary diagonal matrix, a = ||D||₂ and b = 1−max π. Here the norm with index 2 is Hilbert–Schmidt. We have a>0 since R is nonzero and positive. The dephasing expression in the supplied proof is at most

    a² + (max π)(1−a²) = 1−b(1−a²)

on averaging over shifts. The projection of the diagonal has squared norm at most a². Every off-diagonal belongs to at most one matching. Consequently b E_notes(1−a²) ≤ 1−v_+².

Use S = D/a and the trace-one diagonal reference S². For every sign table x, x* S² x = 1. For A = E−S²,

    ||A||₁ ≤ ||R−S||₂ ||R+S||₂ = 2√(1−a²).

Indeed 2A = (R−S)(R+S)+(R+S)(R−S), the trace norm of a product is at most the product of the two Hilbert–Schmidt norms, and tr RS = a. The posterior likelihood has the form 1+x* A x. Its half mean absolute deviation from one is at most ||A||₁/2 since E_prior xx* = I. Its variance is at most 2||A||₂² ≤ ||A||₁² by the same fourth moments and zero-trace argument as in the packet.

Therefore for any support of at least two distinct nonzero shifts, including a proper subgroup, both information bounds in ACCESS hold with γ replaced by b. In particular

    I(X;note) ≤ ln(1+min{2(1−1/d), 4(1−v_+²)/b}) nats.

The corresponding TV bound is min{1,√((1−v_+²)/b)}. This strengthens the coordinate example because b = 1−1/n, even when the memory-dimension estimate uses γ=1/n. Spanning matters for the dimension target d. A diagonal effect can detect which coset without revealing signs. The single-shift exception is necessary because a perfect early measurement for one fixed shift can reveal one parity bit.

A quantum memory of unbounded size causes no measure-theoretic problem for this claim. For each late label at each s take the joint note and label effect measure on the d-dimensional input. They sum to the common early effect measure for complete answers. Take every density relative to the latter's trace measure. Each positive joint density H_l is dominated by the early trace-one density E. With R = √E and inverse on its support, F_l = R⁺ H_l R⁺ gives H_l = R F_l R and ∑F_l ≤ I. This recovers the dephasing proof for information without assigning any dimension to the output. The memory dimension result separately uses rank after Kraus refinement.

## A sharper cost distinction for d=4

Assume the full uniform sign ensemble, all nonzero shifts, a single early quantum measurement with only a classical record remaining, and charge all retained labels including shared random coins. The optimum mean signed score 2/3 needs just four labels. Achieving mean conditional TV 1/6 to the uniform correct-edge law requires at least sixteen labels. Conditional TV is averaged over the input and shift.

**Structure at equality.** A rank-one effect refined from any optimal measurement must saturate the graph bound at every positive label. A tree gives a strictly smaller spectral radius. On a triangle the maximizing magnitudes are equal on the three vertices, with the fourth zero. Each shift must use the unique edge contained in the triangle. To get equality on all three edges, relative phases must be real signs and the response must use their product. Thus refinement of a single retained label cannot combine distinct triangles or sign patterns. The response for that retained label would have to be optimal for all of them, which fixes both the omitted vertex and all relative signs. After merging duplicates the effects have form

    c_{o,r} |u_{o,r}><u_{o,r}|,

where u is the signed unit vector on the three indices other than o and r ranges over the four sign classes there. Use zero coefficients for missing labels. Write C_o = ∑_r c_{o,r}. Each diagonal condition on the sum of the effects gives ∑_{o≠i} C_o=3, hence C_o=1 for every o. In particular at least four labels are necessary.

**Four suffice for mean score.** Divide these rows by √3 and measure the orthonormal basis they form.

    0  1  1  1
    1  0 −1  1
    1  1  0 −1
    1 −1  1  0

Respond on the unique edge in the chosen triple, with its signed product. For each input and shift the correct masses are 9/12 and 1/12 on the two edges in some order, and the two incorrect masses are 1/12 each. The score is always 2/3 but the conditional TV is 5/12. Each label has the same posterior likelihood law as the triangle effects discussed in FRONTIER. The information is (ln 3)/2 nats. See four_effects.py for the finite direct check.

**Sixteen are necessary for optimal distance.** For each input x, put c_o = c_{o,r(x)} with r(x) its restriction to the triple modulo overall sign. The probability of reporting the triple omitting o is

    p_o = 1/12 + (2/3)c_o

because the agreeing projector has Born probability 3/4 before scaling and all other projectors on that triple have 1/12. Thus ∑_o c_o=1. Every unordered pair of omissions o,h supplies one output edge e, the complement of {o,h}, for the unique shift of that edge. The total wrong mass on e is exactly 1/12. Indeed the off-diagonal completeness condition for e gives ∑ c_{j,r} r_i r_l=0 summed over j in {o,h} and all signs, with e={i,l}. The total of these coefficients is two, so precisely unit coefficient weight predicts the wrong sign. Those projectors have unscaled probability 1/12.

The TV for any input and shift equals the wrong mass plus the sum of positive excesses of correct edge masses over 1/2. Mean TV 1/6 requires no excess on any edge at any input. Since each edge has wrong mass 1/12 and the two edge probabilities sum to one, we need

    5/12 ≤ p_o+p_h ≤ 7/12,    hence   3/8 ≤ c_o+c_h ≤ 5/8.

For fixed o summing these constraints over the other three omissions gives 9/8 ≤ 1+2c_o ≤ 15/8. Every sign class on every triple occurs for some input. All sixteen coefficients must therefore lie in [1/16,7/16], and at least sixteen retained labels are required. Choosing every coefficient equal to 1/4 works as verified in exact.py. If exactly uniform edges are also required then all p_o=1/4 for every x, forcing all coefficients to be 1/4.

This label cost concerns early quantum measurements with no remaining quantum system. It does not impose a sixteen-message requirement on the distinct classical problem where the sender directly knows x. If independent public coins are free one can randomize the four-outcome basis by diagonal signs and retain the coin externally. Counting only the message then gives four outcomes per setting.
