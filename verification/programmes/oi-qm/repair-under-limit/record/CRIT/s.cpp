// complete search over ALL adaptive plans, small versions. value = chance to name U (exact, as count of contents*hidden digits named rightly / total)
#include <bits/stdc++.h>
using namespace std; typedef vector<int> V; int q;
// ---------- KICK small: cells C, one probe, tokens. micro state: digits. U index stored. facts c ignored (outcomes are in the history)
struct M{V d;int u;bool operator<(const M&o)const{return tie(d,u)<tie(o.d,o.u);}bool operator==(const M&o)const{return d==o.d&&u==o.u;}};
int N,T0; bool forceKnown; map<pair<int,pair<int,vector<M>>>,int> memo; long calls;
int best(const vector<M>&s){map<int,int> c;int b=0;for(auto&m:s)b=max(b,++c[m.u]);return b;}
int kick(vector<M> s,int depth,int tok){ // pairs 0..N-1 at d[2i],d[2i+1]; tokens' digits at d[2N+t]
 calls++;int b=best(s);if(b==(int)s.size()||depth==0||tok==T0)return b;
 sort(s.begin(),s.end());auto key=make_pair(depth,make_pair(tok,s));auto it=memo.find(key);if(it!=memo.end())return it->second;
 // show pair i in one of the directions (turn then show)
 for(int i=0;i<N;i++)for(int w=0;w<=q;w++){ // ask a x + b p : (1,0),(0,1),(1,l)
   int a=w==1?0:1,e=w==1?1:(w==0?0:w-1);map<int,vector<M>> o;for(auto m:s){int x=m.d[2*i],p=m.d[2*i+1];int y=(a*x+e*p)%q;int v=w==1?(q-x)%q:p;m.d[2*i]=y;m.d[2*i+1]=m.d[2*N+tok];m.d[2*N+tok]=v;
     // spent digit is hidden and never acts again; history keeps y. drop the known y to 0 (known shift)
     m.d[2*i]=0;o[y].push_back(m);}
   int t=0;for(auto&z:o)t+=kick(z.second,depth-1,tok+1);b=max(b,t);}
 for(int i=0;i<N;i++)for(int k=0;k<N;k++)if(i!=k)for(int w=0;w<=q;w++){int al=w==1?0:1,be=w==1?1:(w==0?0:w-1);for(int l=1;l<q;l++){vector<M> n=s;for(auto&m:n){int&x=m.d[2*i],&p=m.d[2*i+1],&X=m.d[2*k],&P=m.d[2*k+1];x=(x+l*(al*X+be*P))%q;int X2=(X+l*be*p)%q,P2=((P-l*al*p)%q+q)%q;X=X2;P=P2;}b=max(b,kick(n,depth-1,tok));}}
 return memo[key]=b;}
int run(const char*nm,vector<M> s,int depth){memo.clear();calls=0;int v=kick(s,depth,0);printf("%s: chance to name U = %d/%zu = %.4f  (states %zu, calls %ld)\n",nm,v,s.size(),(double)v/s.size(),s.size(),calls);fflush(stdout);return v;}
// ---------- RAIL small: C cells in a row, checks given as rows of (a,b); f must be C to be shown
int C;vector<vector<pair<int,int>>> chk;
struct R{V d;int u;};
struct St{vector<int> rd;vector<array<int,2>> on;}; // rd[j]: 1 if read; on[j]=(kind or -1, f)
map<string,double> rm;long rc;
double rail(vector<pair<V,int>> s,St st,int depth){ // d: x,p per cell then hidden h of the rider on cell j
 rc++;map<int,int> c;int b=0;for(auto&m:s)b=max(b,++c[m.second]);if(b==(int)s.size()||!depth)return b;
 sort(s.begin(),s.end());string key((char*)st.rd.data(),4*C);key.append((char*)st.on.data(),8*C);key+=char(depth);for(auto&m:s){for(int v:m.first)key+=char(v);key+=char(m.second);}auto it=rm.find(key);if(it!=rm.end())return it->second;
 double best=b;
 // ask: unread cell only (a read cell holds facts and known token digits)
 for(int j=0;j<C;j++)if(!st.rd[j])for(int w=0;w<=q;w++){int a=w==1?0:1,e=w==1?1:(w==0?0:w-1);map<int,vector<pair<V,int>>> o;for(auto m:s){int y=(a*m.first[2*j]+e*m.first[2*j+1])%q;m.first[2*j]=m.first[2*j+1]=0;o[y].push_back(m);}St n=st;n.rd[j]=1;double t=0;for(auto&z:o)t+=rail(z.second,n,depth-1);best=max(best,t);}
 // ride with boarding of kind k or nobody
 bool any=false;for(auto&a:st.on)any|=a[0]>=0;
 for(int k=-1;k<(int)chk.size();k++){if(k<0&&!any)continue;St n=st;auto s2=s;bool out=st.on[C-1][0]>=0&&st.on[C-1][1]==C;
   for(int j=C-1;j>0;j--)n.on[j]=st.on[j-1];n.on[0]={k,0};
   map<int,vector<pair<V,int>>> o;for(auto&m:s2){int h=m.first[3*C-1];int show=out?h:0;for(int j=C-1;j>0;j--)m.first[2*C+j]=m.first[2*C+j-1];m.first[2*C]=0;
     for(int j=0;j<C;j++)if(n.on[j][0]>=0&&!st.rd[j]){auto g=chk[n.on[j][0]][j];m.first[2*C+j]=(m.first[2*C+j]+g.first*m.first[2*j+1]+(q-1)*g.second*m.first[2*j])%q;}
     else if(n.on[j][0]<0)m.first[2*C+j]=0;
     o[show].push_back(m);}
   for(int j=0;j<C;j++)if(n.on[j][0]>=0&&!st.rd[j])n.on[j][1]++;
   double t=0;for(auto&z:o)t+=rail(z.second,n,depth-1);best=max(best,t);}
 return rm[key]=best;}
vector<pair<V,int>> cont(int c,function<bool(const V&)> ok,function<int(const V&)> u,int extra){vector<pair<V,int>> r;int n=1;for(int i=0;i<2*c;i++)n*=q;for(int a=0;a<n;a++){V d;int t=a;for(int i=0;i<2*c;i++){d.push_back(t%q);t/=q;}if(ok(d)){int uu=u(d);d.resize(2*c+extra);r.push_back({d,uu});}}return r;}
int main(int ac,char**av){string w=av[1];
 if(w=="kick"){
  auto mk=[&](int c,int probes,int toks,function<bool(const V&)> ok,function<int(const V&)> u,int known){ // known: 0 none,1 token0 known,2 probe fully known, 3 all tokens
    vector<M> s;auto base=cont(c,ok,u,0);N=c+probes;T0=toks;int hid=probes+toks,n=1;for(int i=0;i<hid;i++)n*=q;for(auto&b:base)for(int a=0;a<n;a++){int t=a;M m;m.u=b.second;m.d=b.first;bool sk=false;for(int i=0;i<probes;i++){m.d.push_back(0);m.d.push_back(t%q);if(known==2&&t%q)sk=true;t/=q;}for(int i=0;i<toks;i++){m.d.push_back(t%q);if(((known==1&&i==0)||known==3)&&t%q)sk=true;t/=q;}if(!sk)s.push_back(m);}return s;};
  auto all=[](const V&){return true;};
  q=2;run("KICK q=2, one bare pair, 1 probe, 3 tokens, 6 contacts",mk(1,1,3,all,[](const V&d){return d[0]+2*d[1];},0),6);
  q=2;run("  control: first token digit known",mk(1,1,3,all,[](const V&d){return d[0]+2*d[1];},1),6);
  q=2;run("  control: probe fully known",mk(1,1,3,all,[](const V&d){return d[0]+2*d[1];},2),6);
  q=3;run("KICK q=3, one bare pair, 1 probe, 2 tokens, 4 contacts",mk(1,1,2,all,[](const V&d){return d[0]+3*d[1];},0),4);
  q=3;run("  control: first token digit known",mk(1,1,2,all,[](const V&d){return d[0]+3*d[1];},1),4);
  q=2;auto ok2=[](const V&d){return (d[1]+d[3])%2==0;};auto u2=[](const V&d){return (d[0]+d[2])%2+2*d[1];};
  run("KICK q=2, code of two cells (check p1+p2), 1 probe, 3 tokens, 5 contacts",mk(2,1,3,ok2,u2,0),5);
  run("  control: all token digits known",mk(2,1,3,ok2,u2,3),5);
 }else{
  q=2;C=2;chk={{{1,0},{1,0}}}; // adds p1+p2
  auto go=[&](const char*nm,int depth,St st,vector<pair<V,int>> s){rm.clear();rc=0;double v=rail(s,st,depth);printf("%s: chance %g/%zu = %.4f calls %ld\n",nm,v,s.size(),v/s.size(),rc);fflush(stdout);};
  auto empty=[&]{St t;t.rd.assign(C,0);t.on.assign(C,{-1,0});return t;};
  go("RAIL q=2, two cells, check p1+p2, 8 steps",8,empty(),cont(2,[](const V&d){return (d[1]+d[3])%2==0;},[](const V&d){return (d[0]+d[2])%2+2*d[1];},2));
  {St t=empty();t.on[0]={0,1};go("  control: rider on cell 1 at the start with f=1, h=0",8,t,cont(2,[](const V&d){return (d[1]+d[3])%2==0;},[](const V&d){return (d[0]+d[2])%2+2*d[1];},2));}
  C=3;chk={{{1,0},{1,0},{0,0}},{{0,0},{1,0},{1,0}}};auto o3=[](const V&d){return (d[1]+d[3])%2==0&&(d[3]+d[5])%2==0;};auto u3=[](const V&d){return (d[0]+d[2]+d[4])%2+2*d[1];};
  go("RAIL q=2, three cells, checks p1+p2, p2+p3, 9 steps",9,empty(),cont(3,o3,u3,3));
  {St t=empty();t.on[0]={0,1};go("  control: rider on cell 1 at the start with f=1, h=0",9,t,cont(3,o3,u3,3));}
  q=3;C=2;chk={{{1,0},{1,0}}};auto o=[](const V&d){return (d[1]+d[3])%3==0;};auto u=[](const V&d){return (d[0]+2*d[2])%3+3*d[1];};
  go("RAIL q=3, two cells, check p1+p2, U=(x1-x2,p1), 7 steps",7,empty(),cont(2,o,u,2));
  {St t=empty();t.on[0]={0,1};go("  control: rider on cell 1 at the start",7,t,cont(2,o,u,2));}
 }}
