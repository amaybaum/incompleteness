// KICK, two blocks (U = 4 digits), probes, greedy and random plans; linear forms mod 3 over all start digits. known-digit controls.
#include <bits/stdc++.h>
using namespace std;typedef vector<signed char> F;int N;mt19937 R(11);
F add(const F&a,const F&b,int c){F r=a;for(int i=0;i<N;i++)r[i]=((r[i]+c*b[i])%3+3)%3;return r;}
struct Sp{vector<F> b;vector<int> pv;bool ins(F v){for(size_t i=0;i<b.size();i++)if(v[pv[i]])v=add(v,b[i],-v[pv[i]]);for(int i=0;i<N;i++)if(v[i]){if(v[i]==2)v=add(F(N,0),v,2);b.push_back(v);pv.push_back(i);return true;}return false;}};
int main(){int cells=10,pr=3,tk=16;N=20+pr+tk;auto e=[&](int i){F f(N,0);f[i]=1;return f;};
 int w[5][2]={{1,0},{0,1},{0,-1},{-1,0},{0,0}};vector<F> S,U;for(int b=0;b<2;b++){for(int k=0;k<4;k++){F f(N,0);for(int j=0;j<5;j++){int*g=w[(j-k+5)%5];f=add(f,e(10*b+2*j+1),g[0]);f=add(f,e(10*b+2*j),-g[1]);}S.push_back(f);}F X(N,0),P(N,0);for(int j=0;j<5;j++){X=add(X,e(10*b+2*j),1);P=add(P,e(10*b+2*j+1),1);}U.push_back(X);U.push_back(P);}
 int D[4][2]={{1,0},{0,1},{1,1},{1,2}};
 for(int mode=0;mode<3;mode++){map<int,int> res;for(int tr=0;tr<(mode?150:500);tr++){Sp K;for(auto&f:S)K.ins(f);
   if(mode==1)K.ins(e(23)); if(mode==2)for(int i=20;i<N;i++)K.ins(e(i));   // mode 1: one token digit known (the first used)
   vector<array<F,2>> c;for(int i=0;i<cells;i++)c.push_back({e(2*i),e(2*i+1)});for(int i=0;i<pr;i++)c.push_back({F(N,0),e(20+i)});int nt=0;
   auto score=[&](const Sp&k){Sp q=k;int d=0;for(auto&u:U)d+=!q.ins(u);return d;};
   for(int s=0;s<80&&nt<tk;s++){int i=R()%c.size(),k=R()%c.size();if(R()%10<6){if(i==k)continue;int al=D[R()%4][0],be=D[R()%4][1];if(!al&&!be)continue;int l=1+R()%2;al*=l;be*=l;c[i][0]=add(add(c[i][0],c[k][0],al),c[k][1],be);c[k][0]=add(c[k][0],c[i][1],be);c[k][1]=add(c[k][1],c[i][1],-al);}
     else{ // greedy: choose among 12 showings the one that fixes most of U
       int bi=0,bd=0,bs=-1;for(int t=0;t<12;t++){int a=R()%c.size(),d=R()%4;Sp q=K;q.ins(add(add(F(N,0),c[a][0],D[d][0]),c[a][1],D[d][1]));int sc=score(q);if(sc>bs)bs=sc,bi=a,bd=d;}
       F y=add(add(F(N,0),c[bi][0],D[bd][0]),c[bi][1],D[bd][1]);K.ins(y);c[bi][0]=F(N,0);c[bi][1]=e(20+pr+nt++);}}
   res[score(K)]++;}
  printf("%s: digits of U (4) that became facts:",mode==0?"KICK, two blocks, nothing extra known":mode==1?"one token digit known":"all probe and token digits known");for(auto&x:res)printf(" %d:%d",x.first,x.second);puts("");}
}
