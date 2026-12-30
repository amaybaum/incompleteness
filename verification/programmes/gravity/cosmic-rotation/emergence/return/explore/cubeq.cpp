// Monte Carlo: cube 2x2x2 in Z^3 (box 10^3, cone inside), rounded or linear rule, content E0=pattern e, O0=o at (t-1,t); outside uniform.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <random>
#include <cmath>
using namespace std; const int L=10;
static int id(int x,int y,int z){return (x*L+y)*L+z;}
int main(int c,char**v){int q=atoi(v[1]);long N=atol(v[2]);int lin=atoi(v[3]);int al=c>4?atoi(v[4]):1;
 mt19937_64 g(7+q); vector<vector<double>> M1,M3;
 // return: for o in 0..q-1, e in 0..q-1: law of one corner at step1, step3 (with corner's three inside nbrs value sum at step 2 ignored)
 double best=-1;int bo=0,be=0,bf=0;double b1=0,b3=0;
 for(int o=0;o<q;o++){ vector<vector<double>>H1(q,vector<double>(q,0)),H3(q,vector<double>(q,0));
  for(int e=0;e<q;e++)for(long n=0;n<N;n++){ static int a[1000],b[1000],d[1000];
    // slices: parity class only: a = slice t-1 on even sites, b= slice t on odd sites
    unsigned long long r=0;int k=0; for(int i=0;i<1000;i++){ if(!k){r=g();k=12;} int u; u=(r&31)*q>>5; if(q&(q-1)) u=g()%q; else {u=r&(q-1);} r>>=5;k--; a[i]=b[i]=u;}
    for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int z=0;z<2;z++){int i=id(4+x,4+y,4+z); if((x+y+z)&1)b[i]=o; else a[i]=e;}
    auto st=[&](int*A,int*B,int par,int m){ for(int x=1+m;x<L-1-m;x++)for(int y=1+m;y<L-1-m;y++)for(int z=1+m+((x+y+1+m+par)&1);z<L-1-m;z+=2){int i=id(x,y,z);int s=B[i-1]+B[i+1]+B[i-L]+B[i+L]+B[i-L*L]+B[i+L*L]; int f=lin?al*s:(s+1)/3; A[i]=((f-A[i])%q+q)%q;}};
    st(a,b,0,1);H1[e][a[id(4,4,4)]]++; st(b,a,1,2);st(a,b,0,3);H3[e][a[id(4,4,4)]]++; }
  for(int e=0;e<q;e++)for(int f=0;f<e;f++){double t1=0,t3=0;for(int y=0;y<q;y++){t1+=fabs(H1[e][y]-H1[f][y])/2/N;t3+=fabs(H3[e][y]-H3[f][y])/2/N;} if(t3-t1>best){best=t3-t1;bo=o;be=e;bf=f;b1=t1;b3=t3;}}
 }
 printf("q=%d lin=%d best rise one corner: o=%d e=%d vs %d TV1=%.4f TV3=%.4f\n",q,lin,bo,be,bf,b1,b3);
}
