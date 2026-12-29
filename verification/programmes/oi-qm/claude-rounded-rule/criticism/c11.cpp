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

double eball(const St&s,double cx,double cy,double cz,double r,map<i32,int>&A,map<i32,int>&BB){double e=0;auto in=[&](i32 c){double x=sg8((c&M)-128)+128-cx,y=sg8((c>>B&M)-128)+128-cy,z=sg8((c>>16&M)-128)+128-cz;return x*x+y*y+z*z<=r*r;};for(auto&c:s.a)if(in(c.first)){e+=c.second*c.second;int S=0;for(int d=0;d<6;d++){auto i=BB.find(add(c.first,d));if(i!=BB.end())S+=i->second;}e-=c.second*S/3.;}for(auto&c:s.b)if(in(c.first))e+=c.second*c.second;return e;}
int main(int ac,char**av){ // diag target survival at t0+11, t0+36, t0+100 (exact mover of the same direction still there?)
 P D=load("../B2/pat/diag.txt");mt19937 r(atoi(av[1]));int shots=atoi(av[2]);double R=atof(av[3]);vector<P> ph;for(int i=0;i<10;i++)ph.push_back(phase(D,i));int hits=0,ok[2]={0},ex[2]={0},free0=0;
 for(int n=0;n<shots;n++){int it=r()%10,ip=r()%10,pm=r()%6,fl=r()%8,sg=r()%2?1:-1;P a=ph[it],b=orient(ph[ip],pm,fl,sg);P dv=orient(P{{0,-2,-2,-2,1}},pm,fl,1);double w[3]={dv[0].x/10.+.2,dv[0].y/10.+.2,dv[0].z/10.+.2};if(fabs(w[0])+fabs(w[1])+fabs(w[2])<.1)continue;double t0=8/.4;int off[3];for(int i=0;i<3;i++)off[i]=lrint(-w[i]*t0)+(int)(r()%7)-3;
  if(((a[0].x+a[0].y+a[0].z+a[0].t)^(b[0].x+b[0].y+b[0].z+b[0].t+off[0]+off[1]+off[2]))&1)off[r()%3]+=1;
  St s,fa,fb;put(fa,a,128,128,128);put(fb,b,128+off[0],128+off[1],128+off[2]);s=fa;put(s,b,128+off[0],128+off[1],128+off[2]);double cx=0,cy=0,cz=0;for(auto&c:a){cx+=c.x;cy+=c.y;cz+=c.z;}cx/=a.size();cy/=a.size();cz/=a.size();
  int tt[2]={31,56};int k0[2]={0,0},e0[2]={0,0};bool hit=false;int q=0;for(int k=0;k<2;k++){for(;q<tt[k];q++){step(s);step(fa);step(fb);}
   if(!k){hit=!(contains(s,fa)&&contains(s,fb)&&s.a.size()==fa.a.size()+fb.a.size()&&s.b.size()==fa.b.size()+fb.b.size());if(!hit)break;}
   map<i32,int>A(s.a.begin(),s.a.end()),BB(s.b.begin(),s.b.end());e0[k]=contains(s,fa);for(int f=5;f<=15&&!k0[k];f++)for(int x=-2;x<=2&&!k0[k];x++)for(int y=-2;y<=2&&!k0[k];y++)for(int z=-2;z<=2;z++){double g=-.2*tt[k]*f/10;double e=eball(s,128+cx+g+x,128+cy+g+y,128+cz+g+z,R,A,BB);if(e<2.5)continue;if(e>=eball(s,128+cx+g+x,128+cy+g+y,128+cz+g+z,2*R,A,BB)/2){k0[k]=1;break;}}}
  if(!hit)continue;hits++;for(int k=0;k<2;k++){ok[k]+=k0[k];ex[k]+=e0[k];}}
 printf("diag<-diag own shots: hits %d; energy rule passed at 3 crossings %d (%.0f%%), at 10: %d (%.0f%%); exactly intact %d (%.0f%%), %d (%.0f%%)\n",hits,ok[0],100.*ok[0]/hits,ok[1],100.*ok[1]/hits,ex[0],100.*ex[0]/hits,ex[1],100.*ex[1]/hits);}
