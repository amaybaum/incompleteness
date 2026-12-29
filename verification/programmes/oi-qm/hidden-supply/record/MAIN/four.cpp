// Own check of the local corner rule in four dimensions (written from BUILD/REPORT-4.md, section 3). 64 copies per word.
// args: L e a b maxsweeps seed : face noise e, sign noise a*e, spread out of the partner checks b*e per contact gap
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <random>
typedef unsigned long long W; using namespace std;
int L; vector<W> F[4][4]; vector<int> up[4],dn[4]; int V; mt19937_64 R;
template<class Fn> void noise(long n,double p,Fn f){ // each of n*64 bits with chance p
  if(p<=0)return; double lg=log1p(-p); uniform_real_distribution<double>U(0,1); double k=-1;
  for(;;){ k+=1+floor(log(1-U(R))/lg); if(k>=n*64.0)break; long i=(long)k; f(i/64,1ull<<(i%64)); } }
vector<W>& G(int m,int n){return m<n?F[m][n]:F[n][m];}
void sweep(double e,double a,double b){ vector<W> s[4]; for(int m=0;m<4;m++)for(int n=m+1;n<4;n++){
  noise(V,e,[&](long i,W w){F[m][n][i]^=w;});
  int o[2],c=0; for(int k=0;k<4;k++)if(k!=m&&k!=n)o[c++]=k;
  // partner checks used in the same step: the two cubes on this face; a p-fault after contact j flips the faces met later
  if(b>0) for(int q=0;q<2;q++){int k=o[q]; for(int j=1;j<=5;j++) noise(V,b*e,[&](long x,W w){
     pair<W*,int> z[6]={{&G(m,n)[x],0},{&G(m,k)[x],0},{&G(n,k)[x],0},{&G(m,n)[up[k][x]],0},{&G(m,k)[up[n][x]],0},{&G(n,k)[up[m][x]],0}};
     for(int i=j;i<6;i++)*z[i].first^=w;});}
  int d[2]={m,n}; for(int q=0;q<2;q++){int k=d[q]; s[k].assign(V,0); for(int r=0;r<4;r++)if(r!=k){auto&f=G(k,r); for(int x=0;x<V;x++)s[k][x]^=f[x]^f[dn[r][x]];}
    noise(V,a*e,[&](long i,W w){s[k][i]^=w;});}
  for(int x=0;x<V;x++)F[m][n][x]^=s[m][x]&s[n][x]; } }
W lost(){ vector<W> K[4][4]; for(int m=0;m<4;m++)for(int n=m+1;n<4;n++)K[m][n]=F[m][n]; for(int i=0;i<4*L;i++)sweep(0,0,0); W bad=0;
  for(int k=0;k<4;k++)for(int x=0;x<V;x++){W t=0;for(int r=0;r<4;r++)if(r!=k)t^=G(k,r)[x]^G(k,r)[dn[r][x]];bad|=t;}
  int P[4]={1,L,L*L,L*L*L}; for(int m=0;m<4;m++)for(int n=m+1;n<4;n++){W t=0;for(int x=0;x<V;x++)if((x/P[m])%L==0&&(x/P[n])%L==0)t^=F[m][n][x];bad|=t;F[m][n]=K[m][n];} return bad;}
int main(int c,char**v){L=atoi(v[1]);double e=atof(v[2]),a=atof(v[3]),b=atof(v[4]);long mx=atol(v[5]);R.seed(atoi(v[6]));V=L*L*L*L;int P[4]={1,L,L*L,L*L*L};
 for(int k=0;k<4;k++){up[k].resize(V);dn[k].resize(V);for(int x=0;x<V;x++){int q=(x/P[k])%L;up[k][x]=x+((q+1)%L-q)*P[k];dn[k][x]=x+((q+L-1)%L-q)*P[k];}}
 for(int m=0;m<4;m++)for(int n=m+1;n<4;n++)F[m][n].assign(V,0); long loss=0,t=0; int ev=c>7?atoi(v[7]):10; // control: a wrapping surface must count as lost
 for(int x=0;x<V;x++)if((x/P[2])%L==1&&(x/P[3])%L==1)F[0][1][x]=~0ull; bool ctl=lost()==~0ull; F[0][1].assign(V,0); F[0][1][5]=~0ull; ctl=ctl&&lost()==0; F[0][1].assign(V,0);
 while(t<mx&&loss<300){for(int i=0;i<ev;i++)sweep(e,a,b);t+=ev;W l=lost();loss+=__builtin_popcountll(l);for(int m=0;m<4;m++)for(int n=m+1;n<4;n++)for(auto&f:F[m][n])f&=~l;}
 printf("L=%d e=%g signs x%g spread x%g: life %.0f sweeps (%ld losses in %ld) control %s\n",L,e,a,b,64.0*t/(loss?loss:1),loss,64*t,ctl?"ok":"FAILED");}
