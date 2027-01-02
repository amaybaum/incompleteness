// seed of random ±1 in a ball of radius r0 on flat; report farthest changed site from background (axis / body diag) and residue activity
#include "core.h"
int main(int c,char**v){int L=atoi(v[1]);double r0=atof(v[2]),dens=atof(v[3]);int T=atoi(v[4]);int S0=atoi(v[5]);
 for(int sd=1;sd<=S0;sd++){s=sd;Run P;P.init(L,0);int h=L/2;int k=0;
 for(int i=0;i<P.N;i++){int z=i%L-h,y=i/L%L-h,x=i/L/L-h;if(x*x+y*y+z*z<=r0*r0){auto f=[&](){return U()<dens?((rnd()&1)?1:-1):0;};P.a[i]=f();P.b[i]=f();k+=abs(P.a[i])+abs(P.b[i]);}}
 for(int t=1;t<=T;t++){P.step();}
 int ax=0,dg=0,fd=0;long act=0;double v2=0;int mx=0;for(int i=0;i<P.N;i++){int z=abs(i%L-h),y=abs(i/L%L-h),x=abs(i/L/L-h);if(P.b[i]||P.a[i]){act++;mx=max(mx,abs(P.b[i]));if(y<3&&z<3)ax=max(ax,x);if(x==y&&y==z)dg=max(dg,x);if(x==y&&z<3)fd=max(fd,x);}}
 printf("seed %d units %d T %d changed %ld axis %d face %d(=%.1f) diag %d (=%.1f) max|d| %d speeds %.3f %.3f %.3f\n",sd,k,T,act,ax,fd,fd*sqrt(2.),dg,dg*sqrt(3.),mx,ax/(double)T,fd*sqrt(2.)/T,dg*sqrt(3.)/T);}
}
