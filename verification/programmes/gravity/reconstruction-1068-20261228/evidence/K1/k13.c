// K1: rounded rule, own code. x' = nearest(S/3) - y ; energy E=sum x^2+y^2-x*S(y)/3
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <stdint.h>
typedef int32_t I; typedef long long LL;
static uint64_t s=88172645463325252ULL;static double U(){s^=s<<13;s^=s>>7;s^=s<<17;return (s>>11)*0x1p-53;}
static inline I r3(I S){I m=((S%3)+3)%3;return (S-m)/3+(m==2);}   // nearest
static int L,D,V;static I *a,*b,*c;static int *nb;
static void net(int l,int d){L=l;D=d;V=d==3?l*l*l:l;free(a);free(b);free(c);free(nb);a=calloc(V,4);b=calloc(V,4);c=calloc(V,4);nb=malloc(24L*V);
 for(int i=0;i<V;i++){ if(d==1){nb[6*i]=(i+1)%l;nb[6*i+1]=(i+l-1)%l;for(int j=2;j<6;j++)nb[6*i+j]=i;}
  else{int z=i%l,y=i/l%l,x=i/l/l;int q[6][3]={{x+1,y,z},{x-1,y,z},{x,y+1,z},{x,y-1,z},{x,y,z+1},{x,y,z-1}};for(int j=0;j<6;j++)nb[6*i+j]=((q[j][0]+l)%l*l+(q[j][1]+l)%l)*l+(q[j][2]+l)%l;}}}
static inline I SS(I*x,int i){int*n=nb+6*i;return x[n[0]]+x[n[1]]+x[n[2]]+x[n[3]]+x[n[4]]+x[n[5]];}
static LL R3,ID; static double r0,r1; static LL cnt[3];
static void step(int q){ID=0;for(int i=0;i<V;i++){I S=SS(a,i);I z=r3(S)-b[i];ID+=(LL)(3*(z+b[i])-S)*(z-b[i]);cnt[3*(z+b[i])-S+1]++;if(q){z=((z+q/2)%q+q)%q-q/2;}c[i]=z;}I*t=b;b=a;a=c;c=t;}
static LL E3(){LL e=0;for(int i=0;i<V;i++)e+=3LL*a[i]*a[i]+3LL*b[i]*b[i]-(LL)a[i]*SS(b,i);return e;}
static double k[3],w;static double ph(int i){return D==1?k[0]*i:k[0]*(i/L/L)+k[1]*(i/L%L)+k[2]*(i%L);}
static void amp(double t,double*re,double*im){double xr=0,xi=0,yr=0,yi=0;for(int i=0;i<V;i++){double p=ph(i),C=cos(p),Q=-sin(p);xr+=a[i]*C;xi+=a[i]*Q;yr+=b[i]*C;yi+=b[i]*Q;}
 xr*=2./V;xi*=2./V;yr*=2./V;yi*=2./V; // right mover a: x=Re a e^{i(p-wt)}, y = a e^{iw}
 double nr=yr-(xr*cos(w)+xi*sin(w)),ni=yi-(xi*cos(w)-xr*sin(w));double zr=ni/(2*sin(w)),zi=-nr/(2*sin(w));*re=zr*cos(w*t)-zi*sin(w*t);*im=zr*sin(w*t)+zi*cos(w*t);}
static void start(double A,int dither,double f){for(int i=0;i<V;i++){double p=ph(i)+f;double X=A*cos(p),Y=A*cos(p+w);a[i]=dither?floor(X+U()):(I)rint(X);b[i]=dither?floor(Y+U()):(I)rint(Y);}}
int main(){
 // 1 identity + d=1 heating, many phases
 double Am[]={10,100,1000,1000};int N[]={16,16,40,40};
 net(4096,1);k[0]=2*M_PI*63/L;w=acos((4+2*cos(k[0]))/6);
 for(int j=0;j<4;j++){double m=0,m2=0,dl=0,dl2=0,l0=0;LL bad=0;for(int n=0;n<N[j];n++){start(Am[j],j==3,2*M_PI*U());LL e=E3(),e0=e;double r,i;amp(0,&r,&i);double A0=hypot(r,i);
   for(int t=0;t<4000;t++){step(0);if(t%500==0){LL f=E3();if(n==0&&t>0){}e=f;}}
   LL e1=E3();LL id;step(0);id=ID;if(E3()-e1!=id)bad++;double g=(e1-e0)/3./V/4000;m+=g;m2+=g*g;amp(4001,&r,&i);double q=hypot(r,i)/A0-1;dl+=q;dl2+=q*q;}
  int n=N[j];m/=n;dl/=n;printf("d1 A %g dither %d rate %.4f +- %.4f  dA/A mean %.4f sd %.4f identity violations %lld\n",Am[j],j==3,m,sqrt((m2/n-m*m)/n),dl,sqrt(dl2/n-dl*dl),bad);}
 printf("residue shares %.4f %.4f %.4f\n",cnt[0]/(double)(cnt[0]+cnt[1]+cnt[2]),cnt[1]/(double)(cnt[0]+cnt[1]+cnt[2]),cnt[2]/(double)(cnt[0]+cnt[1]+cnt[2]));
 // 2 d=3 heat, energy per wave along axis & corner, response below threshold
 net(64,3);k[0]=2*M_PI*3/L;k[1]=2*M_PI*1/L;k[2]=0;w=acos((cos(k[0])+cos(k[1])+1)/3);
 for(int j=0;j<3;j++){double A=j==0?60:(j==1?0.6:0.6);start(A,j<2,.3);LL e0=E3();double r,i;amp(0,&r,&i);double r00=r,i00=i;printf("d3 A %g w %.3f Aw %.2f dither %d amp0 %.3f",A,w,A*w,j<2,hypot(r,i));
  for(int t=1;t<=600;t++){step(0);if(t==60||t==300||t==600){amp(t,&r,&i);printf(" | t %d rate %.4f amp %.3f (%.3f%+.3fi rel)",t,(E3()-e0)/3./V/t,hypot(r,i),(r*r00+i*i00)/(r00*r00+i00*i00),(i*r00-r*i00)/(r00*r00+i00*i00));}}
  printf("\n");
  if(j==0||j==1){double K0=k[0],K1=k[1],W=w; // spectrum |x_k|^2 2 sin^2 w /t averaged over shells of modes
   for(int sh=1;sh<=31;sh=sh<4?sh+1:sh*2){double tot=0;int c2=0;for(int g=0;g<3;g++)for(int h=0;h<3;h++){int n3[3]={0,0,0};n3[g]=sh;n3[(g+1)%3]=h;for(int q=0;q<3;q++)k[q]=2*M_PI*n3[q]/L;double cw=(cos(k[0])+cos(k[1])+cos(k[2]))/3;if(j==0&&((n3[0]==3&&n3[1]==1)))continue;double xr=0,xi=0;for(int i2=0;i2<V;i2++){double p=ph(i2);xr+=a[i2]*cos(p);xi+=a[i2]*sin(p);}tot+=(xr*xr+xi*xi)/V*2*(1-cw*cw)/600;c2++;}printf("  shell %d heat per wave/tick %.3f (n=%d)\n",sh,tot/c2,c2);}
   k[0]=K0;k[1]=K1;k[2]=0;w=W;}}
 // 3 ignition: one cell of height h in empty space
 for(int h=1;h<=64;h=h<4?h+1:h*2){net(64,3);a[V/2+L*L/0x7fffffff+L*32+32]=b[V/2+L*32+32]=h;LL e0=E3();int act=0;for(int t=0;t<60;t++)step(0);for(int i=0;i<V;i++)act+=(a[i]|b[i])!=0;printf("single cell h %d: E0 %.0f E60 %.0f active %d\n",h,e0/3.,E3()/3.,act);}
 // 4 random small starts: do nearly all heat?
 net(24,3);for(int R=1;R<=3;R++)for(int q=0;q<2;q++){for(int i=0;i<V;i++){a[i]=(I)(U()*(R+1));b[i]=q?a[i]:(I)(U()*(R+1));}LL e0=E3();for(int t=0;t<500;t++)step(0);printf("random 0..%d %s e0 %.3f rate %.4f\n",R,q?"at rest":"moving",e0/3./V,(E3()-e0)/3./V/500);}
 return 0;}
