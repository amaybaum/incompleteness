#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define W 160
static unsigned char a[W][W],b[W][W],s0[W][W];static double d[W][W];
static unsigned long long X=88172645463325252ULL;static double u(){X^=X<<13;X^=X>>7;X^=X<<17;return (X>>11)*(1./9007199254740992.);}
int col=1;void coll(){if(col)for(int i=0;i<W;i++)for(int j=0;j<W;j++){if(a[i][j]==5)a[i][j]=10;else if(a[i][j]==10)a[i][j]=5;}}
void mv(int s){memset(b,0,sizeof b);int dx[4]={1,0,-1,0},dy[4]={0,1,0,-1};for(int i=0;i<W;i++)for(int j=0;j<W;j++)for(int k=0;k<4;k++)if(a[i][j]>>k&1)b[(i+s*dx[k]+W)%W][(j+s*dy[k]+W)%W]|=1<<k;memcpy(a,b,sizeof a);}
int main(){int c=W/2,T=70,K=400;for(col=1;col>=0;col--){memset(d,0,sizeof d);int bad=0;long n0=0;for(int r=0;r<K;r++){for(int i=0;i<W;i++)for(int j=0;j<W;j++){double r2=(i-c)*(i-c)+(j-c)*(j-c),p=.3+.4*exp(-r2/50.);a[i][j]=0;for(int k=0;k<4;k++)if(u()<p)a[i][j]|=1<<k;n0+=__builtin_popcount(a[i][j]);}
  memcpy(s0,a,sizeof a);for(int t=0;t<T;t++){coll();mv(1);}for(int i=0;i<W;i++)for(int j=0;j<W;j++)d[i][j]+=__builtin_popcount(a[i][j])-1.2;if(r<5){for(int t=0;t<T;t++){mv(-1);coll();}bad+=memcmp(s0,a,sizeof a)!=0;}}
  double A[110]={0},D[110]={0};int na[110]={0},nd[110]={0};for(int i=0;i<W;i++)for(int j=0;j<W;j++){double x=abs(i-c),y=abs(j-c),r=hypot(x,y),th=atan2(y,x)*180/M_PI;int R=(int)(r/3);if(R>=30||r<1)continue;if(th<12||th>78){A[R]+=d[i][j]/K;na[R]++;}if(fabs(th-45)<12){D[R]+=d[i][j]/K;nd[R]++;}}
  printf("lattice gas collisions %d: run back wrong %d; excess per cell by radius 30..78 (rings of 3):\n axis",col,bad);for(int R=10;R<26;R++)printf(" %.3f",A[R]/na[R]);printf("\n diag");for(int R=10;R<26;R++)printf(" %.3f",D[R]/nd[R]);printf("\n");}}
