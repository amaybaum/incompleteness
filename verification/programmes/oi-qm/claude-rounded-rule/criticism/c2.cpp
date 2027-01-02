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
int main(int ac,char**av){string m=av[1];
 if(m=="dist"){ // file, layer, ticks..., all single changes +-1 own colour, layers
  P p=load(av[2]);int lay=atoi(av[3]);int lo[3]={99,99,99},hi[3]={-99,-99,-99};for(auto&c:p){int k[3]={c.x,c.y,c.z};for(int i=0;i<3;i++){lo[i]=min(lo[i],k[i]);hi[i]=max(hi[i],k[i]);}}
  int par=(p[0].x+p[0].y+p[0].z+p[0].t)&1;int n=0,in=0;int tt[4]={60,120,180,240};int ok[4]={0},okin[4]={0},cold[4]={0};int maxT=atoi(av[4]);
  for(int t=0;t<2;t++)for(int x=lo[0]-lay;x<=hi[0]+lay;x++)for(int y=lo[1]-lay;y<=hi[1]+lay;y++)for(int z=lo[2]-lay;z<=hi[2]+lay;z++){if(((x+y+z+t)&1)!=par)continue;bool inside=x>=lo[0]&&x<=hi[0]&&y>=lo[1]&&y<=hi[1]&&z>=lo[2]&&z<=hi[2];
   for(int v=-1;v<=1;v+=2){St s,f;put(f,p,128,128,128);s=f;put(s,P{{t,x,y,z,v}},128,128,128);n++;in+=inside;for(int q=0,k=0;k<4&&tt[k]<=maxT;k++){for(;q<tt[k];q++){step(s);step(f);}bool c=contains(s,f);ok[k]+=c;okin[k]+=c&&inside;cold[k]+=s.a.size()+s.b.size()<200;}}}
  printf("%s layer %d changes %d (inside %d):",av[2],lay,n,in);for(int k=0;k<4&&tt[k]<=maxT;k++)printf(" t%d intact %d (%.0f%%) inside %d all cold %d;",tt[k],ok[k],100.*ok[k]/n,okin[k],cold[k]);puts("");}
 if(m=="coll"){ // target, projectile, shots, seed, distance, ticks after
  P T0=load(av[2]),Q0=load(av[3]);int shots=atoi(av[4]);mt19937 r(atoi(av[5]));int D=atoi(av[6]),after=atoi(av[7]);const int cap=atoi(av[8]);
  int TT,dT[3],PT,dP[3],nn;motion(T0,TT,dT,nn);motion(Q0,PT,dP,nn);printf("target period %d shift %d %d %d; shot period %d shift %d %d %d\n",TT,dT[0],dT[1],dT[2],PT,dP[0],dP[1],dP[2]);
  vector<P> tp,qp;for(int i=0;i<TT;i++)tp.push_back(phase(T0,i));for(int i=0;i<PT;i++)qp.push_back(phase(Q0,i));
  int hits=0,hot=0,coldn=0;map<string,int> out;map<string,string> ex;
  for(int n=0;n<shots;n++){int it=r()%TT;P a=tp[it];int ip=r()%PT,pm=r()%6,fl=r()%8,sg=r()%2?1:-1;P b=orient(qp[ip],pm,fl,sg);P dv=orient(P{{0,dP[0],dP[1],dP[2],1}},pm,fl,1);double vb[3]={dv[0].x/(double)PT,dv[0].y/(double)PT,dv[0].z/(double)PT},va[3]={dT[0]/(double)TT,dT[1]/(double)TT,dT[2]/(double)TT};
   double w[3],mw=0;for(int i=0;i<3;i++){w[i]=vb[i]-va[i];mw=max(mw,fabs(w[i]));}if(mw==0){n--;continue;}double t0=D/mw;int off[3];for(int i=0;i<3;i++)off[i]=lrint(-w[i]*t0)+(int)(r()%7)-3;
   if(((a[0].x+a[0].y+a[0].z+a[0].t)^(b[0].x+b[0].y+b[0].z+b[0].t+off[0]+off[1]+off[2]))&1)off[r()%3]+=1;
   St s,fa,fb;put(fa,a,128,128,128);put(fb,b,128+off[0],128+off[1],128+off[2]);s=fa;put(s,b,128+off[0],128+off[1],128+off[2]);if(s.a.size()+s.b.size()!=fa.a.size()+fa.b.size()+fb.a.size()+fb.b.size())continue;
   int end=(int)(t0+after);bool h=false;int t=0;for(;t<end;t++){step(s);if((int)(s.a.size()+s.b.size())>cap){h=true;break;}step(fa);step(fb);}
   if(h){hits++;hot++;continue;}
   St u;map<i32,int>A,BB;for(auto*z:{&fa,&fb}){for(auto&c:z->a)A[c.first]+=c.second;for(auto&c:z->b)BB[c.first]+=c.second;}for(auto&c:A)if(c.second)u.a.push_back(c);for(auto&c:BB)if(c.second)u.b.push_back(c);St cs=canon(s);if(cs.a==u.a&&cs.b==u.b)continue;hits++;coldn++;
   vector<string> parts;bool ta=contains(s,fa),tb=contains(s,fb);for(auto&c:clumps(s)){int o[3];P q=rel(c,o);int T,d[3],k;char bf[99];if(motion(q,T,d,k)){int ad=abs(d[0])+abs(d[1])+abs(d[2]);snprintf(bf,99,ad?"mover(T%d %+d%+d%+d)":"rest(T%d,%d cells)",T,ad?d[0]:k,d[1],d[2]);}else snprintf(bf,99,"unsettled(%d cells)",k);parts.push_back(bf);}
   sort(parts.begin(),parts.end());char hd[120];snprintf(hd,120,"%s%s",ta?"target intact ":"",tb?"shot intact ":"");string k=hd;k+="| ";for(auto&p:parts)k+=p+" ";snprintf(hd,120," [shot dir %d%d%d]",dv[0].x,dv[0].y,dv[0].z);k+=hd;out[k]++;
   if(ac>9){printf("EX n%d tphase %d pphase %d perm %d fl %d sg %d off %d %d %d :: %s\n",n,it,ip,pm,fl,sg,off[0],off[1],off[2],k.c_str());}}
  printf("%s <- %s: shots %d hits %d hot %d (%.1f%%) cold %d, kinds %zu\n",av[2],av[3],shots,hits,hot,100.*hot/max(hits,1),coldn,out.size());vector<pair<int,string>> v;for(auto&o:out)v.push_back({o.second,o.first});sort(v.rbegin(),v.rend());for(size_t i=0;i<v.size()&&i<25;i++)printf("  %d x %s\n",v[i].first,v[i].second.c_str());}
}
