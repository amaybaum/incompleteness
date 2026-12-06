/* Unit HMT (#1794): exhaustive exact rank computation over every translation-invariant
   subgroup K0 of the pair configurations on the ring Z/L, for the selected rule
   (p, c) -> (c, c_{i-1} + c_{i+1} - p_i) mod q, with every target T (|T| <= 2, up to
   translation), every holder region R disjoint from T (|R| <= 2) and every time 1 <= s <= qL.

   Input (stdin), written by hmt_enum.py: L q nfac, then per factor: nsub, then per submodule:
   dim followed by dim*2L entries. Arguments: worker index, number of workers.
   Coordinates: 2i is p_i, 2i+1 is c_i. All quantities are in units of log q.

   Per case: I_R = rank pi_R M^s K_T - rank pi_R M^s K', likewise for the rest,
   Red = I_R + I_Rc - 2|T|; Dcone = 2|C'| - rank pi_C' K0, C' = B_s(R) minus T;
   D(R_s) = 2|R| - rank pi_R M^s K_T (checked <= Dcone: cone_budget, control C3);
   dloc(2|R|) = max over coordinate sets J, |J| = 2|R|, of |J| - rank pi_J K0. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MX 16
typedef unsigned char u8;
static int L, q, N, NF, inv[8];
static int nsub[8], *sdim[8];
static u8 (*sbas[8])[MX];

static int rref(u8 A[][MX], int nr, int nc, const int *ord, int *piv) {
    int r = 0;
    for (int k = 0; k < nc && r < nr; k++) {
        int c = ord ? ord[k] : k, p = -1;
        for (int i = r; i < nr; i++) if (A[i][c]) { p = i; break; }
        if (p < 0) continue;
        if (p != r) { u8 t[MX]; memcpy(t, A[p], MX); memcpy(A[p], A[r], MX); memcpy(A[r], t, MX); }
        int iv = inv[A[r][c]];
        for (int j = 0; j < nc; j++) A[r][j] = (A[r][j] * iv) % q;
        for (int i = 0; i < nr; i++) if (i != r && A[i][c]) {
            int f = A[i][c];
            for (int j = 0; j < nc; j++) A[i][j] = (A[i][j] + (q - f) * A[r][j]) % q;
        }
        piv[r++] = c;
    }
    return r;
}

/* rank of the projection of rows B[0..n) onto columns cols[0..m) */
static int prank(u8 B[][MX], int n, const int *cols, int m) {
    u8 A[MX][MX]; int piv[MX];
    if (n == 0) return 0;
    for (int i = 0; i < n; i++) for (int j = 0; j < m; j++) A[i][j] = B[i][cols[j]];
    return rref(A, n, m, NULL, piv);
}

/* basis of the annihilator of span(B[0..n)) in F_q^N; returns its size */
static int perp(u8 B[][MX], int n, u8 P[][MX]) {
    u8 A[MX][MX]; int piv[MX], isp[MX] = {0};
    for (int i = 0; i < n; i++) memcpy(A[i], B[i], MX);
    int r = n ? rref(A, n, N, NULL, piv) : 0;
    for (int i = 0; i < r; i++) isp[piv[i]] = 1;
    int k = 0;
    for (int f = 0; f < N; f++) if (!isp[f]) {
        memset(P[k], 0, MX); P[k][f] = 1;
        for (int i = 0; i < r; i++) P[k][piv[i]] = (q - A[i][f]) % q;
        k++;
    }
    return k;
}

static void stepv(const u8 *v, u8 *o) {
    for (int i = 0; i < L; i++) {
        o[2 * i] = v[2 * i + 1];
        o[2 * i + 1] = (v[2 * ((i + L - 1) % L) + 1] + v[2 * ((i + 1) % L) + 1] + q - v[2 * i]) % q;
    }
}

int main(int argc, char **argv) {
    int wid = atoi(argv[1]), nw = atoi(argv[2]);
    if (scanf("%d %d %d", &L, &q, &NF) != 3) return 1;
    N = 2 * L;
    for (int a = 1; a < q; a++) for (int b = 1; b < q; b++) if (a * b % q == 1) inv[a] = b;
    long long total = 1;
    for (int f = 0; f < NF; f++) {
        if (scanf("%d", &nsub[f]) != 1) return 1;
        sdim[f] = malloc(sizeof(int) * nsub[f]);
        sbas[f] = malloc(sizeof(u8[MX]) * nsub[f] * MX);
        for (int s = 0; s < nsub[f]; s++) {
            if (scanf("%d", &sdim[f][s]) != 1) return 1;
            for (int i = 0; i < sdim[f][s]; i++) for (int j = 0; j < N; j++) {
                int x; if (scanf("%d", &x) != 1) return 1; sbas[f][s * MX + i][j] = x;
            }
        }
        total *= nsub[f];
    }
    /* targets up to translation: {0} and {0, a}, 1 <= a <= L/2 */
    int nT = 0, Tset[MX][2], Tsz[MX];
    Tset[nT][0] = 0; Tsz[nT++] = 1;
    for (int a = 1; a <= L / 2; a++) { Tset[nT][0] = 0; Tset[nT][1] = a; Tsz[nT++] = 2; }
    /* HMT_EXC set: only the configurations left exceptional by the coverage check, T = {0, 1},
       R = {2, 3} or {L - 2, L - 1}, s = 2 (NC-C counters only) */
    int exc = getenv("HMT_EXC") != NULL;
    int Smax = exc ? 2 : q * L;
    long long cases = 0, ncc = 0, nch = 0, nccr = 0, nccc = 0, nccp = 0, nchr = 0, nchc = 0, nchp = 0,
              c3 = 0, l2x = 0, redpos = 0, redpos_copy = 0, copy_nopos = 0;
    int minDps_ccp = 1 << 30, minDps_cc = 1 << 30, minDps_chp = 1 << 30, printed = 0, maxexcess = -99;
    int *dcache = malloc(sizeof(int) << L);
    for (long long idx = wid; idx < total; idx += nw) {
        /* assemble K0 */
        u8 K0[MX][MX]; int k = 0; long long t = idx; int combo[8];
        for (int f = NF - 1; f >= 0; f--) { combo[f] = t % nsub[f]; t /= nsub[f]; }
        for (int f = 0; f < NF; f++) {
            int s = combo[f];
            for (int i = 0; i < sdim[f][s]; i++) memcpy(K0[k++], sbas[f][s * MX + i], MX);
        }
        int DK = N - k; /* departure of the medium, in units of log q */
        for (int m = 0; m < (1 << L); m++) dcache[m] = -1;
        /* dloc(2), dloc(4): coordinate sets with first coordinate at site 0 (translation) */
        int dloc[5] = {0, 0, 0, 0, 0};
        for (int m = 2; m <= 4 && !exc; m += 2) {
            int J[4];
            for (J[0] = 0; J[0] < 2; J[0]++)
                for (J[1] = J[0] + 1; J[1] < N; J[1]++) {
                    if (m == 2) { int d = 2 - prank(K0, k, J, 2); if (d > dloc[2]) dloc[2] = d; continue; }
                    for (J[2] = J[1] + 1; J[2] < N; J[2]++) for (J[3] = J[2] + 1; J[3] < N; J[3]++) {
                        int d = 4 - prank(K0, k, J, 4); if (d > dloc[4]) dloc[4] = d;
                    }
                }
        }
        for (int ti = 0; ti < nT; ti++) {
            if (exc && ti != 1) continue;
            int Tmask = 0; for (int j = 0; j < Tsz[ti]; j++) Tmask |= 1 << Tset[ti][j];
            int nTc = 2 * Tsz[ti];
            /* K' and K_T: rref of K0 + X_T with T's coordinates first */
            u8 A[2 * MX][MX]; int na = 0, ord[MX], no = 0, piv[MX], isT[MX] = {0};
            for (int i = 0; i < k; i++) memcpy(A[na++], K0[i], MX);
            for (int j = 0; j < Tsz[ti]; j++) for (int sl = 0; sl < 2; sl++) {
                memset(A[na], 0, MX); A[na++][2 * Tset[ti][j] + sl] = 1; isT[2 * Tset[ti][j] + sl] = 1;
            }
            for (int c = 0; c < N; c++) if (isT[c]) ord[no++] = c;
            for (int c = 0; c < N; c++) if (!isT[c]) ord[no++] = c;
            int r = rref(A, na, N, ord, piv);
            u8 Kp[MX][MX], KT[MX][MX]; int nKp = 0, nKT = 0;
            for (int i = 0; i < r; i++) if (!isT[piv[i]]) memcpy(Kp[nKp++], A[i], MX);
            for (int i = 0; i < nKp; i++) memcpy(KT[nKT++], Kp[i], MX);
            for (int j = 0; j < Tsz[ti]; j++) for (int sl = 0; sl < 2; sl++) {
                memset(KT[nKT], 0, MX); KT[nKT++][2 * Tset[ti][j] + sl] = 1;
            }
            /* holder regions */
            int nR = 0, Rset[64][2], Rsz[64];
            for (int a = 0; a < L; a++) if (!(Tmask >> a & 1)) {
                Rset[nR][0] = a; Rsz[nR++] = 1;
                for (int b = a + 1; b < L; b++) if (!(Tmask >> b & 1)) { Rset[nR][0] = a; Rset[nR][1] = b; Rsz[nR++] = 2; }
            }
            int curprep_at0[64], prepbefore[64];
            u8 W[MX][MX], Wp[MX][MX], tmp[MX];
            for (int i = 0; i < nKT; i++) memcpy(W[i], KT[i], MX);
            for (int i = 0; i < nKp; i++) memcpy(Wp[i], Kp[i], MX);
            for (int ri = 0; ri < nR; ri++) {
                int cc[2]; for (int j = 0; j < Rsz[ri]; j++) cc[j] = 2 * Rset[ri][j] + 1;
                curprep_at0[ri] = prank(W, nKT, cc, Rsz[ri]) == 0;
                prepbefore[ri] = 0;
            }
            for (int s = 1; s <= Smax; s++) {
                for (int i = 0; i < nKT; i++) { stepv(W[i], tmp); memcpy(W[i], tmp, MX); }
                for (int i = 0; i < nKp; i++) { stepv(Wp[i], tmp); memcpy(Wp[i], tmp, MX); }
                u8 P[MX][MX], Pp[MX][MX];
                int nP = perp(W, nKT, P), nPp = perp(Wp, nKp, Pp);
                for (int ri = 0; ri < nR; ri++) {
                    if (exc && !(s == 2 && Rsz[ri] == 2 && ((Rset[ri][0] == 2 && Rset[ri][1] == 3) ||
                                 (Rset[ri][0] == L - 2 && Rset[ri][1] == L - 1)))) continue;
                    int cR[4], m = 0, Rmask = 0;
                    for (int j = 0; j < Rsz[ri]; j++) { cR[m++] = 2 * Rset[ri][j]; cR[m++] = 2 * Rset[ri][j] + 1; Rmask |= 1 << Rset[ri][j]; }
                    int rA = prank(W, nKT, cR, m), rAp = prank(Wp, nKp, cR, m);
                    /* rank of the projection to the rest = dim W - dim(W cap X_R),
                       dim(W cap X_R) = 2|R| - rank pi_R(W^perp) */
                    int rB = nKT - (m - prank(P, nP, cR, m));
                    int rBp = nKp - (m - prank(Pp, nPp, cR, m));
                    int IR = rA - rAp, IRc = rB - rBp, red = IR + IRc - nTc;
                    /* cone */
                    int Cmask = 0;
                    for (int j = 0; j < Rsz[ri]; j++) for (int d = -s; d <= s; d++) Cmask |= 1 << (((Rset[ri][j] + d) % L + L) % L);
                    Cmask &= ~Tmask;
                    if (dcache[Cmask] < 0) {
                        int cols[MX], nc = 0;
                        for (int i = 0; i < L; i++) if (Cmask >> i & 1) { cols[nc++] = 2 * i; cols[nc++] = 2 * i + 1; }
                        dcache[Cmask] = nc - prank(K0, k, cols, nc);
                    }
                    int dcone = dcache[Cmask], dR = m - rA;
                    cases++;
                    if (dR > dcone) c3++;
                    if (rA == 0 && k > 0) l2x++; /* pair readiness with a nonzero K0 */
                    /* linear copy check */
                    int copy = 0;
                    if (!exc) {
                        int cT[4], mt = 0;
                        for (int j = 0; j < Tsz[ti]; j++) { cT[mt++] = 2 * Tset[ti][j]; cT[mt++] = 2 * Tset[ti][j] + 1; }
                        u8 U[2 * MX][MX]; int nu = 0;
                        for (int side = 0; side < 2; side++) {
                            int cols[MX], nc = 0;
                            if (side == 0) for (int j = 0; j < m; j++) cols[nc++] = cR[j];
                            else for (int i = 0; i < N; i++) if (!(Rmask >> (i / 2) & 1)) cols[nc++] = i;
                            u8 B[MX][MX]; int pv[MX];
                            for (int i = 0; i < nKT; i++) {
                                for (int j = 0; j < nc; j++) B[i][j] = W[i][cols[j]];
                                for (int j = 0; j < mt; j++) B[i][nc + j] = KT[i][cT[j]];
                            }
                            int rr = rref(B, nKT, nc + mt, NULL, pv);
                            for (int i = 0; i < rr; i++) if (pv[i] >= nc) {
                                memset(U[nu], 0, MX);
                                for (int j = 0; j < mt; j++) U[nu][j] = B[i][nc + j];
                                nu++;
                            }
                        }
                        int all[4] = {0, 1, 2, 3};
                        copy = prank(U, nu, all, mt) < mt;
                    }
                    if (red > 0) { redpos++; if (copy) redpos_copy++; }
                    if (red <= 0 && copy) copy_nopos++;
                    int ready = !curprep_at0[ri] && prepbefore[ri];
                    if (red > dcone) {
                        ncc++; if (ready) nccr++; if (copy) nccc++;
                        int dps = DK; /* departure of K0, compared per site below */
                        if (dps < minDps_cc) minDps_cc = dps;
                        if (ready && copy) { nccp++; if (dps < minDps_ccp) minDps_ccp = dps; }
                        if (red - dcone > maxexcess) maxexcess = red - dcone;
                        if (printed < 40) {
                            printf("NCC idx=%lld T=%d", idx, Tset[ti][0]); if (Tsz[ti] == 2) printf(",%d", Tset[ti][1]);
                            printf(" R=%d", Rset[ri][0]); if (Rsz[ri] == 2) printf(",%d", Rset[ri][1]);
                            printf(" s=%d red=%d dcone=%d dloc=%d ready=%d copy=%d DK=%d\n", s, red, dcone, dloc[m], ready, copy, DK);
                            printed++;
                        }
                    }
                    if (red > dloc[m]) {
                        nch++; if (ready) nchr++; if (copy) nchc++;
                        if (ready && copy) { nchp++; if (DK < minDps_chp) minDps_chp = DK; }
                    }
                }
                /* current-value readiness at time s, for later s */
                for (int ri = 0; ri < nR; ri++) {
                    int cc[2]; for (int j = 0; j < Rsz[ri]; j++) cc[j] = 2 * Rset[ri][j] + 1;
                    if (prank(W, nKT, cc, Rsz[ri]) == 0) prepbefore[ri] = 1;
                }
            }
        }
    }
    printf("SUMMARY L=%d q=%d worker=%d/%d media=%lld cases=%lld NCC=%lld NCC_ready=%lld NCC_copy=%lld NCC_ready_copy=%lld "
           "NCH=%lld NCH_ready=%lld NCH_copy=%lld NCH_ready_copy=%lld C3fail=%lld L2xfail=%lld redpos=%lld redpos_copy=%lld "
           "copy_redle0=%lld maxexcess=%d minDK_NCC=%d minDK_NCC_ready_copy=%d minDK_NCH_ready_copy=%d\n",
           L, q, wid, nw, total, cases, ncc, nccr, nccc, nccp, nch, nchr, nchc, nchp, c3, l2x, redpos, redpos_copy,
           copy_nopos, maxexcess, minDps_cc == 1 << 30 ? -1 : minDps_cc, minDps_ccp == 1 << 30 ? -1 : minDps_ccp,
           minDps_chp == 1 << 30 ? -1 : minDps_chp);
    return 0;
}
