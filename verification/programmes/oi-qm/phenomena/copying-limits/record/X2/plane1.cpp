// as beam.cpp, but moves are any valid sheet words of length 1 or 2 (then zero) or a pure wait, weighted content, randomised beam
#include <bits/stdc++.h>
using namespace std; typedef vector<char> A; typedef unsigned long long u;
int d[3],M,L[3],S,LO=2; inline int id(int x,int y,int z){return ((x+M)*L[1]+(y+M))*L[2]+(z+M);}
const char FT[7]={0,0,1,1,1,0,0};
struct Mv{int ax; vector<u> f;};
inline int fv(u f,int n){int j=n+LO;return j<0||j>40?0:(f>>j&1);}
void sweep(A&Y,A&O,int ax,u f,u f0,bool ext){ O=Y; int s0=L[1]*L[2],s1=L[2];
 for(int x=d[0];x>=-M;x--)for(int y=d[1];y>=-M;y--){int i=id(x,y,d[2]);for(int z=d[2];z>=-M;z--,i--){int k=0; int g=ax==0?x:ax==1?y:z;
  k+= x<d[0]?Y[i+s0]:fv(f,ax==0?g+1:g); k+= y<d[1]?Y[i+s1]:fv(f,ax==1?g+1:g); k+= z<d[2]?Y[i+1]:fv(f,ax==2?g+1:g);
  k+= x>-M?O[i-s0]:(ext?O[i]:fv(f0,ax==0?g-1:g)); k+= y>-M?O[i-s1]:(ext?O[i]:fv(f0,ax==1?g-1:g)); k+= z>-M?O[i-1]:(ext?O[i]:fv(f0,ax==2?g-1:g));
  Y[i]=O[i]^FT[k];}}}
A tmp; void mv(A&Y,const Mv&m,bool ext){u f0=0;for(u f:m.f){sweep(Y,tmp,m.ax,f,f0,ext);f0=f;} sweep(Y,tmp,m.ax,0,f0,ext);}
bool valid(u f,u g,int top){for(int n=-LO-2;n<=top+2;n++){int k=2*fv(g,n)+fv(g,n+1)+2*fv(f,n)+fv(f,n-1);if((fv(f,n)^FT[k])!=fv(g,n))return 0;}return 1;}
vector<double> wt; void setM(int m){M=m;for(int j=0;j<3;j++)L[j]=M+d[j]+1;S=L[0]*L[1]*L[2];tmp.assign(S,0);}
double W(const A&Y){double c=0;for(int i=0;i<S;i++)if(Y[i])c+=wt[i];return c;}
A start(u s){A Y(S);for(int j=0;j<d[0]*d[1]*d[2];j++)if(s>>j&1)Y[id(j%d[0],j/d[0]%d[1],j/d[0]/d[1])]=1;return Y;}
int main(int c,char**v){for(int j=0;j<3;j++)d[j]=atoi(v[1+j]);int width=atoi(v[4]),depth=atoi(v[5]),axes=atoi(v[6]),Ms=atoi(v[7]);double base=atof(v[8]);int seed=atoi(v[9]);int samp=atoi(v[10]);int secs=atoi(v[11]);
 int nb=d[0]*d[1]*d[2]; setM(Ms);mt19937 rng(seed);wt.assign(S,0);for(int x=-M;x<=d[0];x++)for(int y=-M;y<=d[1];y++)for(int z=-M;z<=d[2];z++)wt[id(x,y,z)]=x>=d[0]-1?pow(base,max(0,-min({y,z}))):0;
 vector<Mv> G;for(int a=0;a<axes;a++){u N=1ull<<(d[a]+LO);G.push_back({a,{}});for(u f=1;f<N;f++){G.push_back({a,{f}});for(u g=1;g<N;g++)if(valid(f,g,d[a]))G.push_back({a,{f,g}});}}

 int N0=atoi(v[12]);int lo=atoi(v[13]),st=atoi(v[14]); long ok1=0,tot=0;map<int,int> hist;time_t t0=time(0);
 vector<u> todo; if(N0==0)for(u s=1;s<(1ull<<nb);s++)todo.push_back(s);else{mt19937_64 r2(77);for(int i=0;i<N0;i++)todo.push_back(r2()&((nb<64?1ull<<nb:0)-1));}
 for(int ti=lo;ti<(int)todo.size()&&time(0)-t0<secs;ti+=st){u s=todo[ti];tot++;A Y0=start(s);struct N{A y;vector<int> w;double c;};bool ok=false;vector<int> best;
  for(int rep=0;rep<4&&!ok;rep++){vector<N> B{{Y0,{},W(Y0)}};unordered_set<string> seen;
  for(int dp=0;dp<depth&&!ok;dp++){vector<N> nx;for(auto&n:B){for(int q=0;q<samp;q++){int g=samp>=(int)G.size()?q:rng()%G.size();if(g>=(int)G.size())break;A y=n.y;mv(y,G[g],true);double k=W(y);if(!seen.insert(string(y.begin(),y.end())).second)continue;auto w=n.w;w.push_back(g);if(k==0){ok=true;best=w;break;}nx.push_back({y,w,k*(1+0.3*(rng()%1000)/1000.)});}if(ok)break;}
   if(ok||nx.empty())break;int m=min<int>(width,nx.size());partial_sort(nx.begin(),nx.begin()+m,nx.end(),[](auto&a,auto&b){return a.c<b.c;});nx.resize(m);B.swap(nx);}}
  if(ok){ // exact check, wide border
   int sw=0;for(int g:best)sw+=G[g].f.size()+1;int keep=M;setM(sw+4+max({d[0],d[1],d[2]}));A Y=start(s);for(int g:best)mv(Y,G[g],false);int bad=0;for(int x=d[0]-1;x<=d[0];x++)for(int y=-3;y<=d[1];y++)for(int z=-3;z<=d[2];z++)bad+=Y[id(x,y,z)];setM(keep);
   if(!bad){ok1++;hist[best.size()]++;}else printf("exact check failed %llu\n",s);
   printf("S %llu",s);for(int g:best){printf(" %d",G[g].ax);for(u f:G[g].f)printf(":%llu",f);}puts("");}
  else printf("NOT %llu weight %d\n",s,__builtin_popcountll(s));fflush(stdout);}
 printf("erased %ld of %ld ; moves:",ok1,tot);for(auto&h:hist)printf(" %d x%d",h.first,h.second);puts("");}
