# Narrowing the uniform working fraction in A

Use A's side-8 or side-16 torus and its nominal input times and physical answers. Let p be the fraction of the full uniform two-slice stock at −2,−1 giving the right answer for all eight launches. Independently of the small prepared calibration comparison,

    188592041015625 / 295147905179352825856
       ≤ p ≤
    1554667230227556534761 / 1208925819614629174706176.

These are approximately 0.000000638975 and 0.00128599. See bracket.py and bracket.log. The proof uses local independence on the full uniform reference. Prepared or conditioned stocks need the profile bound, not that independence. No sampling or probability of spontaneous manufacture enters.

## Two independent descriptions of the reference

Fix a data pair as a reference launch. Write u,v,w for current digits at −1 after data, 0, and 1 before request. Use f(s)=floor((s+1)/3), reducing updated digits modulo 8. A fixed input translation and the first reversible tick make u and v independent uniform fields. Also v and w are independent uniform fields. Conditional on v and the six w digits on arms a adjacent to the origin O, the six corresponding u digits are determined by

    u_a = f(sum of v on neighbours of a) − w_a mod 8.

Every other u digit is still independently uniform. Put c=v_O and take X,Y opposite first-axis arms.

When the two launch digits u_X,u_Y change, only eleven v digits can change. These are O and five other neighbours of each of X and Y. For each of the ten noncentral sites i=a+d, where a is X or Y and d is a unit direction with i≠O, the site a+2d is a radius-three neighbour of i and of no other site on this list. It does not touch O. Thus each relevant neighbour sum at i has one distinct private uniform u digit, even conditional on v, the six w digits and all other u digits. The code checks the geometry separately on the two tori.

## Sufficient family

1. Start at data 00. Require w_X=w_Y=3. The four transverse w digits must sum to z≡2 mod 3 and c must be (z−2)/3 mod 8. Of 8⁷ assignments to the six digits and c, 1,366 work for this requirement.
2. Ensure neither u_X nor u_Y is zero. Keeping c,w on the arms fixed, expose all v except the six sites 2a. Each v at 2a contributes to just its own arm sum. At least five of its eight settings work for each of X,Y since a single value of f mod 8 can occur at most three times in this interval. Pay a factor (5/8)².
3. Require the sum of all six u arms to be 1 modulo 3, so subtracting zero, one or two at the data ports leaves v_O unchanged. Use the other four independent v digits at 2a. With the other five neighbours of arm a summing to s, each relevant residue has the form ((f(s+t)−w_a) mod 8) mod 3 for t uniform in 0 through 7. For s from 0 through 35 and w_a from 0 through 7 there are eight possible triples of residue counts. Circularly convolving any four of these gives at least 1,131 ways to reach each desired sum out of 8⁴. The script checks all combinations of these tiny triples.
4. At the ten noncentral sites require their sums s of u neighbours to give f(s)=f(s−1). For each, at least five of eight private digits work. They are independent after conditioning as above, so the factor is at least (5/8)¹⁰.

Consequently all v values stay fixed under every data choice. The two w ports become 3+x and 3+y. After the request a selected zero gives total z+10 or z+11, while a selected one gives z+3 or z+4. With the required c the physical answer is respectively 4 or 2. This proves

    p ≥ (1366/8⁷) (5/8)¹² (1131/8⁴).

## Necessary crossings

Use 01 as reference. At fixed w_X=a,w_Y=b,c and transverse sum z, the two replies must be 4,2. This is possible only for a<4 and b≥4. A's direct count 21,846 of 8⁷ follows by summing over z with its four-digit multiplicity. For 10 the necessary halves are reversed. Bound the probability of these two crossings without requiring any other feature of the 10,00,11 launches.

For a single port with time-one digit vport and five noncentral time-zero digits g, its launch digit is t=(f(c+sum g)−vport) mod 8. The actual signed change δ of this launch digit when going from 01 to 10 is either −1 or +7 at X, either +1 or −7 at Y, picked by t+δ being in 0 through 7. Include both wrap cases. The new centre is among

    (c + floor((r+δ_X+δ_Y)/3)) mod 8,    r=0,1,2.

The actual r depends on the launch arms. Permit either crossing test to use its best centre from this list. It is chosen before averaging over the private radius-three digits since the centre is independent of these conditional on the arms and other sites.

For each component of g the new value is either l=(g_i+floor(δ/3)) mod 8 or (l+1) mod 8. The latter probability is between 2/8 and 3/8 for δ≡1 mod 3, and between 5/8 and 6/8 for δ≡2. This follows by cycling the private uniform digit through its eight settings. The code checks the endpoints for all δ and sums of the five remaining inputs. The choices are independent conditional on all nonprivate digits.

To upper bound one crossing, track the sum of low values, the number of ordinary choices and the number with l=7. A high outcome adds 1 or subtracts 7 respectively. At the leaves check whether (f(new centre + new sum)−t−δ) mod 8 lies in the required half. At each internal node maximize its success count over the two probability endpoints, multiplying probabilities by eight to work with integers. This bounds every admissible probability by linearity. Granting different optimizers on different paths only enlarges the bound. The resulting crossing count has denominator 8⁵ for each original g and centre.

Conditional on v, the six w digits and the other u digits, the two crossings depend on disjoint sets of private digits. Multiply their bounds. The maximization over possible centres leaves the bound depending only on c,a,b, the two g vectors and δ choices. For fixed c,a,b and fixed pair of changes, each factor depends on its own g only. The two vectors are disjoint independent uniform under the reference conditional on c and the six w digits. Thus the code sums each arm separately over its 8⁵ possible g, omitting incompatible t+δ, and multiplies the sums. Summing over signed changes and all admissible reference configurations with their multiplicities gives

    p ≤ 3109334460455113069522 / 8²⁷.

For spacing 5 the separate parity argument in A gives the square of these bounds for the two-use fraction. Neither endpoint purports to count the exact working set. The upper calculation discards constraints deliberately.
