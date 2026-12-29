#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define L 80
#define N (L*L*L)
typedef int T;
static T H[40][N]; /* history */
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
int main(){int M=L/2; T*A,*B;
 /* controls */
 memset(H,0,sizeof H); H[1][I(M,M,M)]=1; for(int t=2;t<12;t++)step(H[t-2],H[t-1],H[t],0);
 printf("control breather period4: %d\n",!memcmp(H[1],H[5],sizeof H[0])&&!memcmp(H[2],H[6],sizeof H[0])&&H[3][I(M,M,M)]==-1);
 memset(H,0,sizeof H);for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)for(int l=0;l<2;l++)H[l][I(M+i,M+j,M+k)]=rnd()%3;
 for(int t=2;t<20;t++)step(H[t-2],H[t-1],H[t],3); int ok=1;
 for(int i=0;i<L;i++)for(int j=0;j<L;j++)for(int k=0;k<L;k++){int t=9,P=9;int l=H[t+P][I(i,j,k)]+H[t-P][I(i,j,k)];int r=H[t][I(i+P,j,k)]+H[t][I(i-P,j,k)]+H[t][I(i,j+P,k)]+H[t][I(i,j-P,k)]+H[t][I(i,j,k+P)]+H[t][I(i,j,k-P)]; if((l-r)%3)ok=0;}
 printf("control Frobenius identity mod3 P=9: %d\n",ok);
 int amps[4]={1,2,3,6}; static T sa[N],sb[N],sc[N];
 for(int q=0;q<4;q++){int am=amps[q];int fro=0,inblock=0,mob=0,rev=0,grow=0;double mw=0,mw18=0,ms=0;int maxw=0;
  for(int r=0;r<40;r++){memset(H[0],0,sizeof H[0]);memset(H[1],0,sizeof H[1]);
   for(int l=0;l<2;l++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)H[l][I(M+i,M+j,M+k)]=(int)(rnd()%(2*am+1))-am;
   for(int t=2;t<=36;t++)step(H[t-2],H[t-1],H[t],0);
   double c0[3],c1[3],c2[3];long s0,s1,s2;int f;width(H[0],H[1],c0,&s0,&f);int w1=width(H[17],H[18],c1,&s1,&f);int w2=width(H[35],H[36],c2,&s2,&f);
   int fz=1;for(int t=33;t<=36;t++)if(memcmp(H[t],H[t-4],sizeof H[0]))fz=0;
   memcpy(sa,H[36],sizeof sa);memcpy(sb,H[35],sizeof sb);for(int t=34;t>=0;t--){step(sa,sb,sc,0);memcpy(sa,sb,sizeof sa);memcpy(sb,sc,sizeof sb);}
   if(!memcmp(sb,H[0],sizeof sb)&&!memcmp(sa,H[1],sizeof sa))rev++;
   double d=0;for(int z=0;z<3;z++){double e=c2[z]-c1[z];if(e<0)e=-e;if(e>d)d=e;}
   if(fz){fro++;if(w2<=4)inblock++;} if(!fz&&w2<=w1&&d>=2)mob++; if(w2>w1)grow++; mw+=w2/40.;mw18+=w1/40.;ms+=s2/40.;if(w2>maxw)maxw=w2;}
  printf("A=%d frozen %d (width<=4: %d) growing %d mobile-candidates %d reversed-ok %d meanwidth18 %.1f meanwidth36 %.1f max %d mean|u| %.1f\n",am,fro,inblock,grow,mob,rev,mw18,mw,maxw,ms);}
 for(int D=5;D<=8;D+=3)for(int v=5;v<=20;v+=5){memset(H[0],0,sizeof H[0]);memset(H[1],0,sizeof H[1]);H[1][I(M,M,M)]=1;H[1][I(M+D,M,M)]=v;for(int t=2;t<=36;t++)step(H[t-2],H[t-1],H[t],0);
  printf("hit D=%d v=%d: site t33..36 =",D,v);for(int t=33;t<=36;t++)printf(" %d",H[t][I(M,M,M)]);printf(" (unperturbed 1 0 -1 0); nonzero neighbours:");int c=0;for(int i=-1;i<2;i++)for(int j=-1;j<2;j++)for(int k=-1;k<2;k++)if((i||j||k)&&H[36][I(M+i,M+j,M+k)])c++;printf(" %d\n",c);}
}
