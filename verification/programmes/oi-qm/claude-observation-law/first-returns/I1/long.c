#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define L 120
#define N (L*L*L)
typedef int T;
static T H[4][N]; /* history */
#define I(x,y,z) ((((x)+L)%L)*L*L+(((y)+L)%L)*L+(((z)+L)%L))
static int fdiv(int a,int b){int q=a/b; if(a%b<0)q--; return q;}
static void step(T*b,T*x,T*o,int lin){ /* o = f(x)-b */
 for(int i=0;i<L;i++){int ip=(i+1)%L,im=(i+L-1)%L; for(int j=0;j<L;j++){int jp=(j+1)%L,jm=(j+L-1)%L; for(int k=0;k<L;k++){int kp=(k+1)%L,km=(k+L-1)%L;
  int S=x[ip*L*L+j*L+k]+x[im*L*L+j*L+k]+x[i*L*L+jp*L+k]+x[i*L*L+jm*L+k]+x[i*L*L+j*L+kp]+x[i*L*L+j*L+km];
  int c=i*L*L+j*L+k; o[c]= lin? (((S-b[c])%lin)+lin)%lin : fdiv(S+1,3)-b[c]; }}}}
static unsigned long long s=88172645463325252ULL; static unsigned rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return (unsigned)(s>>20);}
static int width(T*a,T*b,double*c,long*sum,int*far){int lo[3]={L,L,L},hi[3]={-1,-1,-1};c[0]=c[1]=c[2]=0;*sum=0;*far=0;
 for(int i=0;i<L;i++)for(int j=0;j<L;j++)for(int k=0;k<L;k++){int v=abs(a[I(i,j,k)])+abs(b[I(i,j,k)]); if(v){int p[3]={i,j,k};*sum+=v;int f=0;for(int q=0;q<3;q++){c[q]+=v*(double)p[q];if(p[q]<lo[q])lo[q]=p[q];if(p[q]>hi[q])hi[q]=p[q];int d=abs(p[q]-L/2);if(d>f)f=d;} if(f>*far)*far=f;}}
 int w=0;for(int q=0;q<3;q++){if(*sum)c[q]/=*sum;if(hi[q]-lo[q]+1>w)w=hi[q]-lo[q]+1;}return w;}
int main(){int M=L/2;int am[2]={1,3};for(int q=0;q<2;q++)for(int r=0;r<3;r++){memset(H,0,sizeof H);for(int l=0;l<2;l++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)H[l][I(M+i,M+j,M+k)]=(int)(rnd()%(2*am[q]+1))-am[q];
 printf("A=%d seed %d:",am[q],r);for(int t=2;t<=100;t++){step(H[(t-2)%3],H[(t-1)%3],H[3],0);memcpy(H[t%3],H[3],sizeof H[0]);if(t%20==0){double c[3];long s0;int f;int w=width(H[t%3],H[(t-1)%3],c,&s0,&f);printf(" t%d w%d s%ld",t,w,s0);}}printf("\n");}}
