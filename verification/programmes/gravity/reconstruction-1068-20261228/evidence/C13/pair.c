#include <stdlib.h>
#define MAXD 200000
static signed char D[MAXD][6]; static int H[MAXD]; static int H2[MAXD]; static int nd=0; long failc=0; double e2sum=0; long ncell=0, steps=0;
void setd(const int*d,int n){nd=n;for(int i=0;i<n;i++){int s=0;for(int j=0;j<6;j++){D[i][j]=d[6*i+j];s+=d[6*i+j]*d[6*i+j];}H[i]=s/2;H2[i]=(s&1)?1000000:s/2;}}
/* r=1: a paired through d iff a.d = m + |d|^2/2 */
static int freeb(const int*a,int m,int lim){
  for(int i=0;i<lim;i++){int s=0;for(int j=0;j<6;j++)s+=a[j]*D[i][j]; steps++;
    if(s==m+H[i]){int b[6],same=1;for(int j=0;j<6;j++){b[j]=m-a[j]+D[i][j];if(b[j]!=a[j])same=0;}
      if(same||freeb(b,m,i))return 0;}}
  return 1;}
static void pairmap(const int*a,int m,int*b){
  for(int i=0;i<nd;i++){int s=0;for(int j=0;j<6;j++)s+=a[j]*D[i][j]; steps++;
    if(s==m+H[i]){int same=1;for(int j=0;j<6;j++){b[j]=m-a[j]+D[i][j];if(b[j]!=a[j])same=0;}
      if(same||freeb(b,m,i))return;}}
  failc++;for(int j=0;j<6;j++)b[j]=a[j];}
static void nearmap(const int*a,int m,int*b,int keep){
  for(int i=0;i<nd;i++){int s=0,q=0;for(int j=0;j<6;j++){s+=a[j]*D[i][j];q+=D[i][j];}
    if(keep&&q!=2)continue; steps++;
    if(m*q-s+H2[i]==m){for(int j=0;j<6;j++)b[j]=m-a[j]+D[i][j];return;}}
  failc++;for(int j=0;j<6;j++)b[j]=a[j];}
void cellmap(const int*a,int*b,int mode){int S=0;for(int j=0;j<6;j++)S+=a[j];
  int m=S>=0?(S+1)/3:-((-S+1)/3); int r=S-3*m;
  if(r==0||mode==1){for(int j=0;j<6;j++)b[j]=m-a[j];}
  else if(r==1){if(mode==0)pairmap(a,m,b);else nearmap(a,m,b,mode==2);}
  else{int c[6];for(int j=0;j<6;j++)c[j]=-a[j];if(mode==0)pairmap(c,-m,b);else nearmap(c,-m,b,mode==2);for(int j=0;j<6;j++)b[j]=-b[j];}
  for(int j=0;j<6;j++){double x=b[j]-(S/3.0-a[j]);e2sum+=x*x;} ncell++;}
/* links: 0:+x 1:-x 2:+y 3:-y 4:+z 5:-z ; a[cell*6+i] */
void run(int*a,int*t,int X,int Y,int Z,int T,int mode){
  for(int q=0;q<T;q++){
   for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++){int b[6];cellmap(a+6*((x*Y+y)*Z+z),b,mode);
     int nx[6]={(x+1)%X,(x+X-1)%X,x,x,x,x},ny[6]={y,y,(y+1)%Y,(y+Y-1)%Y,y,y},nz[6]={z,z,z,z,(z+1)%Z,(z+Z-1)%Z};
     for(int i=0;i<6;i++)t[6*((nx[i]*Y+ny[i])*Z+nz[i])+(i^1)]=b[i];}
   for(int i=0;i<6*X*Y*Z;i++)a[i]=t[i];}}
