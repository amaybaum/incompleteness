// own version of law 3: args: permseed runseed LX LY LZ T height gamma out
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#define S (1<<18)
static uint64_t r0;static double U(){r0^=r0<<13;r0^=r0>>7;r0^=r0<<17;return (r0>>11)*0x1p-53;}
static int key[S],ord[S];static uint32_t tab[S];static int8_t en[S],px[3][S];
static int cmp(const void*a,const void*b){int x=key[*(int*)a],y=key[*(int*)b];return x<y?-1:x>y?1:*(int*)a-*(int*)b;}
int main(int ac,char**a){int C[18][3],n=0;for(int m=1;m<3;m++)for(int x=-1;x<2;x++)for(int y=-1;y<2;y++)for(int z=-1;z<2;z++)if(x*x+y*y+z*z==m){C[n][0]=x;C[n][1]=y;C[n][2]=z;n++;}
 int LX=atoi(a[3]),LY=atoi(a[4]),LZ=atoi(a[5]),T=atoi(a[6]),V=LX*LY*LZ;double h=atof(a[7]),gm=atof(a[8]);FILE*f=fopen(a[9],"wb");
 for(int i=0;i<S;i++){for(int b=0;b<18;b++)if(i>>b&1){en[i]+=b<6?1:2;for(int d=0;d<3;d++)px[d][i]+=C[b][d];}key[i]=((en[i]*64+px[0][i]+32)*64+px[1][i]+32)*64+px[2][i]+32;ord[i]=i;}
 qsort(ord,S,4,cmp);r0=88172645463325252ULL^(atoi(a[1])*7919ULL<<20);for(int i=0;i<50;i++)U();
 for(int i=0;i<S;){int j=i;while(j<S&&key[ord[j]]==key[ord[i]])j++;int m=j-i;int*p=malloc(4*m);for(int q=0;q<m;q++)p[q]=ord[i+q];for(int q=m-1;q>0;q--){int w=U()*(q+1);int t=p[q];p[q]=p[w];p[w]=t;}for(int q=0;q<m;q++)tab[ord[i+q]]=p[q];free(p);i=j;}
 r0=88172645463325252ULL^(atoi(a[2])*104729ULL<<16);for(int i=0;i<50;i++)U();
 uint32_t*s=malloc(4*V),*q=malloc(4*V),*s0=malloc(4*V);
#define ID(x,y,z) (((x)*LY+(y))*LZ+(z))
 for(int x=0;x<LX;x++)for(int y=0;y<LY;y++)for(int z=0;z<LZ;z++){double w=h*(cos(2*M_PI*x/LX)+cos(4*M_PI*x/LX)+(LY==LX?cos(2*M_PI*y/LY)+cos(4*M_PI*y/LY):0));uint32_t u=0;double A=.3*(1+w),o=A/(1-A);
  for(int b=0;b<18;b++){double g=(b<6?o:o*o)*exp(gm*(x&1?-1:1)*C[b][0]);if(U()<g/(1+g))u|=1u<<b;}s[ID(x,y,z)]=u;}
 memcpy(s0,s,4*V);
 for(int t=0;t<=T;t++){long E=0,P[3]={0},Q[3]={0},QE=0;double o[16]={0};static double hx[2][512],hy[2][512];memset(hx,0,sizeof hx);memset(hy,0,sizeof hy);
  for(int x=0;x<LX;x++)for(int y=0;y<LY;y++)for(int z=0;z<LZ;z++){int u=s[ID(x,y,z)];E+=en[u];int c[3]={x,y,z};for(int d=0;d<3;d++){P[d]+=px[d][u];Q[d]+=((c[d]+t)&1?-1:1)*px[d][u];}QE+=((x+t)&1?-1:1)*en[u];hx[0][x]+=en[u];hx[1][x]+=px[0][u];hy[0][y]+=en[u];hy[1][y]+=px[1][u];}
  for(int m=1;m<3;m++)for(int c=0;c<2;c++){for(int x=0;x<LX;x++){o[(m-1)*4+2*c]+=hx[c][x]*cos(2*M_PI*m*x/LX);o[(m-1)*4+2*c+1]-=hx[c][x]*sin(2*M_PI*m*x/LX);}for(int y=0;y<LY;y++){o[8+(m-1)*4+2*c]+=hy[c][y]*cos(2*M_PI*m*y/LY);o[8+(m-1)*4+2*c+1]-=hy[c][y]*sin(2*M_PI*m*y/LY);}}
  fwrite(o,8,16,f);if(t==0||t==1||t==7||t==T)printf("t=%d E=%ld P=%ld %ld %ld  staggered P: %ld %ld %ld  staggered E: %ld\n",t,E,P[0],P[1],P[2],Q[0],Q[1],Q[2],QE);
  if(t<T){for(int i=0;i<V;i++)q[i]=tab[s[i]];memset(s,0,4*V);for(int x=0;x<LX;x++)for(int y=0;y<LY;y++){for(int b=0;b<18;b++){int X=(x-C[b][0]+LX)%LX,Y=(y-C[b][1]+LY)%LY;uint32_t*d=s+ID(x,y,0),*e=q+ID(X,Y,0);for(int z=0;z<LZ;z++)d[z]|=e[(z-C[b][2]+LZ)%LZ]&(1u<<b);}}}}
 return 0;}
