/* REV-RED (#1741) exhaustive sweep of every map of V x H, |V| = 2, |H| = 4 (8^8 maps).
 *
 * A point (x, h) is encoded as 4 x + h. Families: E_perm {id, flip}, E_reset {id, write 0,
 * write 1}. Per map it computes, from the map definition and in integer arithmetic:
 *   N12   the stationarity condition at K = 1 and K = 2 in E_perm
 *   Red   distinct hidden values have different passive visible trajectories from some root
 *   G     bijectivity
 *   Coup  the coupling condition (E_perm, horizon 2)
 *   TM    the transient-merge condition for H_E = hidden values of the image
 *   TS_f  tree-separation and response-tree stationarity at depth 8 in family f
 * and, for every candidate (N12, Red, not G, Coup), the least |H'| <= 4 of a uniform-prior
 * bijection of V x H' whose statistics equal the candidate's at horizon K = 2..5 in E_perm and
 * E_reset. Statistics are counts scaled by 12; a table lookup is by a 64-bit hash, and every hit
 * is confirmed by recomputing the stored bijection's statistics and comparing them exactly.
 *
 * Modes: "sweep" prints the tallies; "sample" reads map codes (one per line) from stdin and prints
 * the per-map predicates N12 Red G Coup TM TS_perm TS_reset, for comparison with Python.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

#define KMIN 2
#define KMAX 5
#define NK (KMAX - KMIN + 1)

static int act(int fam, int a, int z, int m) {
  if (a == 0) return z;
  if (fam == 0) return z < m ? z + m : z - m;       /* flip */
  return a == 1 ? z % m : m + z % m;                 /* write 0, write 1 */
}
static int nA(int fam) { return fam == 0 ? 2 : 3; }

static int ipow(int b, int e) { int r = 1; while (e--) r *= b; return r; }

/* scaled statistics at horizon K: out[(x * W + w) * R + r], W = nA^K, R = 2^K */
static int stats(const int *F, int m, int fam, int K, int *out) {
  int A = nA(fam), W = ipow(A, K), R = 1 << K, sc = 12 / m;
  int len = 2 * W * R;
  memset(out, 0, sizeof(int) * len);
  for (int x = 0; x < 2; x++)
    for (int w = 0; w < W; w++)
      for (int h = 0; h < m; h++) {
        int z = x * m + h, ww = w, r = 0;
        for (int k = 0; k < K; k++) {
          int a = ww % A; ww /= A;
          z = F[act(fam, a, z, m)];
          r = r * 2 + (z >= m);
        }
        out[(x * W + w) * R + r] += sc;
      }
  return len;
}

static uint64_t hsh(const int *v, int len) {
  uint64_t h = 1469598103934665603ULL;
  for (int i = 0; i < len; i++) { h ^= (uint64_t)(v[i] + 1); h *= 1099511628211ULL; }
  return h;
}

/* hash table of bijection signatures: key, m, perm */
typedef struct { uint64_t key; int m; int8_t p[8]; int used; } Ent;
#define TB (1 << 20)
static Ent *tab[2][NK];

static int bufA[2 * 243 * 32], bufB[2 * 243 * 32];

/* insert the statistics in bufA (length len, horizon K) unless an exactly equal entry exists;
   bijections are inserted in increasing |H'|, so a kept entry carries the least |H'| */
static void tab_put(int fam, int ki, int K, int len, uint64_t key, int m, const int *p) {
  Ent *T = tab[fam][ki];
  uint64_t i = key & (TB - 1);
  while (T[i].used) {
    if (T[i].key == key) {
      int q[8];
      for (int j = 0; j < 2 * T[i].m; j++) q[j] = T[i].p[j];
      int l2 = stats(q, T[i].m, fam, K, bufB);
      if (l2 == len && memcmp(bufA, bufB, sizeof(int) * len) == 0) return;
    }
    i = (i + 1) & (TB - 1);
  }
  T[i].used = 1; T[i].key = key; T[i].m = m;
  for (int j = 0; j < 2 * m; j++) T[i].p[j] = (int8_t)p[j];
}

/* least m of a bijection with exactly equal statistics, or 0 */
static int tab_get(int fam, int ki, int K, const int *v, int len) {
  Ent *T = tab[fam][ki];
  uint64_t key = hsh(v, len), i = key & (TB - 1);
  int best = 0;
  while (T[i].used) {
    if (T[i].key == key) {
      int p[8];
      for (int j = 0; j < 2 * T[i].m; j++) p[j] = T[i].p[j];
      int l2 = stats(p, T[i].m, fam, K, bufB);
      if (l2 == len && memcmp(v, bufB, sizeof(int) * len) == 0 && (best == 0 || T[i].m < best))
        best = T[i].m;
    }
    i = (i + 1) & (TB - 1);
  }
  return best;
}

static void build_tables(void) {
  for (int f = 0; f < 2; f++) for (int k = 0; k < NK; k++) tab[f][k] = calloc(TB, sizeof(Ent));
  for (int m = 1; m <= 4; m++) {
    int N = 2 * m, p[8], c[8];
    for (int i = 0; i < N; i++) { p[i] = i; c[i] = 0; }
    int i = 0;
    for (;;) {
      for (int f = 0; f < 2; f++)
        for (int K = KMIN; K <= KMAX; K++) {
          int len = stats(p, m, f, K, bufA);
          tab_put(f, K - KMIN, K, len, hsh(bufA, len), m, p);
        }
      /* Heap's algorithm */
      while (i < N && c[i] >= i) { c[i] = 0; i++; }
      if (i >= N) break;
      if (i % 2 == 0) { int t = p[0]; p[0] = p[i]; p[i] = t; }
      else { int t = p[c[i]]; p[c[i]] = p[i]; p[i] = t; }
      c[i]++; i = 0;
    }
  }
}

static int N12(const int *F) {
  int fib0 = 0;
  for (int z = 0; z < 8; z++) fib0 += (F[z] < 4);
  if (fib0 != 4) return 0;
  int cnt1[2][2][2], cnt2[2][2][2][2][2];
  memset(cnt1, 0, sizeof cnt1); memset(cnt2, 0, sizeof cnt2);
  for (int x = 0; x < 2; x++)
    for (int h = 0; h < 4; h++) {
      int z0 = x * 4 + h;
      for (int a = 0; a < 2; a++) {
        int z1 = F[act(0, a, z0, 4)];
        cnt1[x][a][z1 >> 2]++;
        for (int b = 0; b < 2; b++) {
          int z2 = F[act(0, b, z1, 4)];
          cnt2[x][a][b][z1 >> 2][z2 >> 2]++;
        }
      }
    }
  for (int a = 0; a < 2; a++) for (int b = 0; b < 2; b++)
    for (int u0 = 0; u0 < 2; u0++) for (int u1 = 0; u1 < 2; u1++)
      if (cnt2[0][a][b][u0][u1] + cnt2[1][a][b][u0][u1] != cnt1[u0][b][u1]) return 0;
  return 1;
}

static int Red(const int *F) {
  int tr[8][20];
  for (int z = 0; z < 8; z++) { int y = z; for (int t = 0; t < 20; t++) { tr[z][t] = y >> 2; y = F[y]; } }
  for (int h = 0; h < 4; h++) for (int k = h + 1; k < 4; k++) {
    int d = 0;
    for (int x = 0; x < 2; x++) for (int t = 0; t < 20; t++) if (tr[x * 4 + h][t] != tr[x * 4 + k][t]) d = 1;
    if (!d) return 0;
  }
  return 1;
}

static int G(const int *F) { int s = 0; for (int z = 0; z < 8; z++) s |= 1 << F[z]; return s == 255; }

static int Coup(const int *F) {
  int lo[2] = {0, 0}, hi[2] = {0, 0};
  for (int y = 0; y < 2; y++)
    for (int x = 0; x < 2; x++) {
      int p = 0, q = 0, T = 0;
      for (int h = 0; h < 4; h++) {
        int z1 = F[x * 4 + h];
        if ((z1 >> 2) != y) continue;
        T++;
        if ((F[z1] >> 2) == 0) p++;
        if ((F[z1 ^ 4] >> 2) == 0) q++;
      }
      int mm = p + q - T; lo[y] += mm > 0 ? mm : 0; hi[y] += p < q ? p : q;
    }
  return lo[0] <= hi[1] && lo[1] <= hi[0];
}

static int TM(const int *F) {
  int img = 0, hm = 0;
  for (int z = 0; z < 8; z++) { img |= 1 << F[z]; hm |= 1 << (F[z] & 3); }
  int E = hm | (hm << 4), nE = __builtin_popcount(hm);
  if (img != E) return 0;
  int seen = 0;
  for (int z = 0; z < 8; z++) if (E >> z & 1) { if (seen >> F[z] & 1) return 0; seen |= 1 << F[z]; }
  for (int v = 0; v < 2; v++)
    for (int t = 0; t < 8; t++) {
      int c1 = 0, c2 = 0;
      for (int h = 0; h < 4; h++) if (F[v * 4 + h] == t) { c1++; if (hm >> h & 1) c2++; }
      if (nE * c1 != 4 * c2) return 0;
    }
  return 1;
}

/* response trees at depth d as canonical ids, by refinement; returns 1 + 2 * stat when the
   trees separate the states (bit 0: separated, bit 1: separated and stationary), 0 otherwise */
static int TS2(const int *F, int fam, int d) {
  int id[8], nid[8];
  for (int z = 0; z < 8; z++) id[z] = z >> 2;
  int A = nA(fam);
  for (int k = 0; k < d; k++) {
    long key[8];
    for (int z = 0; z < 8; z++) {
      long kk = z >> 2;
      for (int a = 0; a < A; a++) kk = kk * 16 + id[F[act(fam, a, z, 4)]];
      key[z] = kk;
    }
    for (int z = 0; z < 8; z++) { nid[z] = 0; for (int y = 0; y < 8; y++) if (key[y] < key[z]) nid[z]++; }
    memcpy(id, nid, sizeof id);
  }
  for (int z = 0; z < 8; z++) for (int y = z + 1; y < 8; y++) if (id[z] == id[y]) return 0;
  int c1[8] = {0}, c2[8] = {0};
  for (int z = 0; z < 8; z++) { c1[id[F[z]]]++; c2[id[z]]++; }
  for (int i = 0; i < 8; i++) if (c1[i] != c2[i]) return 1;
  return 3;
}
static int TS(const int *F, int fam, int d) { return TS2(F, fam, d) == 3; }

/* the stationarity condition at horizon K (counts scaled by 3 = 12 / 4) */
static int bufC[2 * 243 * 32];
static int NK_holds(const int *F, int fam, int K) {
  int A = nA(fam), W = ipow(A, K), R = 1 << K, Wp = ipow(A, K - 1), Rp = 1 << (K - 1);
  stats(F, 4, fam, K, bufA);
  stats(F, 4, fam, K - 1, bufC);
  int nb = fam == 0 ? 2 : 1;
  for (int a = 0; a < nb; a++)
    for (int wp = 0; wp < Wp; wp++)
      for (int u = 0; u < R; u++) {
        int w = a + A * wp;
        int lhs = bufA[(0 * W + w) * R + u] + bufA[(1 * W + w) * R + u];
        int u0 = u >> (K - 1), rest = u & (Rp - 1);
        if (lhs != bufC[(u0 * Wp + wp) * Rp + rest]) return 0;
      }
  return 1;
}

static void decode(long code, int *F) { for (int i = 0; i < 8; i++) { F[i] = code & 7; code >>= 3; } }

int main(int argc, char **argv) {
  int F[8];
  if (argc > 1 && strcmp(argv[1], "sample") == 0) {
    long code;
    while (scanf("%ld", &code) == 1) {
      decode(code, F);
      printf("%ld %d %d %d %d %d %d %d\n", code, N12(F), Red(F), G(F), Coup(F), TM(F), TS(F, 0, 8), TS(F, 1, 8));
    }
    return 0;
  }
  build_tables();
  long n12 = 0, cand = 0, nG = 0, tm = 0, tmE[5] = {0}, tmRedNG = 0, tmCand = 0, ts[2] = {0}, tsNotG[2] = {0};
  long tmCandMatched5 = 0, redNotSep[2] = {0, 0}, nRed = 0, matchedNotN = 0;
  long matched[2][NK]; memset(matched, 0, sizeof matched);
  long matchedM[2][NK][5]; memset(matchedM, 0, sizeof matchedM);
  long matchedTM[2][NK]; memset(matchedTM, 0, sizeof matchedTM);
  for (long code = 0; code < (1L << 24); code++) {
    decode(code, F);
    int g = G(F); nG += g;
    int t = TM(F);
    if (t) {
      tm++;
      int hm = 0; for (int z = 0; z < 8; z++) hm |= 1 << (F[z] & 3);
      tmE[__builtin_popcount(hm)]++;
    }
    int rd = Red(F); nRed += rd;
    for (int f = 0; f < 2; f++) {
      int s = TS2(F, f, 8);
      if (s == 3) { ts[f]++; if (!g) tsNotG[f]++; }
      if (rd && s == 0) redNotSep[f]++;
    }
    if (!N12(F)) continue;
    n12++;
    int red = rd;
    if (t && red && !g) tmRedNG++;
    if (!red || g || !Coup(F)) continue;
    cand++;
    if (t) tmCand++;
    int all5 = 1;
    for (int f = 0; f < 2; f++)
      for (int K = KMIN; K <= KMAX; K++) {
        int len = stats(F, 4, f, K, bufA);
        int mm = tab_get(f, K - KMIN, K, bufA, len);
        if (mm && !NK_holds(F, f, K)) matchedNotN++;
        if (mm) { matched[f][K - KMIN]++; matchedM[f][K - KMIN][mm]++; if (t) matchedTM[f][K - KMIN]++; }
        if (!mm && K == KMAX) all5 = 0;
      }
    if (all5 && t) tmCandMatched5++;
  }
  printf("maps 16777216\n");
  printf("bijective %ld\n", nG);
  printf("N(1) and N(2) in E_perm %ld\n", n12);
  printf("candidates (N(1), N(2), Red, not G, Coup) %ld\n", cand);
  for (int f = 0; f < 2; f++)
    for (int K = KMIN; K <= KMAX; K++)
      printf("candidates matched within |H'|<=4, %s, K=%d: %ld (least |H'| 1..4: %ld %ld %ld %ld; with TM %ld)\n",
             f ? "E_reset" : "E_perm", K, matched[f][K - KMIN], matchedM[f][K - KMIN][1],
             matchedM[f][K - KMIN][2], matchedM[f][K - KMIN][3], matchedM[f][K - KMIN][4], matchedTM[f][K - KMIN]);
  printf("TM members %ld (|H_E| = 1..4: %ld %ld %ld %ld)\n", tm, tmE[1], tmE[2], tmE[3], tmE[4]);
  printf("TM and N(1), N(2), Red, not G %ld\n", tmRedNG);
  printf("TM candidates %ld; TM candidates matched at K=5 in both families %ld\n", tmCand, tmCandMatched5);
  for (int f = 0; f < 2; f++)
    printf("%s: TreeSep and TreeStat at depth 8 %ld; of them not bijective %ld\n", f ? "E_reset" : "E_perm", ts[f], tsNotG[f]);
  printf("Red maps %ld; Red maps not tree-separated at depth 8: E_perm %ld, E_reset %ld\n", nRed, redNotSep[0], redNotSep[1]);
  printf("matched candidates failing the stationarity condition at the matched horizon %ld\n", matchedNotN);
  return 0;
}
