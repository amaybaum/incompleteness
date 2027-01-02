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

P colour(const P&p,int c){P q;for(auto&k:p)if(((k.x+k.y+k.z+k.t)&1)==c)q.push_back(k);return q;}
// shape table: key -> (phase, corner) of a freely running body, one full period
struct Tab{int T;int d[3];map<string,array<int,4>> k;map<string,array<int,4>> kn;};
P allc(const St&s){P a;for(auto&c:s.b)a.push_back({0,c.first&M,c.first>>B&M,c.first>>16&M,c.second});for(auto&c:s.a)a.push_back({1,c.first&M,c.first>>B&M,c.first>>16&M,c.second});return a;}
Tab table(const P&p){Tab t;int n;motion(p,t.T,t.d,n);St s;put(s,p,128,128,128);for(int f=0;f<t.T;f++){int o[3];string k=key(rel(allc(s),o));t.k[k]={f,o[0],o[1],o[2]};step(s);}return t;}
int main(int ac,char**av){ // target colour shots seed after cap [show]
 P T0=colour(load(av[1]),atoi(av[2])),Q0=load(av[3]);int shots=atoi(av[4]);mt19937 r(atoi(av[5]));int after=atoi(av[6]),cap=atoi(av[7]);int show=ac>8?atoi(av[8]):0;
 Tab t=table(T0);printf("target one colour: %zu cells in two slices, period %d shift %d %d %d\n",T0.size(),t.T,t.d[0],t.d[1],t.d[2]);
 // tables of the 48 x 2 turned shots, merged by key
 struct O{int dir[3],f,o[3];};map<string,O> sh;for(int pm=0;pm<6;pm++)for(int fl=0;fl<8;fl++)for(int sg=-1;sg<2;sg+=2){P q=orient(Q0,pm,fl,sg);Tab z=table(q);for(auto&e:z.k)sh[e.first]={{z.d[0],z.d[1],z.d[2]},e.second[0],{e.second[1],e.second[2],e.second[3]}};}
 vector<P> tp,qp;for(int i=0;i<t.T;i++)tp.push_back(phase(T0,i));Tab qt=table(Q0);for(int i=0;i<qt.T;i++)qp.push_back(phase(Q0,i));
 int hits=0,hot=0;map<string,int> out;map<string,string> ex;
 for(int n=0;n<shots;n++){int it=r()%t.T;P a=tp[it];int ip=r()%qt.T,pm=r()%6,fl=r()%8,sg=r()%2?1:-1;P b=orient(qp[ip],pm,fl,sg);P dv=orient(P{{0,qt.d[0],qt.d[1],qt.d[2],1}},pm,fl,1);int dp[3]={dv[0].x,dv[0].y,dv[0].z};double w[3],mw=0;for(int i=0;i<3;i++){w[i]=dp[i]/(double)qt.T-t.d[i]/(double)t.T;mw=max(mw,fabs(w[i]));}if(mw==0){n--;continue;}
  double t0=8/mw;int off[3];for(int i=0;i<3;i++)off[i]=lrint(-w[i]*t0)+(int)(r()%7)-3;if(((a[0].x+a[0].y+a[0].z+a[0].t)^(b[0].x+b[0].y+b[0].z+b[0].t+off[0]+off[1]+off[2]))&1)off[r()%3]+=1;
  St s,fa,fb;put(fa,a,128,128,128);put(fb,b,128+off[0],128+off[1],128+off[2]);s=fa;put(s,b,128+off[0],128+off[1],128+off[2]);if(s.a.size()+s.b.size()!=fa.a.size()+fa.b.size()+fb.a.size()+fb.b.size())continue;
  int end=(int)t0+after;bool h=false;for(int q=0;q<end;q++){step(s);if((int)(s.a.size()+s.b.size())>cap){h=true;break;}step(fa);step(fb);}if(h){hits++;hot++;continue;}
  bool ta=contains(s,fa),tb=contains(s,fb);if(ta&&tb&&s.a.size()==fa.a.size()+fb.a.size()&&s.b.size()==fa.b.size()+fb.b.size())continue;hits++;
  // where is the target now if free
  vector<string> parts;for(auto&c:clumps(s)){int o[3];P q=rel(c,o);string k=key(q);char bf[120];auto i=t.k.find(k);auto j=sh.find(k);
   if(i!=t.k.end()&&!(t.d[0]||t.d[1]||t.d[2])){int de=((i->second[0]-it-end)%t.T+t.T)%t.T;snprintf(bf,120,"TARGET%s",(!de&&o[0]==i->second[1]&&o[1]==i->second[2]&&o[2]==i->second[3])?" unchanged":(abs(sg8(o[0]-i->second[1]))+abs(sg8(o[1]-i->second[2]))+abs(sg8(o[2]-i->second[3]))?" DISPLACED":" same place, other phase"));if(show&&strstr(bf,"DISP")&&show-->0)printf(" ex displaced by %d %d %d, shot %+d%+d%+d phase %d/%d perm %d fl %d sg %d off %d %d %d\n",sg8(o[0]-i->second[1]),sg8(o[1]-i->second[2]),sg8(o[2]-i->second[3]),dp[0],dp[1],dp[2],it,ip,pm,fl,sg,off[0],off[1],off[2]);}
   else if(j!=sh.end()){int*d=j->second.dir;int same=0;for(int z=0;z<3;z++)same+=d[z]==dp[z];int st=0;for(int z=0;z<3;z++)st+=d[z]==t.d[z];bool tm=t.d[0]||t.d[1]||t.d[2];snprintf(bf,120,"mover[%s]",same==3?"as shot":(tm&&st==3)?"as target":same==2?"shot turned 1 axis":same==1?"shot turned 2 axes":"shot reversed");}
   else {int T,d[3],k2;if(motion(q,T,d,k2)){if(d[0]||d[1]||d[2])snprintf(bf,120,"other mover T%d",T);else snprintf(bf,120,"other rest");}else snprintf(bf,120,"unsettled");}parts.push_back(bf);}
  sort(parts.begin(),parts.end());string k=ta?"(target intact) ":"";k+=tb?"(shot untouched) ":"";for(auto&p:parts)k+=p+" + ";out[k]++;}
 int cold=hits-hot;printf("%s colour %s <- %s: shots %d hits %d hot %d (%.1f%%) cold %d\n",av[1],av[2],av[3],shots,hits,hot,100.*hot/max(1,hits),cold);vector<pair<int,string>> v;for(auto&o:out)v.push_back({o.second,o.first});sort(v.rbegin(),v.rend());for(size_t i=0;i<v.size()&&i<16;i++)printf("  %d x %s\n",v[i].first,v[i].second.c_str());}
