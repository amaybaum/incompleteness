// MC: one corner of the cube. matrices P1[o][e][y], P3[o][e][y]; best rise over balanced-sign mixtures; train/test split to avoid selection bias
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <random>
#include <cmath>
using namespace std; const int L=10; static int id(int x,int y,int z){return (x*L+y)*L+z;}
int main(int c,char**v){int q=atoi(v[1]);long N=atol(v[2]);mt19937_64 g(70+q);
 for(int o=0;o<q;o++){ vector<double> H[2][2]; for(auto&a:H)for(auto&b:a)b.assign(q*q,0);
  for(int half=0;half<2;half++)for(int e=0;e<q;e++)for(long n=0;n<N;n++){ static int a[1000],b[1000];
    for(int i=0;i<1000;i+=5){unsigned long long r=g(); for(int j=0;j<5;j++){a[i+j]=((r&63)*0+ (unsigned)((r>>(12*j))&4095)*q)>>12;}}
    for(int i=0;i<1000;i++)b[i]=a[i];
    for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int z=0;z<2;z++){int i=id(4+x,4+y,4+z); if((x+y+z)&1)b[i]=o; else a[i]=e;}
    auto st=[&](int*A,int*B,int par,int m){ for(int x=1+m;x<L-1-m;x++)for(int y=1+m;y<L-1-m;y++)for(int z=1+m+((x+y+1+m+par)&1);z<L-1-m;z+=2){int i=id(x,y,z);int s=B[i-1]+B[i+1]+B[i-L]+B[i+L]+B[i-L*L]+B[i+L*L]; A[i]=(((s+1)/3-A[i])%q+q)%q;}};
    st(a,b,0,1);H[half][0][e*q+a[id(4,4,4)]]+=1./N; st(b,a,1,2);st(a,b,0,3);H[half][1][e*q+a[id(4,4,4)]]+=1./N; }
  double best=-9;int bm=0; auto nr=[&](vector<double>&P,int m){double s=0;int np=__builtin_popcount(m);for(int y=0;y<q;y++){double z=0;for(int e=0;e<q;e++)z+=(m>>e&1)?P[e*q+y]/np:-P[e*q+y]/(q-np);s+=fabs(z)/2;}return s;};
  for(int m=1;m<(1<<q)-1;m++){double r=nr(H[0][1],m)-nr(H[0][0],m); if(r>best){best=r;bm=m;}}
  printf("q=%d o=%d mask=%x  (test half) TV1=%.4f TV3=%.4f\n",q,o,bm,nr(H[1][0],bm),nr(H[1][1],bm));
 }}
