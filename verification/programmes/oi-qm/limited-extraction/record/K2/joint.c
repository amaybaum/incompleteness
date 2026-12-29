#include <stdio.h>
#include <stdlib.h>
#include <string.h>
// real exchange: read a(z), b(z) leaves, slot gets wind h: z += (h-b(z))*A, where a(A)=0,b(A)=1 (A = dual direction of a). <a,b>=1.
// fields: f pairs over Z_q; n carriers first, then spares (x known=0, p uniform). Worst posterior support of U for every action list, catch pattern, history.
int q,f,n,L,ret,cleanw,knownsp; int D; int act[4000][3][6]; int na; int pw[8];
static int pr(int*u,int*v){int s=0;for(int i=0;i<f;i++)s+=u[2*i]*v[2*i+1]-u[2*i+1]*v[2*i];return((s%q)+q)%q;}
static int ev(int*u,int*z){int s=0;for(int i=0;i<2*f;i++)s+=u[i]*z[i];return s%q;}
int main(int c,char**v){q=atoi(v[1]);n=atoi(v[2]);int sp=atoi(v[3]);L=atoi(v[4]);int allb=atoi(v[5]);ret=atoi(v[6]);cleanw=atoi(v[7]);knownsp=atoi(v[8]);
 f=n+sp;D=2*f;int N=1;for(int i=0;i<D;i++)N*=q;
 for(int i=1;i<N;i++){int a[6];for(int k=0,t=i;k<D;k++,t/=q)a[k]=t%q;int got=0;for(int j=1;j<N;j++){int b[6];for(int k=0,t=j;k<D;k++,t/=q)b[k]=t%q;
   if(pr(a,b)!=1||(got&&!allb))continue;got=1;memcpy(act[na][0],a,sizeof a);memcpy(act[na][1],b,sizeof b);
   // direction A: coefficients u with a.u=0,b.u=1 and commuting with everything symplectically orthogonal: A = J a up to sign
   int A[6]={0};for(int k=0;k<f;k++){A[2*k]=(q-a[2*k+1])%q;A[2*k+1]=a[2*k];}
   if(ev(b,A)!=1)for(int k=0;k<D;k++)A[k]=(q-A[k])%q; if(ev(b,A)!=1||ev(a,A)!=0){puts("bad");return 1;}
   memcpy(act[na][2],A,sizeof A);na++;}}
 int nz=1;for(int i=0;i<2*n+(knownsp?0:sp);i++)nz*=q;int nu=1;for(int i=0;i<2*n;i++)nu*=q;int nh=1;if(cleanw!=1)for(int i=0;i<L;i++)nh*=q;
 long tot=1;for(int i=0;i<L;i++)tot*=na;int nr=ret?(L==2?2:L==3?6:1):1;int ql=1;for(int i=0;i<2*L;i++)ql*=q;
 static unsigned char seen[8000][81];int minsup[8][8];int viol=0;int worst[8];for(int i=0;i<8;i++)worst[i]=1<<30;long cases=0;
 static int zf[8000][6];for(int i=0;i<nz;i++){int t=i;for(int k=0;k<2*n;k++,t/=q)zf[i][k]=t%q;for(int s=0;s<sp;s++){zf[i][2*(n+s)]=0;zf[i][2*(n+s)+1]=knownsp?0:t%q;if(!knownsp)t/=q;}}
 for(long w=0;w<tot;w++)for(int r=0;r<nr;r++)for(int cat=0;cat<(1<<L);cat++){
  int rr[4]={0,r%2,r/2,0};int m=0;for(int l=0;l<L;l++){m+=cat>>l&1;m+=rr[l]>0;}
  memset(seen,0,(size_t)ql*81);
  for(int i=0;i<nz;i++)for(int h=0;h<nh;h++){int z[6];memcpy(z,zf[i],sizeof z);long t=w;int hh=h,out[4],code=0;
   for(int l=0;l<L;l++){int*a=act[t%na][0],*b=act[t%na][1],*A=act[t%na][2];t/=na;int y=ev(a,z);out[l]=ev(b,z);int wd=cleanw==1||(cleanw==2&&l==0)?0:hh%q;hh/=q;if(rr[l])wd=out[rr[l]-1];
    int d=(wd-out[l]+q)%q;for(int k=0;k<D;k++)z[k]=(z[k]+d*A[k])%q;code=code*q+y;code=code*q+((cat>>l&1)?out[l]:0);}
   seen[code][i%nu]=1;}
  cases++;for(int k=0;k<ql;k++){int s=0;for(int u=0;u<nu;u++)s+=seen[k][u];if(s&&s<worst[m])worst[m]=s;}}
 printf("q=%d n=%d spares=%d L=%d allb=%d returns=%d cleanwind=%d knownspare=%d: action lists %ld, cases %ld; fewest values of U left by m=",q,n,sp,L,allb,ret,cleanw,knownsp,tot,cases);
 for(int m=0;m<8;m++)if(worst[m]<1<<30)printf(" %d:%d",m,worst[m]);puts("");}
