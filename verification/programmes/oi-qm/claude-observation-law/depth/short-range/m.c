#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define LM 256
static int L,r,K,V=0,DG=0;static unsigned char a[LM*LM],b[LM*LM],N[16],v[LM*LM];static const int DX[4]={1,-1,0,0},DY[4]={0,0,1,-1};
static unsigned long long s;static double U(){s^=s<<13;s^=s>>7;s^=s<<17;return (s>>11)*(1.0/9007199254740992.0);}
#define I(x,y) ((((x)&(L-1))*LM)+((y)&(L-1)))
static int hpp(int c){return c==3?12:c==12?3:c;}
static int st[LM*LM][2];
static void local(){memcpy(b,a,sizeof a);memset(v,0,sizeof v);for(int x=0;x<L;x++)for(int y=0;y<L;y++)if(a[I(x,y)]&&!v[I(x,y)]){int c=0,h=0;st[c][0]=x;st[c++][1]=y;v[I(x,y)]=1;
  while(h<c){int X=st[h][0],Y=st[h++][1];for(int d=0;d<4;d++)for(int q=1;q<=r;q++){int P=X+q*DX[d],Q=Y+q*DY[d];if(a[I(P,Q)]&&!v[I(P,Q)]){v[I(P,Q)]=1;st[c][0]=P;st[c++][1]=Q;}}}
  int ok=c>1&&c<=K;if(ok){int x0=1<<30,x1=-x0,y0=x0,y1=-x0;for(int i=0;i<c;i++){if(st[i][0]<x0)x0=st[i][0];if(st[i][0]>x1)x1=st[i][0];if(st[i][1]<y0)y0=st[i][1];if(st[i][1]>y1)y1=st[i][1];}
   for(int i=0;i<c&&ok;i++){int f=0;for(int j=0;j<c;j++)if(st[j][0]==x0+x1-st[i][0]&&st[j][1]==y0+y1-st[i][1])f=N[a[I(st[j][0],st[j][1])]]==N[a[I(st[i][0],st[i][1])]];ok=f;}
   if(ok)for(int i=0;i<c;i++)b[I(x0+x1-st[i][0],y0+y1-st[i][1])]=a[I(st[i][0],st[i][1])];}
  if(!ok)for(int i=0;i<c;i++)b[I(st[i][0],st[i][1])]=(V&&c>1&&c<=K)?a[I(st[i][0],st[i][1])]:hpp(a[I(st[i][0],st[i][1])]);}memcpy(a,b,sizeof a);}
static void drift(int g){memset(b,0,sizeof b);for(int x=0;x<L;x++)for(int y=0;y<L;y++){int c=a[I(x,y)];if(c)for(int d=0;d<4;d++)if(c>>d&1)b[I(x+g*DX[d],y+g*DY[d])]|=1<<d;}memcpy(a,b,sizeof a);}
static void sums(long*o){o[0]=o[1]=o[2]=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++){int c=a[I(x,y)];o[0]+=N[c];o[1]+=(c&1)-(c>>1&1);o[2]+=(c>>2&1)-(c>>3&1);}}
static int R(int c,int k){while(k--){int e=0;if(c&1)e|=4;if(c&4)e|=2;if(c&2)e|=8;if(c&8)e|=1;c=e;}return c;}
static void body(int x,int y,int k){int B1[3]={1,3,1},B2[3]={1,0,3};int*B=r==1?B1:B2;for(int i=-3;i<=5;i++)for(int j=-3;j<=3;j++){int X=i,Y=j;for(int q=0;q<k;q++){int t=X;X=-Y;Y=t;}a[I(x+X,y+Y)]=(j==0&&i>=0&&i<3)?R(B[i],k):0;}}
static int is(int x,int y,int k){int B1[3]={1,3,1},B2[3]={1,0,3};int*B=r==1?B1:B2;for(int i=0;i<3;i++){int X=i,Y=0;for(int q=0;q<k;q++){int t=X;X=-Y;Y=t;}if(a[I(x+X,y+Y)]!=R(B[i],k))return 0;}return 1;}
static void gas(double f,double A,int seed){s=88172645463325252ULL^(seed*0x9E3779B97F4A7C15ULL);for(int i=0;i<20;i++)U();for(int x=0;x<L;x++)for(int y=0;y<L;y++){int c=0;double p=f*(1+A*(cos(2*M_PI*(DG?x+y:x)/64)+cos(2*M_PI*(DG?x-y:y)/256)));for(int d=0;d<4;d++)c|=(U()<p)<<d;a[I(x,y)]=c;}}
int main(int ac,char**w){for(int i=0;i<16;i++)N[i]=__builtin_popcount(i);if(getenv("V"))V=1;if(getenv("DIAG"))DG=1;char m=w[1][0];L=atoi(w[2]);r=atoi(w[3]);K=atoi(w[4]);double f=atof(w[5]);int T=atoi(w[6]),ns=atoi(w[7]);int per=r==1?2:3;int kk=atoi(w[4]);
 if(m=='b'){for(int k=0;k<4;k++){memset(a,0,sizeof a);body(20,20,k);int t=0,ok=1;for(;t<T&&ok;){for(int q=0;q<per;q++){local();drift(1);}t+=per;int X=t/per,Y=0;for(int q=0;q<k;q++){int z=X;X=-Y;Y=z;}ok=is(20+X,20+Y,k);}printf("body r %d K %d turned %d: followed %d ticks, exact %d\n",r,kk,k,t,ok);}
  gas(.1,0,1);static unsigned char A[LM*LM];memcpy(A,a,sizeof a);long o[3],p[3];sums(o);for(int t=0;t<200;t++){local();drift(1);}sums(p);int mv=memcmp(A,a,sizeof a)!=0;for(int t=0;t<200;t++){drift(-1);local();}printf("gas control: E,P %ld %ld %ld -> %ld %ld %ld; changed %d; reversed exactly %d\n",o[0],o[1],o[2],p[0],p[1],p[2],mv,!memcmp(A,a,sizeof a));}
 if(m=='l'){long h=0;int mx=0;int *lf=calloc(ns,4);for(int q=0;q<ns;q++){gas(f,0,q+1);body(20,20,0);int t=0;while(t<T){for(int z=0;z<per;z++){local();drift(1);}t+=per;if(!is(20+t/per,20,0)){t-=per;break;}}lf[q]=t;h+=t;if(t>mx)mx=t;}printf("life in gas f %.3f r %d K %d: mean %.1f max %d (of %d trials, limit %d)\n",f,r,kk,(double)h/ns,mx,ns,T);}
 if(m=='s'){double A=atof(w[8]);static double S[2][2000];for(int q=0;q<ns;q++){gas(f,A,q+1);for(int t=0;t<T;t++){for(int x=0;x<L;x++)for(int y=0;y<L;y++){int c=N[a[I(x,y)]];if(c){S[0][t]+=c*cos(2*M_PI*(DG?x+y:x)/64);S[1][t]+=c*cos(2*M_PI*(DG?x-y:y)/256);}}local();drift(1);}}for(int t=0;t<T;t++)printf("%d %g %g\n",t,S[0][t]*2/L/L/f/4/A/ns,S[1][t]*2/L/L/f/4/A/ns);}
}
