#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define L 20
#define N (L*L*L)
#define I(x,y,z) (((x)*L+(y))*L+(z))
typedef signed char T;
static int fl3[200];
int main(int ac,char**av){int A=atoi(av[1]),tk=atoi(av[2]);for(int i=0;i<200;i++){int a=i-100;fl3[i]=a>=0?a/3:-((2-a)/3);}
 static T b0[N],b1[N],b2[N],s0[N],s1[N];int M=9;int c0[4],c1[4],n0=0,n1=0;for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)if((i+j+k)&1)c1[n1++]=I(M+i,M+j,M+k);else c0[n0++]=I(M+i,M+j,M+k);
 int q=2*A+1;long tot=1;for(int i=0;i<8;i++)tot*=q;long comp=0,inter=0,big=0;long per[tk+1];memset(per,0,sizeof per);int noper=0,w0=0;
 for(long n=0;n<tot;n++){T*a=b0,*b=b1,*o=b2;memset(a,0,N);memset(b,0,N);memset(o,0,N);long m=n;int mx=0;for(int i=0;i<4;i++){a[c0[i]]=m%q-A;m/=q;}for(int i=0;i<4;i++){b[c1[i]]=m%q-A;m/=q;}
  memcpy(s0,a,N);memcpy(s1,b,N);int lo=M,hi=M+1,ev=0,p=0,dead=0;
  for(int t=1;t<=tk;t++){int g=0;/* grow box if a face is non-zero */
   int l2=lo,h2=hi;for(int i=lo-1;i<=hi+1;i++)for(int j=lo-1;j<=hi+1;j++){for(int k=lo-1;k<=hi+1;k++){int c=I(i,j,k);int S=b[c+1]+b[c-1]+b[c+L]+b[c-L]+b[c+L*L]+b[c-L*L];if(S>1||S<-1)ev=1;int v=fl3[S+101]-a[c];if(v>40||v<-40){dead=1;v=0;}o[c]=v;if(v){if(i<l2)l2=i;if(j<l2)l2=j;if(k<l2)l2=k;if(i>h2)h2=i;if(j>h2)h2=j;if(k>h2)h2=k;if(v>mx)mx=v;if(-v>mx)mx=-v;}}}
   (void)g;lo=l2;hi=h2;if(lo<M-5||hi>M+6||dead){dead=1;break;}T*h=a;a=b;b=o;o=h;
   if(!memcmp(a,s0,N)&&!memcmp(b,s1,N)){p=t;break;}}
  if(!dead){comp++;if(ev)inter++;if(mx>1)big++;if(p)per[p]++;else noper++;if(hi-lo>1)w0++;}}
 printf("A=%d starts %ld compact %ld interacting(|S|>=2) %ld with some |u|>=2 %ld, box grew beyond 2: %d, no period within %d: %d\nperiods:",A,tot,comp,inter,big,w0,tk,noper);for(int t=1;t<=tk;t++)if(per[t])printf(" %d:%ld",t,per[t]);printf("\n");}
