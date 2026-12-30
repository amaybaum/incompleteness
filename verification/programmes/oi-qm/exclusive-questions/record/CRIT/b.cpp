// closed world n x 1 x 1, rounded rule, every definite start, all times up to CAP
#include <cstdio>
#include <vector>
#include <cstdlib>
#include <algorithm>
int main(int a,char**v){int n=atoi(v[1]),q=atoi(v[2]),CAP=atoi(v[3]);long tot=1;for(int i=0;i<2*(n-1);i++)tot*=q;
long nx=0,np=0,nb=0,j=0;int Q=q*q;long unfinished=0;
for(long s=0;s<tot;s++){std::vector<int>u(Q*n),w(Q*n);
 for(int r=0;r<Q;r++){long z=s;u[r*n]=r/q;w[r*n]=r%q;for(int i=1;i<n;i++){u[r*n+i]=z%q;z/=q;w[r*n+i]=z%q;z/=q;}}
 auto u0=u,w0=w;bool fx=0,fp=0,fj=0;int t=0;
 for(t=1;t<=CAP;t++){for(int r=0;r<Q;r++){int c[16];for(int i=0;i<n;i++){int S=4*u[r*n+i]+u[r*n+(i+1)%n]+u[r*n+(i+n-1)%n];c[i]=(((S+1)/3-w[r*n+i])%q+q)%q;}
   for(int i=0;i<n;i++){w[r*n+i]=u[r*n+i];u[r*n+i]=c[i];}}
  for(int m=1;m<(1<<(n-1));m++){bool ok[3]={1,1,1};
   for(int side=0;side<2;side++){int M=side?((1<<n)-1)^m:m;
    for(int r=0;r<Q;r++)for(int k=0;k<r;k++){bool eq=1;for(int i=0;i<n&&eq;i++)if(M>>i&1)eq=u[r*n+i]==u[k*n+i]&&w[r*n+i]==w[k*n+i];
     if(eq){ok[2]=0;if(r/q!=k/q)ok[0]=0;if(r%q!=k%q)ok[1]=0;}}}
   fx|=ok[0];fp|=ok[1];fj|=ok[2];}
  if(fj)break; if(u==u0&&w==w0)break;}
 if(t>CAP)unfinished++;nx+=fx;np+=fp;nb+=fx&&fp;j+=fj;}
printf("n=%d q=%d starts=%ld x-fact=%ld p-fact=%ld both(some times)=%ld joint=%ld unfinished=%ld\n",n,q,tot,nx,np,nb,j,unfinished);}
