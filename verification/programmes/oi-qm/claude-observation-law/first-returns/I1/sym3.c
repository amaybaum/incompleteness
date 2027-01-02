#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define G 72
static int g[3][G][G][G];
static unsigned long long s=88172645463325252ULL; static unsigned rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return (unsigned)(s>>20);}
int main(int c,char**v){int mode=atoi(v[1]);long N=atol(v[2]);int T=atoi(v[3]);int A=atoi(v[4]);int lim=atoi(v[5]);int M=G/2; int rep[27],no=0,orb[27];
 for(int i=0;i<27;i++){int a[3]={i/9,i/3%3,i%3};for(int x=0;x<3;x++)for(int y=x+1;y<3;y++)if(a[x]>a[y]){int t=a[x];a[x]=a[y];a[y]=t;}int r=a[0]*9+a[1]*3+a[2];int f=-1;for(int k=0;k<no;k++)if(rep[k]==r)f=k;if(f<0){rep[no]=r;f=no++;}orb[i]=f;}
 long big=0;int hist[80]={0};
 for(long q=1;q<N;q++){int val[10];if(mode==0){long z=q;for(int k=0;k<10;k++){val[k]=z%(2*A+1)-A;z/=2*A+1;}}else for(int k=0;k<10;k++)val[k]=(int)(rnd()%(2*A+1))-A;
  int lo[3]={M,M,M},hi[3]={M+2,M+2,M+2};int any=0;
  for(int i=0;i<27;i++){int a=i/9,b=i/3%3,d=i%3;g[(a+b+d)%2][M+a][M+b][M+d]=val[orb[i]];if(val[orb[i]])any=1;} if(!any)continue;
  int t,w=3;for(t=2;t<=T;t++){int b=(t-2)%3,x=(t-1)%3,o=t%3;int nl[3]={lo[0],lo[1],lo[2]},nh[3]={hi[0],hi[1],hi[2]};
   for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)for(int k=lo[2]-1;k<=hi[2]+1;k++){int S=g[x][i+1][j][k]+g[x][i-1][j][k]+g[x][i][j+1][k]+g[x][i][j-1][k]+g[x][i][j][k+1]+g[x][i][j][k-1];int y=S%3==0?S/3-g[b][i][j][k]:g[b][i][j][k];g[o][i][j][k]=y;
    if(y){if(i<nl[0])nl[0]=i;if(j<nl[1])nl[1]=j;if(k<nl[2])nl[2]=k;if(i>nh[0])nh[0]=i;if(j>nh[1])nh[1]=j;if(k>nh[2])nh[2]=k;}}
   w=0;for(int p=0;p<3;p++){lo[p]=nl[p];hi[p]=nh[p];if(hi[p]-lo[p]+1>w)w=hi[p]-lo[p]+1;}
   if(w>=lim)break;}
  hist[w]++; if(w>=lim){big++;if(big<=12){printf("BIG q=%ld t=%d hull %d..%d %d..%d %d..%d vals",q,t,lo[0]-M,hi[0]-M,lo[1]-M,hi[1]-M,lo[2]-M,hi[2]-M);for(int k=0;k<10;k++)printf(" %d",val[k]);int nz=0;for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++)if(g[t%3][i][j][k])nz++;printf(" nz %d\n",nz);}}
  for(int a=0;a<3;a++)for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)memset(&g[a][i][j][lo[2]-1],0,(hi[2]-lo[2]+3)*sizeof(int));
 }
 printf("orbits %d seeds %ld mode %d A %d T %d: hull>=%d in %ld; hull histogram:",no,N,mode,A,T,lim,big);for(int i=0;i<80;i++)if(hist[i])printf(" %d:%d",i,hist[i]);printf("\n");}
