#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#define L 256
#define V (256*32*32)
static uint16_t s[V],q[V],tab[1<<14],s0[V]; static int8_t e[1<<14],p[3][1<<14];static double H[8][2][L];
int main(int c,char**a){ int T=atoi(a[3]); FILE*f=fopen(a[1],"rb"); fread(tab,2,1<<14,f);fclose(f); f=fopen(a[2],"rb");fread(s,2,V,f);fclose(f);
 int ew[14]={1,1,1,1,1,1,2,1,1,1,1,1,1,2}; int ks[8][3]={{1,0,0},{2,0,0},{4,0,0},{8,0,0},{1,1,0},{0,2,2},{1,1,1},{2,2,2}};
 for(int i=0;i<1<<14;i++)for(int b=0;b<14;b++)if(i>>b&1){e[i]+=ew[b];int m=b%7;if(m<6)p[m/2][i]+=m%2?-1:1;}
 f=fopen(a[4],"wb"); double C[L],S[L];for(int i=0;i<L;i++){C[i]=cos(2*M_PI*i/L);S[i]=-sin(2*M_PI*i/L);}
 for(int t=0;t<=T;t++){ static int32_t hn[8][L],hp[8][L]; for(int j=0;j<4;j++)for(int i=0;i<L;i++)hn[j][i]=hp[j][i]=0; long E=0,P[3]={0,0,0};
  for(int x=0,n=0;x<256;x++)for(int y=0;y<32;y++)for(int z=0;z<32;z++,n++){int u=s[n],N=e[u],px=p[0][u],py=p[1][u],pz=p[2][u];E+=N;P[0]+=px;P[1]+=py;P[2]+=pz;
   for(int j=0;j<4;j++){int*k=ks[j];int b=(k[0]*x+k[1]*y+k[2]*z)&(L-1);hn[j][b]+=N;hp[j][b]+=k[0]*px+k[1]*py+k[2]*pz;}}
  double o[32];for(int j=0;j<4;j++){double r[4]={0,0,0,0};for(int i=0;i<L;i++){r[0]+=hn[j][i]*C[i];r[1]+=hn[j][i]*S[i];r[2]+=hp[j][i]*C[i];r[3]+=hp[j][i]*S[i];}
   double m=sqrt(ks[j][0]*ks[j][0]+ks[j][1]*ks[j][1]+ks[j][2]*ks[j][2]);o[4*j]=r[0];o[4*j+1]=r[1];o[4*j+2]=r[2]/m;o[4*j+3]=r[3]/m;} fwrite(o,8,16,f);
  if(t==0||t==T){long A=0;for(int n=0;n<V;n++)A+=e[s[n]&127];printf("t %d E %ld P %ld %ld %ld E_A %ld\n",t,E,P[0],P[1],P[2],A);}
  if(t<T){ for(int n=0;n<V;n++)q[n]=tab[s[n]];
   for(int x=0,n=0;x<256;x++)for(int y=0;y<32;y++)for(int z=0;z<32;z++,n++){
#define I(X,Y,Z) q[(((X)&255)*32+((Y)&31))*32+((Z)&31)]
    s[n]=(I(x-1,y,z)&(1|1<<7))|(I(x+1,y,z)&(2|2<<7))|(I(x,y-1,z)&(4|4<<7))|(I(x,y+1,z)&(8|8<<7))|(I(x,y,z-1)&(16|16<<7))|(I(x,y,z+1)&(32|32<<7))|(q[n]&(64|64<<7));}}
 } return 0;}
