#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define L 40
#define N (L*L*L)
#define I(x,y,z) (((x)*L+(y))*L+(z))
static unsigned long long s=88172645463325252ULL; static unsigned rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return (unsigned)(s>>20);}
static int fl3(int a){return a>=0?a/3:-((2-a)/3);}
static int A[N],B[N],C[N];
static int nS2; /* cells with |S|>=2 at last step */
static int bbox(int*a,int*b,int*lo,int*hi){for(int q=0;q<3;q++){lo[q]=L;hi[q]=-1;}for(int i=0;i<L;i++)for(int j=0;j<L;j++)for(int k=0;k<L;k++)if(a[I(i,j,k)]||b[I(i,j,k)]){int p[3]={i,j,k};for(int q=0;q<3;q++){if(p[q]<lo[q])lo[q]=p[q];if(p[q]>hi[q])hi[q]=p[q];}}int w=0;for(int q=0;q<3;q++)if(hi[q]-lo[q]+1>w)w=hi[q]-lo[q]+1;return w;}
/* run n ticks from a(t-1),b(t); returns ticks done, stops when box>wmax */
static int run(int*a,int*b,int n,int wmax,int*w){int lo[3],hi[3];nS2=0;*w=bbox(a,b,lo,hi);
 for(int t=0;t<n;t++){ if(*w>wmax||*w<=0)return t;
  memset(C,0,sizeof C);
  for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)for(int k=lo[2]-1;k<=hi[2]+1;k++){int c=I(i,j,k);int S=b[c+1]+b[c-1]+b[c+L]+b[c-L]+b[c+L*L]+b[c-L*L];if(S>1||S<-1)nS2++;C[c]=fl3(S+1)-a[c];}
  memcpy(a,b,sizeof A);memcpy(b,C,sizeof A);*w=bbox(a,b,lo,hi);}
 return n;}
int main(){int M=L/2,am[4]={1,2,3,6};for(int i=0;i<16;i++)rnd();int found=0;static int a0[N],b0[N];
 for(int q=0;q<4;q++)for(int r=0;r<40;r++){memset(A,0,sizeof A);memset(B,0,sizeof B);
  for(int l=0;l<2;l++)for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)(l?B:A)[I(M+i,M+j,M+k)]=(int)(rnd()%(2*am[q]+1))-am[q];
  static int a[N],b[N];memcpy(a,A,sizeof a);memcpy(b,B,sizeof b);int w;int t=run(a,b,300,20,&w);
  if(t==300){found++;printf("survivor A=%d start %d width %d\n",am[q],r,w);memcpy(a0,A,sizeof a);memcpy(b0,B,sizeof b);}}
 printf("survivors %d\n",found);if(!found)return 1;
 for(int l=0;l<2;l++){printf("slice %d:\n",l);for(int i=0;i<2;i++){for(int j=0;j<2;j++){for(int k=0;k<2;k++)printf(" %2d",(l?b0:a0)[I(M+i,M+j,M+k)]);printf("  |");}printf("\n");}}
 static int a[N],b[N];memcpy(a,a0,sizeof a);memcpy(b,b0,sizeof b);int w;
 for(int t=1;t<=8;t++){run(a,b,1,20,&w);printf("t+%d width %d cells with |S|>=2: %d back at start: %d\n",t,w,nS2,!memcmp(a,a0,sizeof a)&&!memcmp(b,b0,sizeof b));}
 memcpy(a,a0,sizeof a);memcpy(b,b0,sizeof b);int t=run(a,b,6000,20,&w);printf("6000 ticks: done %d width %d |S|>=2 events %d, equals start %d\n",t,w,nS2,!memcmp(a,a0,sizeof a)&&!memcmp(b,b0,sizeof b));
 /* reverse */ t=run(b,a,6000,20,&w);printf("back 6000: %d\n",!memcmp(a,a0,sizeof a)&&!memcmp(b,b0,sizeof b));
 int inC=0,inS=0,ouC=0,ouS=0,cs2=0,h2[2][2]={{0}};
 for(int l=0;l<2;l++)for(int d=-1;d<=1;d+=2)for(int i=-2;i<4;i++)for(int j=-2;j<4;j++)for(int k=-2;k<4;k++){
  memcpy(a,a0,sizeof a);memcpy(b,b0,sizeof b);(l?b:a)[I(M+i,M+j,M+k)]+=d;int in=i>=0&&i<2&&j>=0&&j<2&&k>=0&&k<2;
  int t=run(a,b,200,24,&w);int ok=t==200;if(in){ok?inC++:inS++;}else{ok?ouC++:ouS++;} if(ok&&nS2)cs2++;h2[ok][nS2>0]++;}
 printf("single changes: inside block compact %d spread %d; around compact %d spread %d; compact although some |S|>=2: %d; table [compact][S2] %d %d %d %d\n",inC,inS,ouC,ouS,cs2,h2[0][0],h2[0][1],h2[1][0],h2[1][1]);
}
