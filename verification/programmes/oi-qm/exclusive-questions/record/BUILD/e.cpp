// periodic cubic lattices a x b x c, papers' rounded law, record = now and before of cell 0, all definite starts of the other cells
#include <cstdio>
#include <vector>
#include <array>
#include <cstdlib>
using namespace std;
int main(int ac,char**av){int a=atoi(av[1]),b=atoi(av[2]),c=atoi(av[3]),q=atoi(av[4]);long TM=atol(av[5]);int N=a*b*c;
 auto id=[&](int x,int y,int z){return ((x+a)%a)+a*(((y+b)%b)+b*((z+c)%c));};
 vector<array<int,6>> g(N);for(int x=0;x<a;x++)for(int y=0;y<b;y++)for(int z=0;z<c;z++)g[id(x,y,z)]={id(x+1,y,z),id(x-1,y,z),id(x,y+1,z),id(x,y-1,z),id(x,y,z+1),id(x,y,z-1)};
 long M=1;for(int i=0;i<2*(N-1);i++)M*=q;long nx=0,np=0,nb=0,nj=0,cap=0;int R=q*q;
 for(long st=0;st<M;st++){vector<vector<int>>u(R,vector<int>(N)),w=u,u0,w0;for(int r=0;r<R;r++){long z=st;for(int i=1;i<N;i++){u[r][i]=z%q;z/=q;w[r][i]=z%q;z/=q;}u[r][0]=r/q;w[r][0]=r%q;}u0=u;w0=w;
  bool fx=0,fp=0,fj=0;long t;for(t=1;t<=TM;t++){for(int r=0;r<R;r++){vector<int>n(N);for(int i=0;i<N;i++){int s=1;for(int k:g[i])s+=u[r][k];n[i]=((s/3-w[r][i])%q+q)%q;}w[r]=u[r];u[r]=n;}
   for(int A=0;A<1<<(N-1);A++){bool ok[2][2];for(int k=0;k<2;k++){int Q=k?((1<<N)-1)&~A:A;bool X=1,P=1;for(int r=0;r<R&&(X||P);r++)for(int s=0;s<r;s++){bool same=1;for(int i=0;i<N&&same;i++)if(Q>>i&1)same=u[r][i]==u[s][i]&&w[r][i]==w[s][i];if(same){if(r/q!=s/q)X=0;if(r%q!=s%q)P=0;}}ok[k][0]=X;ok[k][1]=P;}
    bool X=ok[0][0]&&ok[1][0],P=ok[0][1]&&ok[1][1];fx|=X;fp|=P;fj|=X&&P;}
   if(fj)break;if(u==u0&&w==w0)break;}
  if(t>TM)cap++;nx+=fx;np+=fp;nb+=fx&&fp;nj+=fj; if(fx&&!fp&&nx<3||fp&&!fx&&np<3){printf("  start %ld x%d p%d t=%ld\n",st,fx,fp,t);}}
 printf("%dx%dx%d q%d starts %ld x %ld p %ld both %ld joint %ld uncut %ld %s\n",a,b,c,q,M,nx,np,nb,nj,cap,nx&&np&&!nb?"CONFLICT":"");}
