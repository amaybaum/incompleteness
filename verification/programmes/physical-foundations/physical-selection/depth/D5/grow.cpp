// deviations from uniform histories: every counting law T (bits 0..6), every uniform history.
// For histories with at least one loud tick: how far does the difference made by small seeds reach?
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <array>
#include <random>
using namespace std; typedef unsigned char B;
const int R=66,W=2*R+3; static B a[W][W][W],b[W][W][W];
int reachrun(int T,const vector<int>&bg,int ph,const vector<array<int,4>>&seed,int Tm,vector<int>&rr){
 memset(a,0,sizeof a);memset(b,0,sizeof b); int r=0; for(auto&s:seed){(s[3]?b:a)[R+1+s[0]][R+1+s[1]][R+1+s[2]]=1; for(int i=0;i<3;i++) r=max(r,abs(s[i]));}
 int P=bg.size(); auto f=[&](int k){return (T>>k)&1;}; B (*u)[W][W]=a,(*v)[W][W]=b; int r0=r; rr.clear();
 for(int t=0;t<Tm&&r0+t+1<R;t++){ int c=bg[(ph+t)%P]; B g[7]; for(int k=0;k<7;k++) g[k]=c?(f(6-k)^f(6)):(f(k)^f(0));
  int q=min(R-1,r+1),nr=0; for(int x=R+1-q;x<=R+1+q;x++)for(int y=R+1-q;y<=R+1+q;y++)for(int z=R+1-q;z<=R+1+q;z++){
   int n=v[x-1][y][z]+v[x+1][y][z]+v[x][y-1][z]+v[x][y+1][z]+v[x][y][z-1]+v[x][y][z+1]; u[x][y][z]^=g[n]; if(u[x][y][z]){int m=max(abs(x-R-1),max(abs(y-R-1),abs(z-R-1))); if(m>nr)nr=m;}}
  swap(u,v); r=max(r,nr); rr.push_back(r);} return r;}
int main(){ mt19937 g(5); 
 for(int T=0;T<128;T++){ int f0=T&1,f6=(T>>6)&1; 
  vector<vector<int>> H; bool vis[4]={0,0,0,0}; for(int s=0;s<4;s++) if(!vis[s]){ int x=s>>1,y=s&1; vector<int> h; int z=s; do{ vis[z]=1; h.push_back(y); int n=x^(y?f6:f0); x=y;y=n;z=2*x+y;}while(z!=s); H.push_back(h);} 
  for(auto&h:H){ int l0=((T>>1)&1)^f0,l1=((T>>5)&1)^f6; int L=0; for(int c:h) L+=c?l1:l0; 
   const char*cl= L==0?"silent":L==(int)h.size()?"loud":"mixed"; printf("T="); for(int k=0;k<7;k++) if(T>>k&1)printf("%d",k); if(!T)printf("-"); printf(" bg="); for(int c:h)printf("%d",c); printf(" %s",cl);
   if(cl[0]=='m'){ // diag: which orthant counts act
     printf(" acts"); for(int c=0;c<2;c++){printf(" %d:",c); for(int k=1;k<=6;k++){int gk=c?(((T>>(6-k))&1)^f6):(((T>>k)&1)^f0); if(gk)printf("%d",k);}}
     int best=0; char how[64]=""; vector<int> rr; 
     for(int ph=0;ph<(int)h.size();ph++)for(int s=0;s<2;s++){ vector<array<int,4>> sd={{0,0,0,s}}; int r=reachrun(T,h,ph,sd,60,rr); if(r>best){best=r;sprintf(how,"single ph%d s%d r20=%d r40=%d",ph,s,rr[19],rr[39]);}}
     if(best<20) for(int tr=0;tr<60;tr++){ int n=2+g()%8; vector<array<int,4>> sd; for(int i=0;i<n;i++){int x=g()%4,y=g()%4,z=g()%4;sd.push_back({x,y,z,(x+y+z)&1});} int ph=g()%h.size(); int r=reachrun(T,h,ph,sd,60,rr); if(r>best){best=r;sprintf(how,"seed%d ph%d r20=%d r40=%d",n,ph,rr[19],rr[39]);}}
     printf(" reach60=%d %s",best,how);} puts(""); fflush(stdout);} } }
