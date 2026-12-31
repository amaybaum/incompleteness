// One large world, finite cubic seed in the middle, everything dirty.  Every `step` ticks: reader block at distance d along y,
// and all "hot" blocks of 16^3 cells (at least 25 % ones): number, reach of the fire around the seed, hot blocks lying apart from it.
// usage: big N rho a d T step seed
#include <cstdio>
#include <cstdlib>
#include <random>
#include <cmath>
#include "half.h"
using namespace std;
int main(int c,char**v){int N=atoi(v[1]);double rho=atof(v[2]);int a=atoi(v[3]),d=atoi(v[4]);long T=atol(v[5]),step=atol(v[6]);mt19937_64 g(atoi(v[7]));int W=N/64;size_t P=(size_t)W*N;vector<u>s(P*(N+2),0);int m=N/2;
 auto ref=[&](int x,int y,int z)->u&{return s[((size_t)(z+1)*N+y)*W+x/64];};
 for(int z=0;z<a;z++)for(int y=0;y<a;y++)for(int x=0;x<a;x++)if(g()&1)ref(m-a/2+x,m-a/2+y,m-a/2+z)|=(u)1<<((m-a/2+x)%64);
 double L=log(1-rho);uniform_real_distribution<double>U(0,1);double M=(double)P*64*N,p=0;while(1){p+=1+floor(log(1-U(g))/L);if(p-1>=M)break;size_t q=(size_t)(p-1);s[P+q/64]^=(u)1<<(q%64);}
 int B=N/16;
 for(long t=0;t<=T;t++){
  if(t%step==0){vector<int>cn((size_t)B*B*B,0);for(int z=0;z<N;z++)for(int y=0;y<N;y++){u*r=&s[((size_t)(z+1)*N+y)*W];int*q=&cn[((size_t)(z/16)*B+y/16)*B];for(int i=0;i<W;i++){u w=r[i];for(int k=0;k<4;k++)q[4*i+k]+=__builtin_popcount(w>>(16*k)&0xffff);}}
   vector<char>hot(cn.size()),seen(cn.size(),0);long nh=0;for(size_t i=0;i<cn.size();i++)nh+=hot[i]=cn[i]>=1024;
   vector<size_t>st;int e=B/2;for(int k=-2;k<2;k++)for(int j=-2;j<2;j++)for(int i=-2;i<2;i++){size_t q=((size_t)(e+k)*B+e+j)*B+e+i;if(hot[q]&&!seen[q]){seen[q]=1;st.push_back(q);}}
   long comp=0;int reach=0;while(st.size()){size_t q=st.back();st.pop_back();comp++;int x=q%B,y=q/B%B,z=q/B/B;reach=max(reach,max(abs(16*x+8-m),max(abs(16*y+8-m),abs(16*z+8-m))));
     int D[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};for(auto&f:D){int X=x+f[0],Y=y+f[1],Z=z+f[2];if(X<0||Y<0||Z<0||X>=B||Y>=B||Z>=B)continue;size_t r=((size_t)Z*B+Y)*B+X;if(hot[r]&&!seen[r]){seen[r]=1;st.push_back(r);}}}
   int o=0;for(int z=m-5;z<m+5;z++)for(int y=m+d-5;y<m+d+5;y++)for(int x=m-5;x<m+5;x++)o+=ref(x,y,z)>>(x%64)&1;
   printf("t %ld reader ones %.3f, fire round the seed %ld blocks, reach %d; hot blocks elsewhere %ld\n",t,o/1000.,comp,reach,nh-comp);fflush(stdout);if(o>=250||reach>m-24)break;}
  half_step(s,W,N,N,t);}
}
