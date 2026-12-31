// two gliders (1,1,1)/5 meeting in flat space (q=8, value 3, true rule mod q): random impact parameters, all relative directions, both signs, all phases
#include <cstdio>
#include <cstdlib>
#include <map>
#include <array>
#include <vector>
#include <random>
#include <set>
using namespace std; typedef array<int,3> V; typedef map<V,int> F; int q=8,c0=3;
int R(int m){return m+1>=0?(m+1)/3:-((-(m+1)+2)/3);}
F step(const F&p,const F&c){F m; for(auto&u:c)for(int a=0;a<3;a++)for(int s:{1,-1}){V v=u.first;v[a]+=s;m[v]+=u.second;} for(auto&u:p)m[u.first]+=0;
 F n;for(auto&u:m){auto it=p.find(u.first);int pv=it==p.end()?0:it->second;int x=((R(6*c0+u.second)-(c0+pv))%q+q)%q-c0;if(x)n[u.first]=x;}return n;}
void add(F&f,const F&g,V o,V s,int sg){for(auto&u:g){V v;for(int i=0;i<3;i++)v[i]=o[i]+s[i]*u.first[i];int x=f[v]+sg*u.second;if(x)f[v]=x;else f.erase(v);}}
int main(int ac,char**av){int n=atoi(av[1]);mt19937 r(atoi(av[2]));F g[11];g[0][{-1,0,0}]=g[0][{0,-1,0}]=g[0][{0,0,-1}]=-1;g[1][{0,0,0}]=-2;for(int i=2;i<11;i++)g[i]=step(g[i-2],g[i-1]);
 {F t;add(t,g[0],{2,2,2},{1,1,1},1);printf("control: glider returns after 10 ticks shifted by (2,2,2): %s\n",t==g[10]?"yes":"NO");}
 map<string,int> tab[4]; for(int k=0;k<n;){V s2;for(int&x:s2)x=r()&1?1:-1; int neg=(s2[0]<0)+(s2[1]<0)+(s2[2]<0); if(!neg)continue; int ph=r()%9,sg=r()&1?1:-1; V m;for(int&x:m)x=int(r()%9)-4;
  V o;for(int i=0;i<3;i++)o[i]=m[i]+(s2[i]>0?0:12); // approaches along the reversed axes
  F p,c;add(p,g[0],{0,0,0},{1,1,1},1);add(c,g[1],{0,0,0},{1,1,1},1);F a=p,b=c,a2,b2;add(p,g[ph],o,s2,sg);add(c,g[ph+1],o,s2,sg);add(a2,g[ph],o,s2,sg);add(b2,g[ph+1],o,s2,sg);
  bool inter=false;string res="";int T=160;
  for(int t=0;t<T;t++){F x=step(p,c);p=c;c=x;x=step(a,b);a=b;b=x;x=step(a2,b2);a2=b2;b2=x; if(!inter){F u=b;add(u,b2,{0,0,0},{1,1,1},1);if(u!=c)inter=true;else if(t>90)break;} if(c.size()>150){res="more than 150 cells";break;}}
  if(!inter){k++;tab[neg]["no contact"]++;continue;} k++;
  if(res==""){ F x=c,xp=p; F f=c,fp=p; for(int i=0;i<10;i++){F y=step(xp,x);xp=x;x=y;} // clusters over both slices
    set<V> cells;for(auto&u:f)cells.insert(u.first);for(auto&u:fp)cells.insert(u.first);int gl=0,other=0;
    while(cells.size()){vector<V> st{*cells.begin()};cells.erase(cells.begin());vector<V> cl;while(st.size()){V v=st.back();st.pop_back();cl.push_back(v);for(int dx=-3;dx<=3;dx++)for(int dy=-3;dy<=3;dy++)for(int dz=-3;dz<=3;dz++){V w{v[0]+dx,v[1]+dy,v[2]+dz};if(cells.erase(w))st.push_back(w);}}
      bool ok=false;for(int d=0;d<8&&!ok;d++){V s{d&1?2:-2,d&2?2:-2,d&4?2:-2};ok=true;for(V v:cl){V w{v[0]+s[0],v[1]+s[1],v[2]+s[2]};int e=f.count(v)?f[v]:0,h=fp.count(v)?fp[v]:0;if((x.count(w)?x[w]:0)!=e||(xp.count(w)?xp[w]:0)!=h){ok=false;break;}}}
      ok?gl++:other++;}
    char z[60];sprintf(z,"%d gliders, %s",gl,other?"something else left":"nothing else");res=z;}
  tab[neg][res]++;}
 for(int i=1;i<4;i++){printf("%d components reversed:\n",i);for(auto&u:tab[i])printf("   %-40s %d\n",u.first.c_str(),u.second);}}
