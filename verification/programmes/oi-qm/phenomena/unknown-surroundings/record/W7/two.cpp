// 2-D analogues: second-order rule on Z^2, a cell toggles its older value iff (sum of 4 neighbours) in A.  Half-world.
// All 2^(n*n) contents of an n-box; which keep the centre's history against sampled outsides (constants, plane waves f(t+-x+-y), stripes, random)?
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
using namespace std;typedef uint64_t u;const int M=70,W=2*M+1;static u X[W][W];static mt19937_64 g(3);
static u tog(u a,u b,u c,int A){ // bits of the sum: a + 2b + 4c
 u r=0;if(A&1)r|=~a&~b&~c;if(A&2)r|=a&~b;if(A&4)r|=~a&b;if(A&8)r|=a&b;if(A&16)r|=c;return r;}
int main(int ac,char**v){int n=atoi(v[1]),Tm=atoi(v[2]);int lo=-(n/2),N=n*n;
 for(int A=0;A<32;A++){bool ok=true;for(int l=0;l<3;l++){int s=(A>>l&1)+(A>>(l+1)&1)+(A>>(l+2)&1);if(s==0||s==3)ok=false;}if(!ok||(A&1))continue; // corner property; complement gives the same up to a global clock
  vector<uint32_t>S;bool first=true;size_t cnt=1u<<N;printf("A={");for(int i=0;i<5;i++)if(A>>i&1)printf("%d",i);printf("} n=%d:",n);
  for(int T=6;T<=Tm;T=T<16?T+2:T+8){int K=first?12:T<30?150:600;vector<vector<char>>P(K,vector<char>((2*T+3)*(2*T+3)));
   for(int k=0;k<K;k++){int kd=k<2?k:g()%5+2;vector<int>f(4*T+20);double p=(1+g()%9)/10.;for(int&q:f)q=(g()%1000)<p*1000;int sx=g()&1?1:-1,sy=g()&1?1:-1,V=g()&15;
    for(int x=-T-1;x<=T+1;x++)for(int y=-T-1;y<=T+1;y++){int b;if(kd<2)b=kd;else if(kd==2)b=f[((x+y)&1)+sx*x+sy*y+2*T+5];else if(kd==3)b=V>>((x>0)+2*(y>0))&1;else b=(g()%1000)<p*1000;P[k][(x+T+1)*(2*T+3)+y+T+1]=b;}}
   vector<uint32_t>R;size_t m=first?cnt:S.size();for(size_t b=0;b<m;b+=64){int w=m-b<64?m-b:64;vector<u>c(N,0);
     for(int j=0;j<w;j++){uint32_t q=first?b+j:S[b+j];for(int i=0;i<N;i++)c[i]|=(u)(q>>i&1)<<j;}
     u al=w==64?~0ull:(1ull<<w)-1;vector<u>ref(T+2);
     for(int k=0;k<K&&al;k++){for(int x=-T-1;x<=T+1;x++)for(int y=-(T+1-abs(x));y<=T+1-abs(x);y++){int i=x-lo,j=y-lo;X[x+M][y+M]=(i>=0&&i<n&&j>=0&&j<n)?c[i*n+j]:P[k][(x+T+1)*(2*T+3)+y+T+1]?~0ull:0;}
      for(int t=2;t<=T&&al;t++){int r=T+1-t;for(int x=-r;x<=r;x++){int q=r-abs(x),y0=-q;if((y0+x+t)&1)y0++;for(int y=y0;y<=q;y+=2){u*p=&X[x+M][y+M];u a=0,bb=0,cc=0;for(u e:{p[W],p[-W],p[1],p[-1]}){u c1=a&e;a^=e;u c2=bb&c1;bb^=c1;cc|=c2;}*p^=tog(a,bb,cc,A);}}
       if(t%2==0){if(!k)ref[t]=X[M][M];else al&=~(ref[t]^X[M][M]);}}}
     for(int j=0;j<w;j++)if(al>>j&1)R.push_back(first?b+j:S[b+j]);}
   S.swap(R);first=false;printf(" T%d:%zu",T,S.size());fflush(stdout);if(S.empty())break;}
  for(size_t i=0;i<S.size()&&i<3;i++)printf(" [%x]",S[i]);puts("");}}
