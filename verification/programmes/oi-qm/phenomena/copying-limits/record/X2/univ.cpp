// ONE sheet word for ALL contents of a small box (one world): beam search over words, 256 contents bit-sliced. every content must be carried away.
#include <bits/stdc++.h>
#include <immintrin.h>
using namespace std; typedef unsigned long long u; typedef u V __attribute__((vector_size(32)));
struct AV{ vector<u> s; V*p; AV(size_t n=0){s.assign(4*n+4,0);p=(V*)(((uintptr_t)s.data()+31)&~31ull);} };
int d[3],M,L[3],S,LO=2,nw; inline int id(int x,int y,int z){return ((x+M)*L[1]+(y+M))*L[2]+(z+M);}
struct Mv{int ax;vector<u> f;}; inline int fv(u f,int n){int j=n+LO;return j<0||j>40?0:(f>>j&1);}
const V O={~0ull,~0ull,~0ull,~0ull},Z={0,0,0,0};
typedef vector<array<u,4>> A; // storage
vector<V> oo_; V*T1,*T2;
void sweep(V*Y,V*Q,int ax,u f,u f0,bool ext){ memcpy(Q,Y,S*32); int s0=L[1]*L[2],s1=L[2];
 for(int x=d[0];x>=-M;x--)for(int y=d[1];y>=-M;y--){int i=id(x,y,d[2]);for(int z=d[2];z>=-M;z--,i--){int g=ax==0?x:ax==1?y:z; V a=Z,b=Z,c=Z; auto add=[&](V q){V r=a&q;a^=q;V e=b&r;b^=r;c|=e;}; auto K=[&](int v){return v?O:Z;};
  add(x<d[0]?Y[i+s0]:K(fv(f,ax==0?g+1:g)));add(y<d[1]?Y[i+s1]:K(fv(f,ax==1?g+1:g)));add(z<d[2]?Y[i+1]:K(fv(f,ax==2?g+1:g)));
  add(x>-M?Q[i-s0]:(ext?Q[i]:K(fv(f0,ax==0?g-1:g))));add(y>-M?Q[i-s1]:(ext?Q[i]:K(fv(f0,ax==1?g-1:g))));add(z>-M?Q[i-1]:(ext?Q[i]:K(fv(f0,ax==2?g-1:g))));
  Y[i]=Q[i]^((b&~c)|(c&~a&~b));}}}
void mv(V*Y,const Mv&m,bool ext){u f0=0;for(u f:m.f){sweep(Y,T2,m.ax,f,f0,ext);f0=f;}sweep(Y,T2,m.ax,0,f0,ext);}
bool valid(u f,u g,int top){const char FT[7]={0,0,1,1,1,0,0};for(int n=-LO-2;n<=top+2;n++){int k=2*fv(g,n)+fv(g,n+1)+2*fv(f,n)+fv(f,n-1);if((fv(f,n)^FT[k])!=fv(g,n))return 0;}return 1;}
vector<double> wt; void setM(int m){M=m;for(int j=0;j<3;j++)L[j]=M+d[j]+1;S=L[0]*L[1]*L[2];oo_.assign(2*S+4,Z);T1=oo_.data();T2=T1+S;}
int main(int c,char**v){for(int j=0;j<3;j++)d[j]=atoi(v[1+j]);int width=atoi(v[4]),axes=atoi(v[5]),Ms=atoi(v[6]);double base=atof(v[7]),alpha=atof(v[8]);int seed=atoi(v[9]),samp=atoi(v[10]),secs=atoi(v[11]);int nb=d[0]*d[1]*d[2];
 setM(Ms);mt19937 rng(seed);wt.assign(S,0);for(int x=-M;x<=d[0];x++)for(int y=-M;y<=d[1];y++)for(int z=-M;z<=d[2];z++)wt[id(x,y,z)]=pow(base,max(0,-min({x,y,z})));
 vector<Mv> G;for(int a=0;a<axes;a++){u N=1ull<<(d[a]+LO+1);G.push_back({a,{}});for(u f=1;f<N;f++){G.push_back({a,{f}});for(u g=1;g<N;g++)if(valid(f,g,d[a]))G.push_back({a,{f,g}});}}
 auto init=[&](V*Y){for(int i=0;i<S;i++)Y[i]=Z;for(int j=0;j<nb;j++){V x;for(int l=0;l<4;l++){u r=0;for(int q=0;q<64;q++)r|=(u)((l*64+q)%(1<<nb)>>j&1)<<q;x[l]=r;}Y[id(j%d[0],j/d[0]%d[1],j/d[0]/d[1])]=x;}};
 struct N{vector<V> y;vector<int> w;double c;int sv;}; vector<N> B(1);B[0].y.assign(S,Z);init(B[0].y.data()); time_t t0=time(0);vector<int> best;bool ok=false;int bestsv=999;vector<V> tmp(S);
 for(int dp=0;!ok&&time(0)-t0<secs;dp++){struct R{double c;int b,g,sv;};vector<R> rs;set<pair<double,int>> seen;
  for(int bi=0;bi<(int)B.size()&&!ok;bi++)for(int q=0;q<samp;q++){int g=rng()%G.size();memcpy(tmp.data(),B[bi].y.data(),S*32);mv(tmp.data(),G[g],true);V o=Z;double w=0;for(int i=0;i<S;i++){V t=tmp[i];u*p=(u*)&t;int k=__builtin_popcountll(p[0])+__builtin_popcountll(p[1])+__builtin_popcountll(p[2])+__builtin_popcountll(p[3]);if(k){o|=t;w+=k*wt[i];}}
    int sv=0;for(int l=0;l<4;l++)sv+=__builtin_popcountll(o[l]);double cst=w+alpha*sv;if(!seen.insert({cst,sv}).second)continue;rs.push_back({cst,bi,g,sv});bestsv=min(bestsv,sv);if(sv==0){ok=true;best=B[bi].w;best.push_back(g);break;}}
  if(ok)break;sort(rs.begin(),rs.end(),[](const R&a,const R&b){return a.c<b.c;});if((int)rs.size()>width)rs.resize(width);vector<N> nx;for(auto&r:rs){N n;n.y=B[r.b].y;mv(n.y.data(),G[r.g],true);n.w=B[r.b].w;n.w.push_back(r.g);n.c=r.c;n.sv=r.sv;nx.push_back(move(n));}B.swap(nx);
  if(dp%5==0){printf("depth %d best cost %.1f survivors %d (min ever %d)\n",dp+1,B[0].c,B[0].sv,bestsv);fflush(stdout);}}
 if(!ok){puts("no word");return 0;}
 int sw=0;printf("WORD moves %zu :",best.size());for(int g:best){sw+=G[g].f.size()+1;printf(" %d",G[g].ax);for(u f:G[g].f)printf(":%llu",f);}printf(" sweeps %d\n",sw);
 setM(sw+5+max({d[0],d[1],d[2]}));vector<V> Y(S);init(Y.data());for(int g:best)mv(Y.data(),G[g],false);int bad=0;for(int x=-4;x<=d[0];x++)for(int y=-4;y<=d[1];y++)for(int z=-4;z<=d[2];z++){V t=Y[id(x,y,z)];for(int l=0;l<4;l++)bad+=t[l]!=0;}
 printf("exact check: %s\n",bad?"FAILS":"every content gone from the exact zone");}
