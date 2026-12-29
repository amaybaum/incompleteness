#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#define L 150
#define N (L*L*L)
#define I(x,y,z) (((x)*L+(y))*L+(z))
static float b0[N],b1[N],b2[N],*a=b0,*b=b1,*o=b2;static int lo,hi;
static double E,m[3];
static void en(){E=0;m[0]=m[1]=m[2]=0;for(int i=lo;i<=hi;i++)for(int j=lo;j<=hi;j++){float*A=a+I(i,j,0),*B=b+I(i,j,0);float e=0,ez=0;for(int k=lo;k<=hi;k++){float S=A[k+1]+A[k-1]+A[k+L]+A[k-L]+A[k+L*L]+A[k-L*L];float x=B[k]*B[k]+A[k]*A[k]-B[k]*S*(1.f/3);e+=x;ez+=x*k;}E+=e;m[0]+=(double)e*i;m[1]+=(double)e*j;m[2]+=ez;}for(int q=0;q<3;q++)m[q]/=E>0?E:1;}
static double ball(double x,double y,double z,double r){double s=0;for(int i=ceil(x-r);i<=x+r;i++)for(int j=ceil(y-r);j<=y+r;j++)for(int k=ceil(z-r);k<=z+r;k++)if(i>0&&j>0&&k>0&&i<L-1&&j<L-1&&k<L-1&&(i-x)*(i-x)+(j-y)*(j-y)+(k-z)*(k-z)<=r*r){int c=I(i,j,k);float S=a[c+1]+a[c-1]+a[c+L]+a[c-L]+a[c+L*L]+a[c-L*L];s+=b[c]*b[c]+a[c]*a[c]-b[c]*S/3;}return s;}
static void step(int lin){lo--;hi++;for(int i=lo;i<=hi;i++)for(int j=lo;j<=hi;j++){float*restrict O=o+I(i,j,0);const float*A=a+I(i,j,0),*B=b+I(i,j,0);
  if(lin)for(int k=lo;k<=hi;k++)O[k]=(B[k+1]+B[k-1]+B[k+L]+B[k-L]+B[k+L*L]+B[k-L*L])*(1.f/3)-A[k];
  else for(int k=lo;k<=hi;k++)O[k]=floorf((B[k+1]+B[k-1]+B[k+L]+B[k-L]+B[k+L*L]+B[k-L*L]+1.f)*(1.f/3)+0.01f)-A[k];}
 float*h=a;a=b;b=o;o=h;}
static unsigned long long s=88172645463325252ULL; static double rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return (s>>11)/9007199254740992.0;}
int main(int ac,char**av){double pi=M_PI;double K[8][3]={{0,0,0},{pi,0,0},{pi,pi,0},{pi,pi,pi},{pi/2,0,0},{pi/2,pi/2,pi/2},{2*pi/3,0,0},{pi/3,pi/3,pi/3}};const char*kn[9]={"0","p00","pp0","ppp","h00","hhh","t00","sss","rnd"};
 int Ws[4]={3,5,7,10},As[8]={1,2,3,5,10,30,100,300};int w0=atoi(av[1]),w1=atoi(av[2]);int nr=atoi(av[3]);
 for(int iw=w0;iw<=w1;iw++)for(int sh=0;sh<2;sh++)for(int ik=0;ik<8+(sh==0);ik++){ printf("W%d %s k=%s:",Ws[iw],sh?"shell":"bump",kn[ik]);
  for(int ia=0;ia<8;ia++){double W=Ws[iw],A=As[ia];double res[2]={0,0},cx=0,drift=0;double r1=0,r2=0;
   for(int lin=0;lin<2;lin++){ if(lin&&!(ia==0||ia==6))continue; for(int rep=0;rep<(ik==8?nr:1);rep++){
    memset(b0,0,sizeof b0);memset(b1,0,sizeof b1);memset(b2,0,sizeof b2);a=b0;b=b1;o=b2;int C=L/2;double c=C+(((int)W%2)?0:0.5);double cw=(cos(K[ik%8][0])+cos(K[ik%8][1])+cos(K[ik%8][2]))/3,w=acos(cw);double vg[3];for(int q=0;q<3;q++)vg[q]=sin(w)>1e-6?sin(K[ik%8][q])/3/sin(w):0;
    int H=(int)(W/2)+2;for(int t=0;t<2;t++)for(int i=-H;i<=H;i++)for(int j=-H;j<=H;j++)for(int k=-H;k<=H;k++){double x=C+i-c-vg[0]*t,y=C+j-c-vg[1]*t,z=C+k-c-vg[2]*t,r=sqrt(x*x+y*y+z*z);double e; double R=W/2+0.5;
      if(ik==8)e=(fabs(x)<=(W-1)/2+.01&&fabs(y)<=(W-1)/2+.01&&fabs(z)<=(W-1)/2+.01)?(2*rnd()-1):0; else if(sh==0)e=r<R?pow(cos(pi*r/2/R),1.0):0; else e=fabs(r-(W-1)/2)<=0.75?1:0;
      double v=A*e*(ik==8?1:cos(K[ik][0]*i+K[ik][1]*j+K[ik][2]*k-w*t)); (t?b:a)[I(C+i,C+j,C+k)]=lin?v:floor(v+0.5);}
    lo=C-H-1;hi=C+H+1;en();double E0=E;double c0[3]={m[0],m[1],m[2]};double tau=0;int t=0;double er=1;int tm=(int)(12*W*sqrt(3));
    if(E0<=0){res[lin]=-1;continue;}
    for(t=1;t<=tm;t++){if(lo<3||hi>L-4){tau=-t/(W*sqrt(3));break;}step(lin);if(t%4==0||t==tm){en();double e=ball(m[0],m[1],m[2],W);tau=t/(W*sqrt(3));if(!lin){r1=e/E0;r2=e/E;}er=E/E0;if(e<E0/2||e<E/2)break;}}
    if(lin&&fabs(er-1)>1e-3)printf(" LINEAR-E-BAD %.4f",er);
    double d=0;for(int q=0;q<3;q++)d+=(m[q]-c0[q])*(m[q]-c0[q]);if(!lin)drift=sqrt(d);
    if(fabs(tau)>fabs(res[lin]))res[lin]=tau;cx=er;(void)cx;}}
   if(ia==0||ia==6)printf(" [A%d %.1f lin %.1f]",As[ia],res[0],res[1]);else printf(" [A%d %.1f]",As[ia],res[0]); if(fabs(res[0])>3)printf("{d%.1f Eb/E0 %.2f Eb/E %.2f}",drift,r1,r2);}
  printf("\n");fflush(stdout);}
}
