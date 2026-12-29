#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define G 64
static int g[2][G][G][G]; /* sublattice A,B hold their latest values; update alternately: exact one-class form */
static unsigned long long s=88172645463325252ULL; static unsigned rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return (unsigned)(s>>20);}
static long E(int*lo,int*hi){long e=0;for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)for(int k=lo[2]-1;k<=hi[2]+1;k++){int a=g[0][i][j][k];int n[4]={g[1][i][j][k],g[1][i-1][j][k],g[1][i][j-1][k],g[1][i][j][k-1]};for(int q=0;q<4;q++)e+=(a-n[q])*(a-n[q]);}return e;}
int main(int c,char**v){long N=atol(v[1]);int T=atoi(v[2]);int A=atoi(v[3]);int lim=atoi(v[4]);int M=G/2;long big=0,bad=0,trav=0;int hist[80]={0};
 for(long q=0;q<N;q++){int sd[16];for(int i=0;i<16;i++){sd[i]=(int)(rnd()%(2*A+1))-A;g[i/8][M+(i>>2&1)][M+(i>>1&1)][M+(i&1)]=sd[i];}
  int lo[3]={M,M,M},hi[3]={M+1,M+1,M+1},w=2,t;long e0=E(lo,hi);
  for(t=0;t<T;t++){int a=t&1; /* update sublattice a from the other */ int nl[3]={lo[0],lo[1],lo[2]},nh[3]={hi[0],hi[1],hi[2]};
   for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)for(int k=lo[2]-1;k<=hi[2]+1;k++){int S=a==0?g[1][i][j][k]+g[1][i-1][j][k]+g[1][i][j-1][k]+g[1][i][j][k-1]:g[0][i][j][k]+g[0][i+1][j][k]+g[0][i][j+1][k]+g[0][i][j][k+1];
    if(!(S&1)){int y=S/2-g[a][i][j][k];g[a][i][j][k]=y;if(y){if(i<nl[0])nl[0]=i;if(j<nl[1])nl[1]=j;if(k<nl[2])nl[2]=k;if(i>nh[0])nh[0]=i;if(j>nh[1])nh[1]=j;if(k>nh[2])nh[2]=k;}}}
   w=0;for(int p=0;p<3;p++){lo[p]=nl[p];hi[p]=nh[p];if(hi[p]-lo[p]+1>w)w=hi[p]-lo[p]+1;} if(w>=lim)break;}
  if(E(lo,hi)!=e0)bad++; hist[w]++;
  if(w>=lim){int nz=0;for(int a=0;a<2;a++)for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++)if(g[a][i][j][k])nz++;big++;if(nz<=30){trav++;if(trav<=6){printf("TRAV t=%d E=%ld/2 nz=%d hull %d..%d %d..%d %d..%d seed",t,e0,nz,lo[0]-M,hi[0]-M,lo[1]-M,hi[1]-M,lo[2]-M,hi[2]-M);for(int i=0;i<16;i++)printf(" %d",sd[i]);printf("\n");}}}
  for(int a=0;a<2;a++)for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)memset(&g[a][i][j][lo[2]-1],0,(hi[2]-lo[2]+3)*sizeof(int));
 }
 printf("diamond seeds %ld A %d T %d energy violations %ld hull>=%d %ld travellers %ld hist:",N,A,T,bad,lim,big,trav);for(int i=0;i<80;i++)if(hist[i])printf(" %d:%d",i,hist[i]);printf("\n");}
