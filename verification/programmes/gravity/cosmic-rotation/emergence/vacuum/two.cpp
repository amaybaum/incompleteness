// two L q w T A nx ny nz seed every zero_velocity : prints single-run amplitude, signed two-run amplitude, exact
#include "core.h"
int main(int c,char**v){int L=atoi(v[1]),q=atoi(v[2]),w=atoi(v[3]),T=atoi(v[4]);double A=atof(v[5]);int n[3]={atoi(v[6]),atoi(v[7]),atoi(v[8])};s=atoll(v[9]);int ev=atoi(v[10]);
 Run P,Q;P.init(L,q);Q.init(L,q);int N=P.N;vector<double>C(N);double tp=2*M_PI/L;auto md=[&](I x){return q?((x%q)+q)%q:x;};int c0=q/2;
 for(int i=0;i<N;i++){int z=i%L,y=i/L%L,x=i/L/L;C[i]=cos(tp*(n[0]*x+n[1]*y+n[2]*z));
  P.a[i]=md(c0+(I)(rnd()%w)-(w-1)/2);P.b[i]=md(c0+(I)(rnd()%w)-(w-1)/2);Q.a[i]=md(P.a[i]+(I)floor(A*C[i]+U()));Q.b[i]=md(P.b[i]+(I)floor(A*C[i]+U()));}
 double om=acos((cos(tp*n[0])+cos(tp*n[1])+cos(tp*n[2]))/3);double num=0,den=0;
 for(int t=1;t<=T;t++){double d=0,sg=0;long dam=0,big=0;for(int i=0;i<N;i++){I e=Q.b[i]-P.b[i];if(q){e=md(e);if(2*e>q)e-=q;}d+=e*C[i];sg+=Q.b[i]*C[i];dam+=e!=0;big+=abs(e)>5;}
   double ex=A*cos(om*(t-.5))/cos(om/2);num+=d*2/N*ex;den+=ex*ex;
   if((t-1)%ev==0)printf("%d single %.4f signed-diff %.4f exact %.4f damage %.3f big %.3f wraps/N %.4f\n",t,2*sg/N,2*d/N,ex,dam/(double)N,big/(double)N,P.wraps/(double)N);
   P.step();Q.step();}
 printf("n=%d%d%d om=%.5f fitted gain vs exact wave over 1..%d: %.4f\n",n[0],n[1],n[2],om,T,num/den);
}
