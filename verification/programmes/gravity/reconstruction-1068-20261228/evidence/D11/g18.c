#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#define V (1<<18)
static uint32_t s[V],q[V],tab[V],nx[18][V]; static int8_t e[V],p[3][V];
int main(int c,char**a){int T=atoi(a[3]),LX=atoi(a[5]),LY=V/LX==4096?64:32,LZ=LY,L=LX;FILE*f=fopen(a[1],"rb");fread(tab,4,V,f);fclose(f);f=fopen(a[2],"rb");fread(s,4,V,f);fclose(f);
 int C[18][3],n=0;for(int m=1;m<=2;m++)for(int x=-1;x<2;x++)for(int y=-1;y<2;y++)for(int z=-1;z<2;z++)if(x*x+y*y+z*z==m){C[n][0]=x;C[n][1]=y;C[n][2]=z;n++;}
 for(int i=0;i<V;i++)for(int b=0;b<18;b++)if(i>>b&1){e[i]+=b<6?1:2;for(int k=0;k<3;k++)p[k][i]+=C[b][k];}
 #define ID(X,Y,Z) ((((X)&(LX-1))*LY+((Y)&(LY-1)))*LZ+((Z)&(LZ-1)))
 for(int b=0;b<18;b++)for(int x=0;x<LX;x++)for(int y=0;y<LY;y++)for(int z=0;z<LZ;z++)nx[b][ID(x,y,z)]=ID(x-C[b][0],y-C[b][1],z-C[b][2]);
 int kA[4][3]={{1,0,0},{2,0,0},{4,0,0},{8,0,0}},kB[8][3]={{1,0,0},{0,2,0},{0,0,3},{0,0,4},{1,1,0},{0,2,2},{1,1,1},{2,2,2}};int J=LX==256?4:8;f=fopen(a[4],"wb");
 for(int t=0;t<=T;t++){static int32_t hn[8][256],hp[8][256];for(int j=0;j<8;j++)for(int i=0;i<256;i++)hn[j][i]=hp[j][i]=0;long E=0,P[3]={0,0,0},A=0;
  for(int x=0,i=0;x<LX;x++)for(int y=0;y<LY;y++)for(int z=0;z<LZ;z++,i++){int u=s[i];E+=e[u];A+=e[u&63];for(int k=0;k<3;k++)P[k]+=p[k][u];
   for(int j=0;j<J;j++){int*k=J==4?kA[j]:kB[j];int b=(k[0]*x+k[1]*y+k[2]*z)&(L-1);hn[j][b]+=e[u];hp[j][b]+=k[0]*p[0][u]+k[1]*p[1][u]+k[2]*p[2][u];}}
  double o[32];for(int j=0;j<J;j++){int*k=J==4?kA[j]:kB[j];double r[4]={0,0,0,0},m=sqrt(k[0]*k[0]+k[1]*k[1]+k[2]*k[2]);for(int i=0;i<L;i++){double C1=cos(2*M_PI*i/L),S1=-sin(2*M_PI*i/L);r[0]+=hn[j][i]*C1;r[1]+=hn[j][i]*S1;r[2]+=hp[j][i]*C1;r[3]+=hp[j][i]*S1;}o[4*j]=r[0];o[4*j+1]=r[1];o[4*j+2]=r[2]/m;o[4*j+3]=r[3]/m;}
  fwrite(o,8,4*J,f); if(t==0||t==5||t==T)printf("t %d E %ld P %ld %ld %ld E_A/E %.4f\n",t,E,P[0],P[1],P[2],(double)A/E);
  if(t<T){for(int i=0;i<V;i++)q[i]=tab[s[i]];for(int i=0;i<V;i++)s[i]=0;for(int b=0;b<18;b++)for(int i=0;i<V;i++)s[i]|=q[nx[b][i]]&(1u<<b);}}
 return 0;}
