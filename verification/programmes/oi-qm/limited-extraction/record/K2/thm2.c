#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <math.h>
// 3 cells mod 4: 0 carrier, 1,2 supplies. points = fine settings: xf0,pf0,pf1,pf2 (16). known fine x of supplies =0 or 1 included through start list
typedef unsigned char u8; typedef struct{u8 x[3][16],p[3][16];}S;
static void con(S*s,int y,int a,int b,int kind){ // kind0 x_y+=x_a; 1 += x_a^2 ; 2 += x_a x_b
 for(int i=0;i<16;i++){int xa=s->x[a][i],py=s->p[y][i];
  if(kind==0){s->x[y][i]=(s->x[y][i]+xa)&3;s->p[a][i]=(s->p[a][i]-py)&3;}
  else if(kind==1){s->x[y][i]=(s->x[y][i]+xa*xa)&3;s->p[a][i]=(s->p[a][i]-2*xa*py)&3;}
  else{int xb=s->x[b][i];s->x[y][i]=(s->x[y][i]+xa*xb)&3;s->p[a][i]=(s->p[a][i]-xb*py)&3;s->p[b][i]=(s->p[b][i]-xa*py)&3;}}}
static void gate(S*s,int g){ if(g<3){for(int i=0;i<16;i++){u8 t=s->x[g][i];s->x[g][i]=s->p[g][i];s->p[g][i]=(4-t)&3;}return;}
 g-=3; if(g<12){int y=(g/2)/2, a=(y+1+(g/2)%2)%3; // g/2 in 0..5
  con(s,y,a,0,g%2);return;} g-=12; con(s,g,(g+1)%3,(g+2)%3,2);}
static double info(S*s,int A,int np){ // I(U;A), entropies by counting; np points used
 int code[16];double h1=0,h2=0;for(int i=0;i<np;i++){int c=0;for(int k=0;k<3;k++)if(A>>k&1)c=c*16+s->x[k][i]*4+s->p[k][i];code[i]=c*4+(i&3);}
 for(int i=0;i<np;i++){int n1=0,n2=0;for(int j=0;j<np;j++){n1+=code[j]>>2==code[i]>>2;n2+=code[j]==code[i];}h1+=log2((double)np/n1)/np;h2+=log2((double)np/n2)/np;}
 return 2+h1-h2;}
int main(int c,char**v){int L=atoi(v[1]);for(int ctl=0;ctl<2;ctl++){double best=0;long cnt=0,above=0,both=0,coarse_dep=0;
 int tot=1;for(int i=0;i<L;i++)tot*=18;
 for(int co=0;co<64;co++){S s0;for(int i=0;i<16;i++)for(int k=0;k<3;k++){int cx=co>>2*k&1,cp=co>>(2*k+1)&1;
   int fx=k==0?i&1:0,fp=k==0?i>>1&1:(ctl?0:i>>(k+1)&1);s0.x[k][i]=cx+2*fx;s0.p[k][i]=cp+2*fp;}
  int np=ctl?4:16;
  for(int w=0;w<tot;w++){S s=s0;int q=w;for(int l=0;l<L;l++){gate(&s,q%18);q/=18;}
   for(int k=0;k<3;k++)for(int i=1;i<np;i++)if((s.x[k][i]^s.x[k][0])&1||(s.p[k][i]^s.p[k][0])&1)coarse_dep++;
   for(int A=0;A<4;A++){double a=info(&s,A,np),b=info(&s,7^A,np);cnt++;if(a+b>best)best=a+b;above+=a+b>2.0001;both+=a>1.0001&&b>1.0001;}}}
 printf("%s: words %d x 64 coarse starts, splits %ld, max I_A+I_B %.4f, above 2: %ld, both>1: %ld, coarse depends on fine: %ld\n",ctl?"CONTROL p known":"half-known",tot,cnt,best,above,both,coarse_dep);}}
