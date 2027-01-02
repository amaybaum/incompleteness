#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <map>
#include <string>
using namespace std; typedef signed char i8; const int T=1628;
static const int F[7]={1,0,-2,0,2,0,-1}; static int ck(int t){static const int c[4]={1,0,-1,0};return c[((t%4)+4)%4];}
static int pl(int z,int t,int c){int k=3*z-t+c-2; if(k<0||k>6)return 0; return (2*((t%2+2)%2)-1)*F[k];}
static i8 dv[16]; 
static void stepv(i8*__restrict a,const i8*__restrict b,int n){ for(int i=1;i<n-1;i++){ i8 s=b[i-1]+b[i+1]; a[i]=(i8)((s>=2)+(s>=5)-(s<=-2)-(s<=-5)-a[i]); } }
map<string,int> orb; int W=100;
string win(const i8*a,const i8*b,int Z0){return string((const char*)a+Z0-W,2*W+1)+string((const char*)b+Z0-W,2*W+1);}
string run(vector<int> R,vector<int> L,int H,int Z0){int n=2*Z0+1; vector<i8>a(n),b(n); for(int t=-1;t<=0;t++){vector<i8>&u=t<0?a:b; for(int i=0;i<n;i++){int z=i-Z0;int v=(abs(z)==72)*ck(t)+pl(z,t,0); for(int c:R)v+=pl(z,t,c); for(int c:L)v+=pl(-z,t,c); u[i]=v;}}
 for(int t=1;t<=H;t++){stepv(a.data(),b.data(),n);a.swap(b);} return win(a.data(),b.data(),Z0);}
int main(int c,char**v){ int d0=atoi(v[1]),d1=atoi(v[2]),ds=atoi(v[3]),e0=atoi(v[4]),e1=atoi(v[5]),H=atoi(v[6]),Z0=atoi(v[7]);
 {int n=601;vector<i8>a(n),b(n);for(int i=0;i<n;i++){int z=i-300;a[i]=(abs(z)==72)*ck(-1)+pl(z,-1,0);b[i]=(abs(z)==72)*ck(0)+pl(z,0,0);} for(int t=1;t<=T;t++){stepv(a.data(),b.data(),n);a.swap(b);orb[win(a.data(),b.data(),300)]=t;}}
int CA[4]={310,514,310,514},CB[4]={310,310,514,514}; srand(d0); long N=d1; 
 for(long q=0;q<N;q++){ int nl=rand()%3,nr=1+rand()%2; if(ds==1){nr=rand()%3;} vector<int>D,C; for(int i=0;i<nr;i++)D.push_back(900+2*(rand()%1500)); for(int i=0;i<nl;i++)C.push_back(900+2*(rand()%1500));
  bool ok=true;string s0;for(int k=3;k>=0&&ok;k--){vector<int>R={CA[k]},L={CB[k]};R.insert(R.end(),D.begin(),D.end());L.insert(L.end(),C.begin(),C.end());string s=run(R,L,H,Z0);if(k==3)s0=s;else if(s!=s0)ok=false;}
  if(ok){auto it=orb.find(s0);printf("M off %d D",it==orb.end()?-1:((H-it->second)%T+T)%T);for(int d:D)printf(" %d",d);printf(" C");for(int d:C)printf(" %d",d);printf("\n");fflush(stdout);} }
}
