// one-cell error (+1 on both slices, kind d; or on newer slice only, kind k) on a periodic background file; exact cone, q wrap optional.
// averages over ns random positions, 4 time phases; prints t Q +- , Mxx,Myy,Mzz /( (t^2+t)/3 ), cells, radius of farthest l1, rms, sumsq
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <random>
#include <cstring>
#include <algorithm>
using namespace std;static inline int R3(int m){m+=1;return m>=0?m/3:-((-m+2)/3);}
int main(int n,char**v){FILE*f=fopen(v[1],"r");int q=atoi(v[2]),T=atoi(v[3]),ns=atoi(v[4]);char kind=v[5][0];int ev=atoi(v[6]);int P;if(fscanf(f,"%d%d%d",&P,&P,&P)!=3)return 1;
 int off=q?q/2-8:0;vector<int>bg[5];for(int s=0;s<2;s++){bg[s].resize(P*P*P);for(auto&t:bg[s])if(fscanf(f,"%d",&t)!=1)return 1;else t+=off;}
 int c=8+off;auto old=bg[0],nw=bg[1];bg[0]=nw;bg[1]=old;for(auto&t:bg[1])t=2*c-t; // phases: X0=new, X1=2c-old
 bg[2]=nw;for(auto&t:bg[2])t=2*c-t;bg[3]=old;
 // check exactness
 auto id=[&](int x,int y,int z){return(((x%P+P)%P)*P+(y%P+P)%P)*P+(z%P+P)%P;};
 vector<int>S[4];for(int s=0;s<4;s++){S[s].resize(P*P*P);for(int x=0;x<P;x++)for(int y=0;y<P;y++)for(int z=0;z<P;z++){auto&b=bg[s];int i=id(x,y,z);S[s][i]=b[id(x+1,y,z)]+b[id(x-1,y,z)]+b[id(x,y+1,z)]+b[id(x,y-1,z)]+b[id(x,y,z+1)]+b[id(x,y,z-1)];if(R3(S[s][i])!=bg[(s+1)%4][i]+bg[(s+3)%4][i]){printf("NOT exact\n");return 1;}}}
 int W=2*T+3;vector<int>A(W*W*W),B(W*W*W);vector<vector<double>>a(T+1,vector<double>(10,0));mt19937 g(5);
 for(int k=0;k<ns;k++){int ox=g()%P,oy=g()%P,oz=g()%P,ph=g()%4;fill(A.begin(),A.end(),0);fill(B.begin(),B.end(),0);int*p=&A[0],*o=&B[0];auto I=[&](int x,int y,int z){return((x+T+1)*W+y+T+1)*W+z+T+1;};
  int o0=I(0,0,0);auto wr=[&](int bv,int d){return q?((bv+d)%q+q)%q-bv:d;};p[o0]=wr(bg[ph][id(ox,oy,oz)],1);if(kind=='d')o[o0]=wr(bg[(ph+3)%4][id(ox,oy,oz)],1);
  for(int t=0;t<=T;t++){if(t%ev==0){double s=0,m1=0,m2=0,m3=0,cn=0,sq=0;int rr=0;for(int x=-t;x<=t;x++)for(int y=-t+abs(x);y<=t-abs(x);y++){int l=t-abs(x)-abs(y);for(int z=-l;z<=l;z++){int d=p[I(x,y,z)];if(d){s+=d;m1+=d*x*x;m2+=d*y*y;m3+=d*z*z;cn++;sq+=d*d;rr=max(rr,abs(x)+abs(y)+abs(z));}}}
    auto&h=a[t];h[0]+=s;h[1]+=s*s;h[2]+=m1;h[3]+=m2;h[4]+=m3;h[5]+=cn;h[6]+=sq;h[7]+=rr;h[8]+=(m1+m2+m3)*(m1+m2+m3);h[9]+=cn==0||rr<3;}
   if(t==T)break;int u=t+1,s2=(ph+t)%4,s3=(ph+t+1)%4;
   for(int x=-u;x<=u;x++)for(int y=-u+abs(x);y<=u-abs(x);y++){int l=u-abs(x)-abs(y);for(int z=-l;z<=l;z++){int i=I(x,y,z);int sd=p[i+1]+p[i-1]+p[i+W]+p[i-W]+p[i+W*W]+p[i-W*W];if(sd==0&&o[i]==0)continue;int j=id(ox+x,oy+y,oz+z);int d=(sd?R3(S[s2][j]+sd)-R3(S[s2][j]):0)-o[i];o[i]=wr(bg[s3][j],d);}}
   swap(p,o);}}
 printf("# t Q err | second moments / wave value (d) or raw (k): xx yy zz err | cells l1radius D2/cell frac_small\n");
 for(int t=0;t<=T;t+=ev){auto&h=a[t];double N=ns,w=kind=='d'?max(1.,(t*t+t)/3.):1;double q0=h[0]/N,m=(h[2]+h[3]+h[4])/N;printf("%d %.3f %.3f | %.3f %.3f %.3f (%.3f) | %.0f %.1f %.2f %.2f\n",t,q0,sqrt((h[1]/N-q0*q0)/N),h[2]/N/w,h[3]/N/w,h[4]/N/w,sqrt((h[8]/N-m*m)/N)/w/3,h[5]/N,h[7]/N,h[6]/max(1.,h[5]),h[9]/N);}
}
