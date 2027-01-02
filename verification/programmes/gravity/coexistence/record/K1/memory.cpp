// uniformly random state (invariant for the reversible rule): normalised correlation of Fourier mode k of every one-cell observable chi_j(X) between slice 0 and slice s (even s) 
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <complex>
#include <random>
#include <array>
#include <cmath>
using namespace std; typedef complex<double> C;
int main(int ac,char**av){int q=atoi(av[1]),L=atoi(av[2]),N=atoi(av[3]),T=atoi(av[4]);mt19937_64 r(7);int V=L*L*L;vector<int>p(V),c(V),n(V);
 vector<array<int,6>> nb(V);auto id=[&](int x,int y,int z){return((x+L)%L*L+(y+L)%L)*L+(z+L)%L;};
 for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<L;z++)nb[id(x,y,z)]={id(x+1,y,z),id(x-1,y,z),id(x,y+1,z),id(x,y-1,z),id(x,y,z+1),id(x,y,z-1)};
 int J=q/2; vector<vector<C>> chi(J+1,vector<C>(q));for(int j=1;j<=J;j++)for(int v=0;v<q;v++)chi[j][v]=polar(1.,2*M_PI*j*v/q);
 vector<C> e(L);for(int i=0;i<L;i++)e[i]=polar(1.,2*M_PI*i/L);
 auto mode=[&](vector<int>&s,int j){array<C,4> f{};for(int x=0;x<L;x++)for(int y=0;y<L;y++)for(int z=0;z<L;z++){C v=chi[j][s[id(x,y,z)]];f[0]+=v;f[1]+=v*e[x];f[2]+=v*e[y];f[3]+=v*e[z];}return f;};
 vector<vector<array<C,2>>> acc(J+1,vector<array<C,2>>(T+1));
 for(int s=0;s<N;s++){for(int i=0;i<V;i++)p[i]=r()%q,c[i]=r()%q;vector<array<C,4>> f0(J+1);for(int j=1;j<=J;j++)f0[j]=mode(p,j);
  for(int t=2;t<=T;t++){for(int i=0;i<V;i++){int S=0;for(int k:nb[i])S+=c[k];n[i]=(((S+1)/3-p[i])%q+q)%q;}p.swap(c);c.swap(n);if(t%2==0)for(int j=1;j<=J;j++){auto f=mode(c,j);C a=0;for(int d=1;d<4;d++)a+=f[d]*conj(f0[j][d]);
    C b=0;/*also the anticorrelated partner*/for(int d=1;d<4;d++)b+=f[d]*f0[j][d];acc[j][t][0]+=a/3./double(V);acc[j][t][1]+=f[0]*conj(f0[j][0])/double(V);}}}
 printf("q=%d L=%d runs %d (statistical error about %.3f): largest |correlation| over observables, mode k=2pi/%d at slices 2,4,..:",q,L,N,1/sqrt(3.*N),L);for(int t=2;t<=T;t+=2){double b=0;for(int j=1;j<=J;j++)b=max(b,abs(acc[j][t][0])/N);printf(" %.3f",b);}printf(" | k=0:");for(int t=2;t<=T;t+=2){double b=0;for(int j=1;j<=J;j++)b=max(b,abs(acc[j][t][1])/N);printf(" %.3f",b);}puts("");}
