// An n-box of order (0 = zeros, 1 = stripes, 2 = fair random content, control) in uniform fair surroundings, raw rule, 3-D torus L, 64 worlds per word.
// Prints the share of worlds in which the middle cell has so far kept its ideal history (zeros: never toggles; stripes: always toggles).
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
using namespace std; typedef uint64_t u;
int main(int c,char**v){int L=atoi(v[1]),T=atoi(v[2]),R=atoi(v[3]),kind=atoi(v[4]),n=atoi(v[5]);mt19937_64 g(77+n+100*kind);size_t N=(size_t)L*L*L,P=(size_t)L*L;
 vector<double> S(T+1,0);int m=L/2;size_t ce=((size_t)m*L+m)*L+m;vector<int> up(L),dn(L);for(int i=0;i<L;i++)up[i]=(i+1)%L,dn[i]=(i+L-1)%L;
 for(int r=0;r<R;r++){vector<u>a(N),b(N);for(auto&w:a)w=g();for(auto&w:b)w=g();
  if(kind<2)for(int s=0;s<2;s++)for(int x=0;x<n;x++)for(int y=0;y<n;y++)for(int z=0;z<n;z++){size_t i=((size_t)(m-n/2+x)*L+m-n/2+y)*L+m-n/2+z;(s?b:a)[i]=kind?((x+y)&1?~0ull:0):0;}
  u q=~0ull;S[0]+=64;
  for(int t=0;t<T;t++){for(int x=0;x<L;x++){const u*b0=&b[x*P],*b1=&b[up[x]*P],*b2=&b[dn[x]*P];u*A=&a[x*P];for(int y=0;y<L;y++){int y1=up[y]*L,y2=dn[y]*L,y0=y*L;for(int z=0;z<L;z++){
    u p[6]={b1[y0+z],b2[y0+z],b0[y1+z],b0[y2+z],b0[y0+up[z]],b0[y0+dn[z]]};u o=0,w=0,h=0;for(u e:p){u c1=o&e;o^=e;u c2=w&c1;w^=c1;h^=c2;}
    u tg=(w&~h)|(h&~w&~o);A[y0+z]^=tg;if((size_t)(x*P+y0+z)==ce)q&=kind==1?tg:~tg;}}}
   a.swap(b);S[t+1]+=__builtin_popcountll(q);if(!q)break;}}
 int med=0;while(med<=T&&S[med]*2>=S[0])med++;int q9=0;while(q9<=T&&S[q9]*10>=S[0])q9++;int lst=0;while(lst<T&&S[lst+1]>0)lst++;
 printf("kind %d box %2d worlds %.0f  half lost at tick %d, nine tenths at %d, last at %d\n",kind,n,S[0],med,q9,lst);}
