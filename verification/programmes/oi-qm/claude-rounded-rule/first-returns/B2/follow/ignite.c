#define NOMAIN
#include "../hit.c"
static unsigned long long rs=88172645463325252ULL;static unsigned R(int n){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return (unsigned)((rs>>20)%n);}
static int C=L/2;
static int cnt(int cap){int c=0;for(int i=lo[0];i<=hi[0]&&c<=cap;i++)for(int j=lo[1];j<=hi[1]&&c<=cap;j++)for(int k=lo[2];k<=hi[2];k++)c+=(a[I(i,j,k)]!=0)+(b[I(i,j,k)]!=0);return c;}
static int hot(int*w){for(int t=0;t<60;t++){step();shrink();if((t&3)==3&&cnt(150)>150)return 1;}*w=0;for(int q=0;q<3;q++)if(hi[q]-lo[q]+1>*w)*w=hi[q]-lo[q]+1;int d=0;for(int q=0;q<3;q++){if(C-lo[q]>d)d=C-lo[q];if(hi[q]-C>d)d=hi[q]-C;}*w=d;return 0;}
int main(){int w;hi[0]=hi[1]=hi[2]=L-4;lo[0]=lo[1]=lo[2]=3;clr();
 for(int v=1;v<=8;v++){clr();put(1,C,C,C,v);int h=hot(&w);printf("lone cell v=%d: %s reach %d\n",v,h?"hot":"cold",w);}
 /* all pairs of +-1, own colour, second cell within distance 3, both slices */
 int n=0,h=0,mvv=0;for(int t=0;t<2;t++)for(int i=-3;i<=3;i++)for(int j=-3;j<=3;j++)for(int k=-3;k<=3;k++)for(int s=-1;s<=1;s+=2){if((i+j+k+t)&1)continue;if(!t&&!i&&!j&&!k)continue;clr();put(0,C,C,C,1);put(t,C+i,C+j,C+k,s);n++;if(hot(&w))h++;else if(w>5)mvv++;}
 printf("pairs of +-1: %d, hot %d, cold with something travelling %d\n",n,h,mvv);
 for(int A=1;A<=2;A++)for(int m=1;m<=10;m++){int N1=1500,h=0,tr=0;for(int r=0;r<N1;r++){clr();static int u[2][3][3][3];memset(u,0,sizeof u);int g=0;while(g<m){int t=R(2),i=R(3),j=R(3),k=R(3);if((i+j+k+t)&1||u[t][i][j][k])continue;int v=1+R(A);if(R(2))v=-v;u[t][i][j][k]=1;put(t,C-1+i,C-1+j,C-1+k,v);g++;}if(hot(&w))h++;else if(w>5)tr++;}
  printf("A=%d cells %d: hot %.1f%% cold with travelling piece %.1f%% (n %d)\n",A,m,100.*h/N1,100.*tr/N1,N1);}}
