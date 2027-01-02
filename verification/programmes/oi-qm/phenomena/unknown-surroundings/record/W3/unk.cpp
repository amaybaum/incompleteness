// W3: what a window learns about one past bit b from unknown surroundings.  Wrong-cell law on stripes (= raw rule), 5 x 5 columns (nothing outside).
// slice 0: signal b at (0,0,0); slice 1: at (0,0,1).  Surroundings: every other cell with 1 <= z <= T+1 (mode 0, ahead) and also -T-1 <= z <= -3 (mode 1, all round) is wrong with chance rho, on both slices.
// window: nw = 1: column (0,0); nw = 9: 3 x 3 columns; heights 0 and -1, ticks 2..T.  Only cells of the signal's own half-world matter (parity), the others are left out.
// known: chance that the window's history depends on b, = information if the surroundings are known.
// unknown: lower bound = held-out score of a table decoder; upper bound = plug-in value (its mean is never below the truth, by convexity).
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <vector>
#include <algorithm>
#include <random>
#include <immintrin.h>
using namespace std; typedef unsigned long long u64; typedef __m256i V;
static inline V X(V a,V b){return _mm256_xor_si256(a,b);} static inline V A(V a,V b){return _mm256_and_si256(a,b);} static inline V O(V a,V b){return _mm256_or_si256(a,b);} static inline V N(V a,V b){return _mm256_andnot_si256(a,b);} // ~a & b
#ifndef COLS
#define COLS 5
#endif
const int C=COLS; int T,R,ZL; vector<V> buf[2][2]; // world, slice
#define AT(D,x,y,z) D[(((x)+1)*(C+2)+(y)+1)*(2*R+1)+(z)+R]
struct Rng{u64 s; u64 n(){ s^=s<<13; s^=s>>7; s^=s<<17; return s*2685821657736338717ULL;} double u(){return ((n()>>11)+0.5)*1.1102230246251565e-16;}};
static inline V tog(V p,V q,V a,V b,V c,V d){ V any=O(p,q),two=A(p,q); V l1=X(a,b),h1=A(a,b),l2=X(c,d),h2=A(c,d); V k0=X(l1,l2); V k4=A(h1,h2); V ge2=O(O(h1,h2),A(l1,l2)); V z=N(O(O(a,b),O(c,d)),_mm256_set1_epi64x(-1));
  V k3=N(k4,A(k0,ge2)); V le1=N(ge2,_mm256_set1_epi64x(-1)); return O(O(A(any,z),A(two,le1)),O(A(N(any,_mm256_set1_epi64x(-1)),O(k3,k4)),A(N(two,any),k4))); }
int main(int c,char**v){ double rho=atof(v[1]); T=atoi(v[2]); long nb=atol(v[3]); int nw=atoi(v[4]),mode=atoi(v[5]); Rng g{(u64)atol(v[6])*0x9E3779B97F4A7C15ULL+1}; for(int i=0;i<20;i++)g.n();
 R=2*T+4; size_t sz=(C+2)*(C+2)*(2*R+1); static V al; vector<V> B[2][2]; for(auto&b:B)for(auto&s:b)s.assign(sz,_mm256_setzero_si256());
 long n=nb*256; vector<u64> H[2]; for(auto&h:H)h.resize(n); int m=C/2; static double c1[2][4000]; double anyw[2]={0,0}; double L=log(1-rho);
 u64 mask[9*400]; for(auto&x:mask) x=g.n(); bool direct=(nw==1&&T-1<=64);
 for(long b=0;b<nb;b++){ for(auto&w:B)for(auto&s:w)fill(s.begin(),s.end(),_mm256_setzero_si256());
  // random planes by skipping
  vector<pair<int,int>> dummy; static vector<size_t> site[2]; static bool init=false; if(!init){init=true; for(int s=0;s<2;s++)for(int x=0;x<C;x++)for(int y=0;y<C;y++)for(int z=-T-1;z<=T+1;z++){ if(((x+y+z+s)&1))continue; if(z>=-2&&z<=0)continue; if(z<0&&!mode)continue; if(s==1&&z==1&&x==m&&y==m)continue; site[s].push_back(&AT(B[0][0],x,y,z)-&B[0][0][0]); } }
  for(int s=0;s<2;s++){ if(rho<=0)break; double tot=site[s].size()*256.0,p=floor(log(g.u())/L); while(p<tot){ long q=(long)p; ((u64*)&B[0][s][site[s][q>>8]])[(q&255)>>6]^=1ULL<<(q&63); p+=1+floor(log(g.u())/L);} }
  B[1][0]=B[0][0]; B[1][1]=B[0][1]; AT(B[1][0],m,m,0)=_mm256_set1_epi64x(-1); AT(B[1][1],m,m,1)=_mm256_set1_epi64x(-1);
  for(int w=0;w<2;w++){ V pl[64]; for(auto&x:pl)x=_mm256_setzero_si256(); int k=0; vector<V>*o=&B[w][0],*q=&B[w][1];
   for(int t=2;t<=T;t++){ int hi=T-t+1,lo=mode?-(T-t)-3:-min(t,T-t)-3; for(int x=0;x<C;x++)for(int y=0;y<C;y++){ int z0=lo+(((x+y+lo+t)&1)?1:0); V*a=&AT((*o),x,y,0); V*n0=&AT((*q),x,y,0),*xm=&AT((*q),x-1,y,0),*xp=&AT((*q),x+1,y,0),*ym=&AT((*q),x,y-1,0),*yp=&AT((*q),x,y+1,0);
      for(int z=z0;z<=hi;z+=2) a[z]=X(a[z],tog(n0[z-1],n0[z+1],xm[z],xp[z],ym[z],yp[z])); }
    swap(o,q); for(int x=0;x<C;x++)for(int y=0;y<C;y++){ if(nw==1?(x!=m||y!=m):(abs(x-m)>1||abs(y-m)>1))continue; int z=((x+y+t)&1)?-1:0; V e=AT((*q),x,y,z); if(direct)pl[k++]=e; else { u64 M=mask[k++]; for(int i=0;i<64;i++)if(M>>i&1)pl[i]=X(pl[i],e);} } }
   if(direct){ V s=_mm256_setzero_si256(); for(int i=0;i<k;i++){ s=O(s,pl[i]); for(int l=0;l<4;l++)c1[w][i]+=__builtin_popcountll(((u64*)&pl[i])[l]); } for(int l=0;l<4;l++)anyw[w]+=__builtin_popcountll(((u64*)&s)[l]); }
   for(int l=0;l<4;l++){ u64 a[64]; for(int i=0;i<64;i++)a[i]=((u64*)&pl[i])[l]; int j,kk; u64 mm=0x00000000FFFFFFFFULL,t; for(j=32;j;j>>=1,mm^=mm<<j)for(kk=0;kk<64;kk=((kk|j)+1)&~j){ t=((a[kk]>>j)^a[kk|j])&mm; a[kk]^=t<<j; a[kk|j]^=t; } for(int i=0;i<64;i++)H[w][b*256+l*64+i]=a[i]; } } }
 double known=0; for(long i=0;i<n;i++)known+=H[0][i]!=H[1][i]; known/=n; long h=n/2;
 vector<u64> tr[2],te[2]; for(int w=0;w<2;w++){ tr[w].assign(H[w].begin(),H[w].begin()+h); te[w].assign(H[w].begin()+h,H[w].end()); sort(tr[w].begin(),tr[w].end()); sort(te[w].begin(),te[w].end()); }
 double best=0,acc=0,se=0; auto cnt=[](vector<u64>&a,size_t&i,u64 k){ while(i<a.size()&&a[i]<k)i++; size_t j=i; while(j<a.size()&&a[j]==k)j++; double r=j-i; i=j; return r; };
 for(double al:{.05,.2,.5,1.,3.,10.}){ double sc=0,ac=0,s2=0; for(int w=0;w<2;w++){ size_t i0=0,i1=0,j=0; while(j<te[w].size()){ u64 k=te[w][j]; double c=cnt(te[w],j,k),a=cnt(tr[0],i0,k),b=cnt(tr[1],i1,k); double p=((w?b:a)+al)/(a+b+2*al); double s=1+log2(p); sc+=c*s; s2+=c*s*s; ac+=c*(p>.5?1:p==.5?.5:0);} } sc/=2*h; ac/=2*h; if(sc>best||al==.05){best=sc;acc=ac;se=sqrt((s2/(2*h)-sc*sc)/(2*h));} }
 for(int w=0;w<2;w++)sort(H[w].begin(),H[w].end()); double pi=0; size_t i=0,j=0,dis=0; while(i<(size_t)n||j<(size_t)n){ u64 k=min(i<(size_t)n?H[0][i]:~0ULL,j<(size_t)n?H[1][j]:~0ULL); double a=cnt(H[0],i,k),b=cnt(H[1],j,k); dis++; if(a)pi+=a/(2.0*n)*log2(2*a/(a+b)); if(b)pi+=b/(2.0*n)*log2(2*b/(a+b)); if(k==~0ULL)break; }
 double b1=0,ba=0; int bt=0; for(int i=0;i<T-1;i++){ double d=fabs(c1[1][i]-c1[0][i])/n; if(d>b1){b1=d;bt=i+2;} } ba=fabs(anyw[1]-anyw[0])/n;
 printf("rho %g T %d rhoT %.3f window %d mode %d samples %ld: known %.5f  unknown between %.5f (+-%.5f) and %.5f  best guess right %.4f  histories %zu | one cell at one tick right %.4f (tick %d), \"anything seen\" right %.4f\n",rho,T,rho*T,nw,mode,n,known,best,se,pi,acc,dis,.5+b1/2,bt,.5+ba/2); }
