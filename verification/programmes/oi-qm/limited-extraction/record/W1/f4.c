// T5: x+ = 2x - x- + rounded pair force, plane. Force f(r) smooth, short range: unit length 1 = R cells, time step tau (well frequency ~1 units).
// f(r)= attraction/repulsion from V=(1-(r-1)^2/s^2)^2*(-eps) for |r-1|<s, plus core: V''~8eps/s^2. s=0.45, eps=0.025 -> spring ~1
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#define NM 400
typedef long long L; int n;L x[NM][2],y[NM][2];double R,tau,att=1;const double s=0.45,eps=0.025;
double V(double r){const double k=8*eps/s/s;if(r<1)return k*(1-r)*(1-r)/2-(att>0?eps:0);double z=(r-1)/s;if(z>=1)return 0;if(z<=-1)return 0;double q=1-z*z;double v=-eps*q*q;if(r<1)return v;return att*v+(1-att)*(-0);}
double fr(double r){const double k=8*eps/s/s;if(r<1)return k*(1-r);double z=(r-1)/s;if(z>=1||z<=-1)return 0;double q=1-z*z;double f=-4*eps*q*z/s; if(r>1)f*=att; return f;} // radial, + = apart ; soft core (finite height eps)
void F(L X[NM][2],L G[NM][2]){memset(G,0,sizeof(L)*2*n);double k=tau*tau*R;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){double dx=(X[i][0]-X[j][0])/R,dy=(X[i][1]-X[j][1])/R;double r2=dx*dx+dy*dy;if(r2>=1.45*1.45||r2==0)continue;double r=sqrt(r2),f=fr(r)*k/r;L a=llrint(f*dx),b=llrint(f*dy);G[i][0]+=a;G[j][0]-=a;G[i][1]+=b;G[j][1]-=b;}}
void st(){static L G[NM][2];F(y,G);for(int i=0;i<n;i++)for(int k=0;k<2;k++){L z=2*y[i][k]-x[i][k]+G[i][k];x[i][k]=y[i][k];y[i][k]=z;}}
void bk(){static L G[NM][2];F(x,G);for(int i=0;i<n;i++)for(int k=0;k<2;k++){L z=2*x[i][k]-y[i][k]+G[i][k];y[i][k]=x[i][k];x[i][k]=z;}}
double E(int lo,int hi){double e=0;for(int i=lo;i<hi;i++)for(int k=0;k<2;k++){double v=(y[i][k]-x[i][k])/R/tau;e+=v*v/2;}for(int i=lo;i<hi;i++)for(int j=i+1;j<hi;j++){double a=hypot((x[i][0]-x[j][0])/R,(x[i][1]-x[j][1])/R),b=hypot((y[i][0]-y[j][0])/R,(y[i][1]-y[j][1])/R);e+=(V(a)+V(b))/2;}return e;}
double u(){return rand()/(RAND_MAX+1.0)-0.5;}
void put(int i,double px,double py,double vx,double vy){x[i][0]=llrint(px*R);x[i][1]=llrint(py*R);y[i][0]=x[i][0]+llrint(vx*tau*R);y[i][1]=x[i][1]+llrint(vy*tau*R);}
int hexa(int i,double cx,double cy,double v){put(i++,cx,cy,v*u(),v*u());for(int k=0;k<6;k++)put(i++,cx+cos(k*M_PI/3),cy+sin(k*M_PI/3),v*u(),v*u());return i;}
int main(int c,char**v){int mode=atoi(v[1]);
 if(mode==1){printf("7-particle body, well depth eps=.025 per bond, 12 bonds; energy error in units eps; time in steps\n");
  double Rs[]={300,1000,10000,1e6},ts[]={.05,.1,.2};
  for(int a=0;a<4;a++)for(int b=0;b<3;b++){R=Rs[a];tau=ts[b];double sm=0,sq=0,s1=0;int K=4,T=20000,br=0,inv=0;L P=0;
   for(int r=0;r<K;r++){srand(r+5);n=7;hexa(0,0,0,.1);static L sx[NM][2];memcpy(sx,x,sizeof x);L p0=0,p1=0;for(int i=0;i<n;i++)p0+=y[i][0]-x[i][0];double e0=E(0,n),em=0;for(int t=0;t<T;t++){st();if(t==T/10)em=E(0,n)-e0;}double d=(E(0,n)-e0);sm+=d;sq+=d*d;s1+=em*em;for(int i=0;i<n;i++)p1+=y[i][0]-x[i][0];P|=p1!=p0;double cx=0;for(int i=0;i<n;i++)cx+=x[i][0]/R/n;for(int i=0;i<n;i++)if(fabs(x[i][0]/R-cx)>4)br=1;if(r==0){for(int t=0;t<T;t++)bk();for(int i=0;i<n;i++)inv|=x[i][0]!=sx[i][0];}}
   printf("R %.0e tau %.2f force quantum/peak force %.2f: rms error at %d steps %.4f, at %d steps %.4f, mean %.4f | noise estimate mean heating %.4f | broken %d, momentum changed %lld, backward mismatch %d\n",R,tau,1/(tau*tau*R*0.17),T/10,sqrt(s1/K)/eps,T,sqrt(sq/K)/eps,sm/K/eps,T*12*2*2*(1./12)/(R*R*tau*tau)/2/eps,br,P,inv);}}
 if(mode==2){R=1e5;tau=.1; // triangular sheet nx*ny + 7-body at gap; kick left column
  for(int cas=0;cas<6;cas++)for(int gi=0;gi<2;gi++){double gap=gi?2.0:1.5;att=1;double kv=.12; if(cas==1)kv=0; if(cas==4)kv=.02;if(cas==5)kv=.2;int body=cas!=2; if(cas==3)att=0;
   n=0;int nx=14,ny=7;for(int j=0;j<ny;j++)for(int i=0;i<nx;i++)put(n++,i+.5*(j&1),(j-3)*sqrt(3)/2,(i==0)?kv:0,0);int m=n;double X0=nx-1+.5+gap+1;if(body)hexa(n,X0,0,0),n+=7;double e0=E(0,n);double ev[4];
   printf("%s gap %.1f kick %.2f: ",(char*[]){"wave+body","no wave","no body","attraction off","weak wave","strong wave"}[cas],gap,kv);
   double hit=0;for(int t=0;t<4000;t++){st();if(body&&hit==0){double q=0;for(int i=m;i<n;i++)q+=fabs((double)(y[i][0]-x[i][0]));if(q)hit=t*tau;}
     if(t==999||t==3999){double px=0,py=0,dm=1e9,cx=0;for(int i=m;i<n;i++){px+=(y[i][0]-x[i][0])/R/tau;py+=(y[i][1]-x[i][1])/R/tau;cx+=x[i][0]/R/7;}
       int bb=0;for(int i=m;i<n;i++){for(int j=i+1;j<n;j++)bb+=hypot((double)(x[i][0]-x[j][0]),(double)(x[i][1]-x[j][1]))/R<1.4;for(int j=0;j<m;j++){double d=hypot((double)(x[i][0]-x[j][0]),(double)(x[i][1]-x[j][1]))/R;if(d<dm)dm=d;}}
       double rx=0;for(int i=0;i<m;i++)rx=fmax(rx,x[i][0]/R);
       printf(" t=%g: body P=(%.3f,%.3f) Eint/eps=%.2f bonds %d nearest sheet %.2f sheet edge %.2f;",(t+1)*tau,px,py,body?(E(m,n)-(px*px+py*py)/14)/eps:0,bb,body?dm:0,rx);}}
   printf(" first contact %.1f dE/eps %.3f\n",hit,(E(0,n)-e0)/eps);}
  att=1; // reverse: moving body on resting sheet
  for(int q=0;q<3;q++){double bv=(double[]){0,.1,.3}[q];n=0;for(int j=0;j<7;j++)for(int i=0;i<14;i++)put(n++,i+.5*(j&1),(j-3)*sqrt(3)/2,0,0);int m=n;hexa(n,17,0,0);n+=7;for(int i=m;i<n;i++)y[i][0]-=llrint(bv*tau*R);double es=E(0,m),far=0;for(int t=0;t<4000;t++){st();double k=0;for(int j=0;j<7;j++){double w=(y[14*j][0]-x[14*j][0])/R/tau;k+=w*w/2;}if(k>far)far=k;}double px=0;for(int i=m;i<n;i++)px+=(y[i][0]-x[i][0])/R/tau;printf("body v=-%.1f on sheet: sheet energy gained/eps %.2f, largest motion energy of far column/eps %.4f, body P %.3f -> %.3f\n",bv,(E(0,m)-es)/eps,far/eps,-7*bv,px);}}
 if(mode==3){R=1e5;tau=.1;for(att=1;att>=0;att--)for(int q=0;q<3;q++){double vv=(double[]){.05,.15,.4}[q];srand(3);n=0;for(int j=0;j<6;j++)for(int i=0;i<6;i++)put(n++,1.7*i+.4*u(),1.7*j+.4*u(),vv*u(),vv*u());double e0=E(0,n);printf("gas 36 att %.0f speed %.2f: largest/number of groups>=3 at time",att,vv);for(int t=0;t<20000;t++){st();if(t==0||t==999||t==4999||t==19999){int lb[NM];for(int i=0;i<n;i++)lb[i]=i;for(int ch=1;ch;){ch=0;for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(lb[j]<lb[i]&&hypot((double)(x[i][0]-x[j][0]),(double)(x[i][1]-x[j][1]))/R<1.4){lb[i]=lb[j];ch=1;}}int sz[NM]={0},mx=0,g=0;for(int i=0;i<n;i++)sz[lb[i]]++;for(int i=0;i<n;i++){if(sz[i]>mx)mx=sz[i];g+=sz[i]>=3;}printf("  %g:%d/%d",(t+1)*tau,mx,g);}}printf(" dE/eps %.3f\n",(E(0,n)-e0)/eps);}}
 if(mode==4)for(int sh=1;sh<=3;sh++){R=1e4;tau=.2;int T=20000,bo=0;double q=0,m2=0;for(int r=0;r<3;r++){srand(r+50);n=0;for(int i=-sh;i<=sh;i++)for(int j=-sh;j<=sh;j++)if(abs(i+j)<=sh)put(n++,i+.5*j,j*sqrt(3)/2,.1*u(),.1*u());bo=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)bo+=hypot((double)(x[i][0]-x[j][0]),(double)(x[i][1]-x[j][1]))/R<1.2;double e=E(0,n);for(int t=0;t<T;t++)st();e=E(0,n)-e;q+=e/3;m2+=e*e/3;}
  printf("size %d bonds %d: mean energy gain/eps %.3f rms %.3f, per bond %.4f; formula per bond %.4f\n",n,bo,q/eps,sqrt(m2)/eps,q/eps/bo,T/(6*R*R*tau*tau)/eps);}
}
