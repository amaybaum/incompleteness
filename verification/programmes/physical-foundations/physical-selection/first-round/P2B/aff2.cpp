// q=2 rules x' = p xor [n in T]. backgrounds X_t = g((b t + a.r) mod N). fate of every single error, with T0 ticks.
#include <bits/stdc++.h>
using namespace std; typedef unsigned char u8;
const int T0=20,S=2*T0+3; static u8 A[2][S][S][S];
int main(int ac,char**av){ // per rule: counts of backgrounds [has calm][transport,no growth][all leave][transport]
 for(int q=1;q<ac;q++){int T=atoi(av[q]); int tot=0,calm=0,trans=0,tn=0,all=0,con=0; string ex; set<string> seen;
  for(int N=1;N<=8;N++)for(int b=0;b<=N/2;b++)for(int a1=0;a1<=N/2;a1++)for(int a2=a1;a2<=N/2;a2++)for(int a3=a2;a3<=N/2;a3++){ if(N>1){int d=__gcd(__gcd(__gcd(b,a1),__gcd(a2,a3)),N); if(d>1)continue;}
   for(int g=0;g<(1<<N);g++){ auto G=[&](int i){return (g>>(((i%N)+N)%N))&1;}; bool ok=true; bool prim=true; for(int d=1;d<N;d++)if(N%d==0){bool s=true;for(int i=0;i<N;i++)if(G(i)!=G(i+d))s=false; if(s)prim=false;} if(!prim)continue;
    int mn=g; for(int i=1;i<N;i++){int h=((g>>i)|(g<<(N-i)))&((1<<N)-1); mn=min(mn,h);} if(mn!=g)continue;
    for(int i=0;i<N&&ok;i++){int n=G(i+a1)+G(i-a1)+G(i+a2)+G(i-a2)+G(i+a3)+G(i-a3); if((G(i+b)^G(i-b))!=((T>>n)&1))ok=false;} if(!ok)continue;
    tot++; int lv=0,gr=0,st=0; 
    for(int ph=0;ph<N;ph++){ // error on slice 0 only at origin; positions a.r+ph ; difference evolution
      memset(A,0,sizeof A); int c=S/2; A[0][c][c][c]=1; // A[0]=slice t, A[1]=slice t-1
      int cur=0; bool far=false,over=false; int cnt=1,near=0;
      for(int t=0;t<T0&&!over;t++){ int R=min(t+1,T0); cnt=0;near=0; int mx=0;
        for(int x=c-R;x<=c+R;x++)for(int y=c-R;y<=c+R;y++){int rr=R-abs(x-c)-abs(y-c); if(rr<0)continue; for(int z=c-rr;z<=c+rr;z++){ int i=ph+b*t+a1*(x-c)+a2*(y-c)+a3*(z-c);
          int n0=G(i+a1)+G(i-a1)+G(i+a2)+G(i-a2)+G(i+a3)+G(i-a3); int n=(G(i+a1)^A[cur][x+1][y][z])+(G(i-a1)^A[cur][x-1][y][z])+(G(i+a2)^A[cur][x][y+1][z])+(G(i-a2)^A[cur][x][y-1][z])+(G(i+a3)^A[cur][x][y][z+1])+(G(i-a3)^A[cur][x][y][z-1]);
          u8 w=A[1-cur][x][y][z]^(((T>>n)^(T>>n0))&1); A[1-cur][x][y][z]=w; if(w){cnt++;int r=abs(x-c)+abs(y-c)+abs(z-c);mx=max(mx,r);if(r<=3)near++;}}}
        cur=1-cur; if(cnt>16)over=true; if(mx>=5)far=true;}
      int near2=0; for(int k=0;k<2;k++)for(int x=c-3;x<=c+3;x++)for(int y=c-3;y<=c+3;y++)for(int z=c-3;z<=c+3;z++)near2+=A[k][x][y][z];
      if(over)gr++; else if(!far)st++; else if(near2==0)lv++; else gr++; }
    if(st==N)calm++; if(gr==0)con++; if(lv>0)trans++; if(lv>0&&gr==0){tn++;} if(lv==N){all++; if(ex.empty()){ex="N"+to_string(N)+" b"+to_string(b)+" a"+to_string(a1)+to_string(a2)+to_string(a3)+" g"; for(int i=0;i<N;i++)ex+=char('0'+G(i));}}
   }}
  string s; for(int i=0;i<7;i++)if(T>>i&1)s+=char('0'+i);
  printf("{%s} backgrounds %d  every error stays %d  some leave %d  some leave none grows %d  all leave %d %s\n",s.c_str(),tot,calm,trans,tn,all,ex.c_str()); fflush(stdout);}
}
