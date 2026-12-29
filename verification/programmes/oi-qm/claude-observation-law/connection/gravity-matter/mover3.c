#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#define L 64
static int A[2][L][L][4]; 
static int dx[4]={1,-1,0,0},dy[4]={0,0,1,-1};
int main(int c,char**v){int KM=atoi(v[1]),NV=atoi(v[2]),T=48,R=5;long tot=0,comp=0,par=0,mov=0,badJ=0,still=0;
 int slot[36];static const int V[4]={1,-1,2,-2};
 for(int k=(NV==4?2:2);k<=KM;k++)for(long m=(1L<<k)-1;m<(1L<<36);){long mm=m,cc=m&-m,rr=m+cc;m=(((rr^m)>>2)/cc)|rr;int n=0;for(int i=0;i<36;i++)if(mm>>i&1)slot[n++]=i;
  int o=0,an=0;for(int i=0;i<k;i++){o|=1<<(slot[i]&3);}an=__builtin_popcount(o)==1;
  int NS=1;for(int i=0;i<k;i++)NS*=NV;for(int s=0;s<NS;s++){ int s0=s%NV;if(s0&1)continue;
   static int px[2][4096],py[2][4096];int np[2]={0,0};tot++;
   int cur=0,S0=0,Jx=0,Jy=0;
   static int cells[4096][2];int nc=0;
   int (*a)[L][4]=A[0];
   int ss=s;for(int i=0;i<k;i++,ss/=NV){int q=slot[i],w=V[ss%NV];int x=30+(q>>2)%3,y=30+(q>>2)/3,d=q&3;if(!(a[x][y][0]|a[x][y][1]|a[x][y][2]|a[x][y][3])){px[0][np[0]]=x;py[0][np[0]++]=y;}a[x][y][d]=w;S0+=w;Jx+=w*dx[d];Jy+=w*dy[d];}
   int ok=1,bx0=0,by0=0;double cx0=0,cy0=0;int hx[64],hy[64];
   for(int t=0;t<=T&&ok;t++){int (*u)[L][4]=A[cur],(*w)[L][4]=A[!cur];int x0=99,x1=-1,y0=99,y1=-1;
     for(int i=0;i<np[cur];i++){int x=px[cur][i],y=py[cur][i];if(x<x0)x0=x;if(x>x1)x1=x;if(y<y0)y0=y;if(y>y1)y1=y;}
     if(x1-x0>=R+2||y1-y0>=R+2){ok=0;}
     if(x0<3||x1>L-4||y0<3||y1>L-4){break;}
     hx[t]=x0+x1;hy[t]=y0+y1;
     if(t==T||!ok)break;
     np[!cur]=0;
     for(int i=0;i<np[cur];i++){int x=px[cur][i],y=py[cur][i];int *p=u[x][y];int S=p[0]+p[1]+p[2]+p[3],b[4];
       if(S%2==0){b[0]=S/2-p[1];b[1]=S/2-p[0];b[2]=S/2-p[3];b[3]=S/2-p[2];}else memcpy(b,p,16);
       p[0]=p[1]=p[2]=p[3]=0;
       for(int d=0;d<4;d++)if(b[d]){int X=x+dx[d],Y=y+dy[d];int*z=w[X][Y];if(!(z[0]|z[1]|z[2]|z[3])){px[!cur][np[!cur]]=X;py[!cur][np[!cur]++]=Y;}z[d]=b[d];}}
     cur=!cur;}
   for(int h=0;h<2;h++)for(int i=0;i<np[h];i++)memset(A[h][px[h][i]][py[h][i]],0,16);
   if(ok){comp++;
     if(an)par++; else {int late=hx[24]-hx[0],l2=hy[24]-hy[0]; if(abs(late)>4||abs(l2)>4)mov++; else {still++; if(S0||Jx||Jy)badJ++;}
       if((abs(late)>4||abs(l2)>4)&&mov<=5)printf("mover mask %lx sign %x k %d shift2 %d %d\n",mm,s,k,late,l2);}}
  }}
 printf("K<=%d seeds(up to sign) %ld compact %ld parallel %ld moving-nonparallel %ld still %ld still with S or J nonzero %ld\n",KM,tot,comp,par,mov,still,badJ);}
