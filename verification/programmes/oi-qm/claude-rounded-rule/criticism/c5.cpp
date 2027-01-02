// CR: sparse simulator on a 256^3 torus grid, own code. modes: dist, coll
#include <bits/stdc++.h>
using namespace std; const int B=8,G=1<<B,M=G-1; typedef int32_t i32;
static vector<int16_t> Sg(1<<24); static vector<uint8_t> mk(1<<24); static vector<int16_t> pv(1<<24);
typedef vector<pair<i32,int>> F; // sorted cell,value
inline i32 id(int x,int y,int z){return (x&M)|((y&M)<<B)|((z&M)<<(2*B));}
inline i32 add(i32 p,int d){int x=p&M,y=p>>B&M,z=p>>16&M;switch(d){case 0:x++;break;case 1:x--;break;case 2:y++;break;case 3:y--;break;case 4:z++;break;default:z--;}return id(x,y,z);}
struct St{F a,b;}; // a now, b before
static vector<i32> tl;
void step(St&s){tl.clear();for(auto&c:s.a)for(int d=0;d<6;d++){i32 q=add(c.first,d);if(!mk[q]){mk[q]=1;tl.push_back(q);}Sg[q]+=c.second;}
 for(auto&c:s.b){if(!mk[c.first]){mk[c.first]=1;tl.push_back(c.first);}pv[c.first]=c.second;}
 F n;for(i32 q:tl){int S=Sg[q]+1;int r=(S>=0?S/3:-((2-S)/3))-pv[q];Sg[q]=0;pv[q]=0;mk[q]=0;if(r)n.push_back({q,r});} s.b=move(s.a);s.a=move(n);}
St canon(St s){sort(s.a.begin(),s.a.end());sort(s.b.begin(),s.b.end());return s;}
struct Pt{int t,x,y,z,v;}; typedef vector<Pt> P;
P orient(const P&p,int perm,int fl,int sg){static const int Q[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};P o;for(auto&c:p){int k[3]={c.x,c.y,c.z},e[3];for(int i=0;i<3;i++)e[i]=k[Q[perm][i]]*(fl>>i&1?-1:1);o.push_back({c.t,e[0],e[1],e[2],sg*c.v});}return o;}
void put(St&s,const P&p,int x,int y,int z){map<i32,int>a,b;for(auto&c:s.a)a[c.first]+=c.second;for(auto&c:s.b)b[c.first]+=c.second;for(auto&c:p)(c.t?a:b)[id(c.x+x,c.y+y,c.z+z)]+=c.v;s.a.clear();s.b.clear();for(auto&c:a)if(c.second)s.a.push_back(c);for(auto&c:b)if(c.second)s.b.push_back(c);}
int sg8(int d){d&=M;return d>=G/2?d-G:d;}
// split into clumps: cells of either slice closer than 3 in every coordinate belong together
vector<P> clumps(const St&s){vector<P> r;vector<Pt> all;for(auto&c:s.b)all.push_back({0,c.first&M,c.first>>B&M,c.first>>16&M,c.second});for(auto&c:s.a)all.push_back({1,c.first&M,c.first>>B&M,c.first>>16&M,c.second});
 vector<int> u(all.size(),0);for(size_t i=0;i<all.size();i++)if(!u[i]){P q;vector<int> st{(int)i};u[i]=1;while(st.size()){int k=st.back();st.pop_back();q.push_back(all[k]);for(size_t j=0;j<all.size();j++)if(!u[j]&&abs(sg8(all[j].x-all[k].x))<3&&abs(sg8(all[j].y-all[k].y))<3&&abs(sg8(all[j].z-all[k].z))<3){u[j]=1;st.push_back(j);}}r.push_back(q);}return r;}
P rel(const P&p,int o[3]){Pt m=p[0];P q;for(auto&c:p)q.push_back({c.t,sg8(c.x-m.x),sg8(c.y-m.y),sg8(c.z-m.z),c.v});int lo[3]={99,99,99};for(auto&c:q){lo[0]=min(lo[0],c.x);lo[1]=min(lo[1],c.y);lo[2]=min(lo[2],c.z);}o[0]=m.x+lo[0];o[1]=m.y+lo[1];o[2]=m.z+lo[2];for(auto&c:q){c.x-=lo[0];c.y-=lo[1];c.z-=lo[2];}sort(q.begin(),q.end(),[](const Pt&a,const Pt&b){return tie(a.t,a.x,a.y,a.z,a.v)<tie(b.t,b.x,b.y,b.z,b.v);});return q;}
string key(const P&p){string s;for(auto&c:p){char b[40];snprintf(b,40,"%d,%d,%d,%d,%d;",c.t,c.x,c.y,c.z,c.v);s+=b;}return s;}
// intrinsic motion of a clump: run alone, find exact repeat up to a shift within 120 ticks
bool motion(const P&p,int&T,int d[3],int&n){St s;put(s,p,100,100,100);int o0[3],o[3];auto c0=clumps(s);St s0=s;auto all=[&](const St&s,int*o){P a;for(auto&c:s.b)a.push_back({0,c.first&M,c.first>>B&M,c.first>>16&M,c.second});for(auto&c:s.a)a.push_back({1,c.first&M,c.first>>B&M,c.first>>16&M,c.second});return a.empty()?string():key(rel(a,o));};string k0=all(s,o0);n=p.size();for(T=1;T<=120;T++){step(s);if(s.a.size()+s.b.size()>150)return false;string k=all(s,o);if(k==k0){for(int i=0;i<3;i++)d[i]=sg8(o[i]-o0[i]);return true;}}return false;}
P load(const char*f){ifstream i(f);string l;getline(i,l);P p;Pt c;while(i>>c.t>>c.x>>c.y>>c.z>>c.v)p.push_back(c);return p;}
P phase(const P&p,int f){St s;put(s,p,100,100,100);for(int i=0;i<f;i++)step(s);P q;for(auto&c:s.b)q.push_back({0,(c.first&M)-100,(c.first>>B&M)-100,(c.first>>16&M)-100,c.second});for(auto&c:s.a)q.push_back({1,(c.first&M)-100,(c.first>>B&M)-100,(c.first>>16&M)-100,c.second});return q;}
bool contains(const St&big,const St&small){map<i32,int>a(big.a.begin(),big.a.end()),b(big.b.begin(),big.b.end());for(auto&c:small.a){auto i=a.find(c.first);if(i==a.end()||i->second!=c.second)return false;}for(auto&c:small.b){auto i=b.find(c.first);if(i==b.end()||i->second!=c.second)return false;}return true;}

// count diag movers standing free (no other cell within 3) at their two-phase moment
struct Hash{size_t operator()(i32 x)const{return x*2654435761u;}};
int freediag(const St&s,int*dirs){unordered_map<i32,int> A(s.a.begin(),s.a.end()),BB(s.b.begin(),s.b.end());int n=0;for(auto&c:s.a)if(abs(c.second)==2){int g=c.second/2;for(int fl=0;fl<8;fl++){int e[3];for(int i=0;i<3;i++)e[i]=fl>>i&1?-1:1;int x=c.first&M,y=c.first>>B&M,z=c.first>>16&M;i32 q[3]={id(x+e[0],y,z),id(x,y+e[1],z),id(x,y,z+e[2])};bool ok=true;for(int i=0;i<3;i++){auto k=BB.find(q[i]);ok=ok&&k!=BB.end()&&k->second==g;}if(!ok)continue;int cnt=0;for(int a=-3;a<=3;a++)for(int b=-3;b<=3;b++)for(int d=-3;d<=3;d++){i32 w=id(x+a,y+b,z+d);cnt+=A.count(w)+BB.count(w);}if(cnt==4){n++;dirs[fl]++;}}}return n;}
int main(int ac,char**av){string m=av[1];
 if(m=="emit"){int runs=atoi(av[2]),T=atoi(av[3]);mt19937 r(atoi(av[4]));int hot=0,withm=0,tot=0;long cells=0;for(int n=0;n<runs;n++){St s;P p;for(int t=0;t<2;t++)for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++)if(((x+y+z+t)&1)==0){int v=(int)(r()%7)-3;if(v)p.push_back({t,x,y,z,v});}put(s,p,128,128,128);for(int t=0;t<T;t++)step(s);if(s.a.size()+s.b.size()<200)continue;hot++;cells+=s.a.size();int k=0,d[8]={0};for(int t=0;t<5;t++){k+=freediag(s,d);step(s);}tot+=k;withm+=k>0;}
  printf("hot starts 3x3x3 |u|<=3: %d, after %d ticks free diag movers outside or in gaps: %d movers in %d runs, mean cells %ld\n",hot,T,tot,withm,cells/max(hot,1));}
 if(m=="ctl"){P D=load("../B2/pat/diag.txt");int tot=0;for(int pm=0;pm<6;pm++)for(int fl=0;fl<8;fl++){St s;put(s,orient(D,pm,fl,fl&1?1:-1),60,60,60);St w;mt19937 r(fl);P p;for(int t=0;t<2;t++)for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++)if(((x+y+z+t)&1)==0)p.push_back({t,x,y,z,(int)(r()%7)-3});put(s,p,150,150,150);for(int t=0;t<40;t++)step(s);int k=0,d[8]={0};for(int t=0;t<5;t++){k+=freediag(s,d);step(s);}tot+=k;}printf("control: one diag far from a hot cloud, 48 cases, found %d\n",tot);}
 if(m=="cens"){ // random one-colour starts box X Y Z, max A, density, runs, seed
  int X=atoi(av[2]),Y=atoi(av[3]),Z=atoi(av[4]),A=atoi(av[5]);double p=atof(av[6]);int runs=atoi(av[7]);mt19937 r(atoi(av[8]));map<string,int> o;map<string,string> ex;int cold=0;
  for(int n=0;n<runs;n++){P q;for(int t=0;t<2;t++)for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++)if(((x+y+z+t)&1)==0&&r()%10000<p*10000){int v=1+r()%A;if(r()&1)v=-v;q.push_back({t,x,y,z,v});}if(q.empty())continue;St s;put(s,q,128,128,128);bool h=false;for(int t=0;t<60;t++){step(s);if(s.a.size()+s.b.size()>80){h=true;break;}}if(h)continue;cold++;
   for(auto&c:clumps(s)){int g[3],T,d[3],k;P w=rel(c,g);char b[80];if(motion(w,T,d,k)){int e[3]={abs(d[0]),abs(d[1]),abs(d[2])};sort(e,e+3);snprintf(b,80,"T%d shift %d %d %d",T,e[2],e[1],e[0]);}else snprintf(b,80,"unsettled");o[b]++;if(!ex.count(b))ex[b]=key(w);}}
  printf("random one-colour starts %dx%dx%d |u|<=%d density %.2f: %d, cold after 60 ticks %d; clumps:",X,Y,Z,A,p,runs,cold);for(auto&k:o)printf(" [%s]: %d;",k.first.c_str(),k.second);puts("");for(auto&k:o)if(k.first.find("shift 0 0 0")==string::npos&&k.first.find("T10 shift 2 2 2")==string::npos&&k.first!="unsettled")printf("   example %s: %s\n",k.first.c_str(),ex[k.first].c_str());}
}
