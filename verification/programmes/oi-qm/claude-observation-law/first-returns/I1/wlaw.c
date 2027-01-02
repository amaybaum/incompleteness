#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define L 72
static int B[3][L][L][L]; static int d;
static unsigned long long s=88172645463325252ULL; static unsigned rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return (unsigned)(s>>20);}
static int lo[3],hi[3];
static int sum(int (*x)[L][L],int i,int j,int k){int S=x[i+1][j][k]+x[i-1][j][k]+x[i][j+1][k]+x[i][j-1][k]; if(d==3)S+=x[i][j][k+1]+x[i][j][k-1]; return S;}
static void step(int(*b)[L][L],int(*x)[L][L],int(*o)[L][L]){int nl[3]={L,L,L},nh[3]={-1,-1,-1};
 int k0=d==3?lo[2]-1:lo[2],k1=d==3?hi[2]+1:hi[2];
 for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)for(int k=k0;k<=k1;k++){int S=sum(x,i,j,k);int v=S%d==0?S/d-b[i][j][k]:b[i][j][k];o[i][j][k]=v;
  if(v){int p[3]={i,j,k};for(int q=0;q<3;q++){if(p[q]<nl[q])nl[q]=p[q];if(p[q]>nh[q])nh[q]=p[q];}}}
 for(int q=0;q<3;q++){if(nl[q]<lo[q])lo[q]=nl[q];if(nh[q]>hi[q])hi[q]=nh[q];}}
static long energy(int(*a)[L][L],int(*b)[L][L]){long e=0;int k0=d==3?lo[2]-1:lo[2],k1=d==3?hi[2]+1:hi[2];for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)for(int k=k0;k<=k1;k++){e+=d*(long)a[i][j][k]*a[i][j][k]+d*(long)b[i][j][k]*b[i][j][k]-(long)a[i][j][k]*sum(b,i,j,k);}return e;}
static double cen(int(*a)[L][L],int(*b)[L][L],double*c,int*nz,int*amp){double t=0;c[0]=c[1]=c[2]=0;*nz=0;*amp=0;for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++){int v=abs(a[i][j][k])+abs(b[i][j][k]);if(v){(*nz)++;if(v>*amp)*amp=v;t+=v;c[0]+=v*(double)i;c[1]+=v*(double)j;c[2]+=v*(double)k;}}for(int q=0;q<3;q++)c[q]/=t>0?t:1;return t;}
int main(int ac,char**av){d=atoi(av[1]);int T=atoi(av[2]);int seeds=atoi(av[3]);int As[5]={1,2,3,6,12};
 for(int sz=2;sz<=3;sz++)for(int q=0;q<5;q++){int A=As[q];int Ebad=0,rbad=0,big=0,maxw=0,lastmax=0,mnz=0,mamp=0;double mw=0,md=0,maxd=0,ml=0;long Emax=0;
  for(int r=0;r<seeds;r++){memset(B,0,sizeof B);int M=L/2;static int s0[2][3][3][3];memset(s0,0,sizeof s0);
   for(int l=0;l<2;l++)for(int i=0;i<sz;i++)for(int j=0;j<sz;j++)for(int k=0;k<(d==3?sz:1);k++)s0[l][i][j][k]=B[l][M+i][M+j][M+k]=(int)(rnd()%(2*A+1))-A;
   for(int p=0;p<3;p++){lo[p]=M;hi[p]=M+sz-1;} if(d==2)hi[2]=M; double c0[3],c1[3];int nz,amp;cen(B[0],B[1],c0,&nz,&amp);long E=energy(B[0],B[1]);if(E>Emax)Emax=E;int last=0,t;int w=sz;
   for(t=2;t<=T;t++){step(B[(t-2)%3],B[(t-1)%3],B[t%3]);int nw=0;for(int p=0;p<3;p++)if(hi[p]-lo[p]+1>nw)nw=hi[p]-lo[p]+1;if(nw>w){w=nw;last=t;}int edge=0;for(int p=0;p<d;p++)if(lo[p]<=2||hi[p]>=L-3)edge=1;if(edge){t++;break;}}
   t--; if(t<T)big++; if(energy(B[(t-1)%3],B[t%3])!=E)Ebad++; cen(B[(t-1)%3],B[t%3],c1,&nz,&amp);if(nz>mnz)mnz=nz;if(amp>mamp)mamp=amp;double D=0;for(int p=0;p<d;p++){double e=c1[p]-c0[p];if(e<0)e=-e;if(e>D)D=e;}
   md+=D/seeds;if(D>maxd)maxd=D;mw+=(double)w/seeds;ml+=(double)last/seeds;if(w>maxw)maxw=w;if(last>lastmax)lastmax=last;
   if(r<5){int a=t%3,b=(t-1)%3,c=(t+1)%3;for(int u=t;u>1;u--){step(B[a],B[b],B[c]);int z=a;a=b;b=c;c=z;} /* now a=layer1,b=layer0 */ for(int l=0;l<2;l++)for(int i=0;i<sz;i++)for(int j=0;j<sz;j++)for(int k=0;k<(d==3?sz:1);k++)if(B[l?a:b][M+i][M+j][M+k]!=s0[l][i][j][k])rbad++;}
  }
  printf("d=%d block %d A=%d: energy-violations %d reversal-errors %d reached-edge %d/%d hull mean %.1f max %d last growth mean %.0f max %d centre shift mean %.2f max %.2f nonzero<=%d amp<=%d Emax %ld\n",d,sz,A,Ebad,rbad,big,seeds,mw,maxw,ml,lastmax,md,maxd,mnz,mamp,Emax);}
}
