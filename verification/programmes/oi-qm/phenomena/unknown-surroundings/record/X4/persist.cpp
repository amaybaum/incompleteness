// Raw rounded rule, q=2, full 3-D torus L^3, 64 independent worlds per word. Uniform fair start (both slices). No later randomness.
// ./persist L T runs seed  -> survivors S(T) of single-cell / 2x2x2-block events, hazards. L >= 2T: no periodic image can matter.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
using namespace std; typedef uint64_t u;
int main(int c,char**v){int L=atoi(v[1]),T=atoi(v[2]),R=atoi(v[3]);mt19937_64 g(atoi(v[4]));size_t N=(size_t)L*L*L;
 auto id=[&](int x,int y,int z){return ((size_t)((x+L)%L)*L+(y+L)%L)*L+(z+L)%L;};
 vector<vector<double>> S(5,vector<double>(T+1,0));
 for(int r=0;r<R;r++){vector<u>a(N),b(N),t(N),q(N,~0ull),f(N,~0ull),k(N,~0ull);for(auto&w:a)w=g();for(auto&w:b)w=g();
  for(int n=0;n<=T;n++){double s0=0,s1=0,s2=0,s3=0,s4=0;
   for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<L;z++){size_t i=id(x,y,z);
     s0+=__builtin_popcountll(q[i]);s1+=__builtin_popcountll(f[i]);s4+=__builtin_popcountll(k[i]);
     size_t j[7]={id(x+1,y,z),id(x,y+1,z),id(x,y,z+1),id(x+1,y+1,z),id(x+1,y,z+1),id(x,y+1,z+1),id(x+1,y+1,z+1)};
     u A=q[i],B=f[i];for(int m=0;m<7;m++){A&=q[j[m]];B&=f[j[m]];}s2+=__builtin_popcountll(A);s3+=__builtin_popcountll(B);}
   S[0][n]+=s0;S[1][n]+=s1;S[2][n]+=s2;S[3][n]+=s3;S[4][n]+=s4; if(n==T)break;
   for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<L;z++){size_t i=id(x,y,z);
     u p[6]={b[id(x+1,y,z)],b[id(x-1,y,z)],b[id(x,y+1,z)],b[id(x,y-1,z)],b[id(x,y,z+1)],b[id(x,y,z-1)]};u o=0,w=0,h=0;
     for(u e:p){u c1=o&e;o^=e;u c2=w&c1;w^=c1;h^=c2;}
     t[i]=(w&~h)|(h&~w&~o);}                                     // sum 2,3 or 4
   for(size_t i=0;i<N;i++){u nw=a[i]^t[i];a[i]=b[i];b[i]=nw;q[i]&=~t[i];f[i]&=t[i];k[i]&=g()|g();} // k: control with fresh fair arrivals, hazard 1/4
  }}
 double M=64.0*N*R;const char*nm[5]={"cell never toggles","cell always toggles","2x2x2 never toggles","2x2x2 always toggles","control 1/4"};
 for(int e=0;e<5;e++){printf("%s\n T survivors hazard\n",nm[e]);for(int n=0;n<=T;n++)if(S[e][n]>0)printf(" %2d %.0f %.4f\n",n,S[e][n],n<T?1-S[e][n+1]/S[e][n]:0);}
 printf("samples %.3g\n",M);}
