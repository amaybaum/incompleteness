// alike cells: exchange of the cells included. search for contacts with copy + Z1 that are NOT signed permutations: X contact, Y its reverse, both with the 7 prescribed rows,
// loss = (negative parts of chances)^2 over random words + |XY-1|^2; Adam from random starts
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <random>
#include <algorithm>
using namespace std; typedef double M16[16][16];
int F[7][2]={{0,0},{4,4},{1,5},{5,1},{2,2},{8,10},{10,8}};int R[9]={3,12,6,7,9,11,13,14,15};
M16 Z[2],g[2],mm[2],vv[2],Tn[8];double st[36][16];
void app(const M16&A,const double*s,double*t){for(int i=0;i<16;i++){double z=0;for(int j=0;j<16;j++)z+=A[i][j]*s[j];t[i]=z;}}
double worst;
double pen(const double*s,double*a){double L=0;for(int i=1;i<4;i++)for(int j=1;j<4;j++)for(int m=0;m<4;m++){int p=m&1?-1:1,q=m&2?-1:1;
 double c=(1+p*s[4*i]+q*s[j]+p*q*s[4*i+j])/4;worst=min(worst,c);if(c<0){L+=c*c;double d=c/2;a[4*i]+=d*p;a[j]+=d*q;a[4*i+j]+=d*p*q;}}return L;}
double word(const vector<int>&w){double L=0;int n=w.size();static double s[12][16],u[12][16],a[16],b[16];
 for(int k=0;k<36;k++){for(int i=0;i<16;i++)s[0][i]=st[k][i];for(int l=0;l<n;l++){app(Tn[w[l]/2],s[l],u[l]);app(Z[w[l]%2],u[l],s[l+1]);}
  fill(a,a+16,0.);for(int l=n;l>0;l--){L+=pen(s[l],a);auto&G=g[w[l-1]%2];auto&A=Z[w[l-1]%2];for(int i=0;i<16;i++)if(a[i])for(int j=0;j<16;j++)G[i][j]+=a[i]*u[l-1][j];
   fill(b,b+16,0.);for(int i=0;i<16;i++)if(a[i])for(int j=0;j<16;j++)b[j]+=a[i]*A[i][j];fill(a,a+16,0.);for(int i=0;i<16;i++)for(int j=0;j<16;j++)a[j]+=Tn[w[l-1]/2][i][j]*b[i];}}
 return L;}
double invl(double wt){double L=0;M16 E;for(int i=0;i<16;i++)for(int j=0;j<16;j++){double z=-(i==j);for(int k=0;k<16;k++)z+=Z[0][i][k]*Z[1][k][j];E[i][j]=z;L+=z*z;}
 for(int i=0;i<16;i++)for(int j=0;j<16;j++)for(int k=0;k<16;k++){g[0][i][k]+=2*wt*E[i][j]*Z[1][k][j];g[1][k][j]+=2*wt*E[i][j]*Z[0][i][k];}return L;}
int main(int c,char**v){int seed0=atoi(v[1]),N=atoi(v[2]);double sc=atof(v[3]);
 int o=0;for(int i=1;i<4;i++)for(int j=1;j<4;j++)for(int a=1;a>-2;a-=2)for(int b=1;b>-2;b-=2){for(int k=0;k<16;k++)st[o][k]=0;st[o][0]=1;st[o][4*i]=a;st[o][j]=b;st[o][4*i+j]=a*b;o++;}
 for(int S=seed0;S<seed0+N;S++){mt19937 r(S);uniform_real_distribution<double> U(-1,1);double sg=S%2?1:-1;
  double t1[4][4]={{1,0,0,0},{0,0,1,0},{0,1,0,0},{0,0,0,sg}};for(int q=0;q<4;q++)for(int i=0;i<16;i++)for(int j=0;j<16;j++)Tn[q][i][j]=(q&1?t1[i/4][j/4]:(i/4==j/4))*(q&2?t1[i%4][j%4]:(i%4==j%4));
  for(int q=0;q<4;q++)for(int i=0;i<16;i++)for(int j=0;j<16;j++)Tn[q+4][4*(i%4)+i/4][j]=Tn[q][i][j];
  for(int e=0;e<2;e++){for(int i=0;i<16;i++)for(int j=0;j<16;j++)Z[e][i][j]=mm[e][i][j]=vv[e][i][j]=0;for(auto&f:F)Z[e][f[0]][f[1]]=1;}
  for(int i:R)for(int j=0;j<16;j++)Z[0][i][j]=sc*U(r);for(int i:R)for(int j=0;j<16;j++)Z[1][i][j]=sc*U(r);
  if(c>4){double q=S%2?1:-1;int K[9][2]={{3,7},{12,14},{6,6},{7,3},{9,15},{11,13},{13,11},{14,12},{15,9}};
   for(int e=0;e<2;e++)for(auto&f:K)Z[e][f[0]][f[1]]+=((f[0]==9||f[0]==15)?q:1);}
  int IT=4500;for(int it=1;it<=IT;it++){for(int e=0;e<2;e++)for(auto&q:g[e])for(double&x:q)x=0;
   for(int k=0;k<8;k++){int n=1+r()%5;vector<int> w;for(int l=0;l<n;l++)w.push_back(r()%16);word(w);}
   invl(0.3);double lr=0.02*(it<IT/2?1:pow(0.002,(2.0*it/IT-1)));for(int e=0;e<2;e++)for(int i:R)for(int j=0;j<16;j++){double x=g[e][i][j];mm[e][i][j]=.9*mm[e][i][j]+.1*x;vv[e][i][j]=.99*vv[e][i][j]+.01*x*x;
    Z[e][i][j]-=lr*mm[e][i][j]/(sqrt(vv[e][i][j])+1e-6);}}
  worst=0;for(int k=0;k<300;k++){vector<int> w;for(int l=0;l<9;l++)w.push_back(r()%16);word(w);}double il=invl(0);
  double d=0;for(int i:R)for(int j=0;j<16;j++){double x=fabs(Z[0][i][j]);d=max(d,min(x,fabs(x-1)));}
  printf("start %d turn %+.0f: smallest chance %.4f, not reversible by %.4f, distance from signed permutation %.4f\n",S,sg,worst,sqrt(il),d);if(getenv("SHOW"))for(int i:R){printf("%c%c <-","1xpy"[i/4],"1xpy"[i%4]);for(int j=0;j<16;j++)if(fabs(Z[0][i][j])>.005)printf(" %+.3f %c%c","1xpy"[0]?Z[0][i][j]:0,"1xpy"[j/4],"1xpy"[j%4]);puts("");}fflush(stdout);}
}
