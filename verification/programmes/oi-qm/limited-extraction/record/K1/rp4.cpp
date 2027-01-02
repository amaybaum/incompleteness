// K1: rule R' written from the text of M2/REPAIR.md + CROSS.md (rule R)
#include <bits/stdc++.h>
using namespace std; typedef array<int,2> V; int C=3; bool nosig=false; int opened,closed_,pairf;
const V A[2]={{5,0},{0,5}}; struct Q{V z,r,l,sg;int h,f,b,a;bool operator==(const Q&o)const{return z==o.z&&r==o.r&&l==o.l&&sg==o.sg&&h==o.h&&f==o.f&&b==o.b&&a==o.a;}}; typedef vector<Q> S; // sg,a belong to the bond i->f
Q loose(V z,V v,int h=0){Q q;q.z=z;q.h=h;q.f=q.b=-1;q.a=0;q.sg={0,0};for(int d=0;d<2;d++){int p=v[d]&1;q.r[d]=(v[d]-p)/2;q.l[d]=(v[d]+p)/2;}return q;}
int st(const S&w,int i,int d){int j=w[i].f;return w[j].z[d]-w[i].z[d]-A[w[i].a][d];}
map<V,vector<int>> sites(const S&w){map<V,vector<int>>m;for(int i=0;i<(int)w.size();i++)m[w[i].z].push_back(i);return m;}
void contact(S&w){auto m=sites(w);struct Sl{int*r[2],*l[2];int bi;int who;};struct J{Sl s[2];};vector<J>jb;
 for(auto&e:m){auto&g=e.second;if(g.size()!=2||w[g[0]].f==g[1]||w[g[1]].f==g[0])continue;J x;bool ok=true;
  for(int k=0;k<2;k++){int i=g[k];Sl&s=x.s[k];s.who=i;for(int d=0;d<2;d++){if(w[i].b>=0){s.r[d]=&w[i].r[d];s.l[d]=&w[w[i].b].l[d];s.bi=w[i].b;}
    else if(w[i].f>=0){if(m[w[w[i].f].z].size()!=1)ok=false;s.r[d]=&w[w[i].f].r[d];s.l[d]=&w[i].l[d];s.bi=i;}else{s.r[d]=&w[i].r[d];s.l[d]=&w[i].l[d];s.bi=-1;}}}
  if(ok)jb.push_back(x);}
 for(auto&x:jb)for(int d=0;d<2;d++){int u[2],D[2],nr[2],nl[2],nD[2];bool low=true;for(int k=0;k<2;k++){u[k]=*x.s[k].r[d]+*x.s[k].l[d];D[k]=*x.s[k].l[d]-*x.s[k].r[d];int t=x.s[k].bi<0?D[k]:st(w,x.s[k].bi,d);low&=(t==0||t==1);}
  bool odd=(u[0]-u[1])&1;if(odd&&!low)continue;bool ok=true;
  for(int k=0;k<2;k++){int U=u[1-k];nD[k]=D[k];if(odd){if(x.s[k].bi<0)nD[k]=1-D[k];else{int s=st(w,x.s[k].bi,d),sg=w[x.s[k].bi].sg[d];nD[k]=s-(1-sg);}}nl[k]=(U+nD[k])/2;nr[k]=(U-nD[k])/2;if(abs(nl[k])>C||abs(nr[k])>C)ok=false;}
  if(!ok)continue;for(int k=0;k<2;k++){*x.s[k].l[d]=nl[k];*x.s[k].r[d]=nr[k];if(odd&&x.s[k].bi>=0&&!nosig)w[x.s[k].bi].sg[d]^=1;}}}
struct Cl{int a;V s;int i,j;};
void flips(S&w,bool rev){auto m=sites(w);vector<int>al;for(auto&e:m)if(e.second.size()==1)al.push_back(e.second[0]);vector<Cl>c;
 for(int i:al)for(int j:al)if(i!=j)for(int a=0;a<2;a++){V s={w[j].z[0]-w[i].z[0]-A[a][0],w[j].z[1]-w[i].z[1]-A[a][1]};if(abs(s[0])<=2*C+1&&abs(s[1])<=2*C+1&&max(abs(s[0]),abs(s[1]))>1)c.push_back({a,s,i,j});}
 sort(c.begin(),c.end(),[](const Cl&x,const Cl&y){return tie(x.a,x.s,x.i)<tie(y.a,y.s,y.i);});if(rev)reverse(c.begin(),c.end());
 for(auto&k:c){Q&I=w[k.i],&J=w[k.j];V T,g,D,o;int W2=0;for(int d=0;d<2;d++){T[d]=I.l[d]+J.r[d];g[d]=(k.s[d]-T[d])&1;D[d]=k.s[d]-g[d];int p=T[d]&1;o[d]=p?(k.s[d]>=0?1:-1):0;W2+=D[d]*D[d]-p;}int W=W2/2-3;if(W<0)continue;
  if(I.f==k.j&&I.a==k.a){for(int d=0;d<2;d++){I.l[d]=(T[d]+o[d])/2;J.r[d]=(T[d]-o[d])/2;}I.h+=W;I.f=J.b=-1;I.sg={0,0};I.a=0;opened++;}
  else if(I.f<0&&J.b<0&&I.h>=W){bool ok=true;for(int d=0;d<2;d++)ok&=I.l[d]-J.r[d]==o[d]&&abs(T[d]+D[d])<=2*C&&abs(T[d]-D[d])<=2*C;if(!ok)continue;for(int d=0;d<2;d++){I.l[d]=(T[d]+D[d])/2;J.r[d]=(T[d]-D[d])/2;}I.h-=W;I.f=k.j;J.b=k.i;I.a=k.a;I.sg=g;closed_++;}}}
void pairs(S&w,bool rev){auto m=sites(w);vector<Cl>c;for(auto&e:m)if(e.second.size()==1)for(auto&e2:m)if(e2.second.size()==1){int i=e.second[0],j=e2.second[0];if(i==j)continue;for(int a=0;a<2;a++){V s={w[j].z[0]-w[i].z[0]-A[a][0],w[j].z[1]-w[i].z[1]-A[a][1]};
   if(s[0]<0||s[0]>1||s[1]<0||s[1]>1)continue;V d={w[j].z[0]-w[i].z[0],w[j].z[1]-w[i].z[1]};if(m.count({w[i].z[0]-d[0],w[i].z[1]-d[1]})||m.count({w[j].z[0]+d[0],w[j].z[1]+d[1]}))continue;c.push_back({a,s,i,j});}}
 sort(c.begin(),c.end(),[](const Cl&x,const Cl&y){return tie(x.a,x.s,x.i)<tie(y.a,y.s,y.i);});if(rev)reverse(c.begin(),c.end());
 for(auto&k:c){Q&I=w[k.i],&J=w[k.j];if(I.b>=0||J.f>=0)continue;bool cl=I.f==k.j&&I.a==k.a;if(!cl&&(I.f>=0||J.b>=0))continue;V u;for(int d=0;d<2;d++)u[d]=I.r[d]+I.l[d]+J.r[d]+J.l[d];if((u[0]!=0)==(u[1]!=0))continue;int e=u[0]?0:1,U=u[e];if(abs(U)<5)continue;
  V v1={0,0},v2={0,0};if(U&1){v1[e]=(U-1)/2;v2[e]=(U+1)/2;}else{v1[e]=U/2-1;v2[e]=U/2+1;}Q o1=loose(I.z,v1),o2=loose(J.z,v2);
  V g,D,cl1={0,0},cr2={0,0};for(int d=0;d<2;d++){g[d]=(k.s[d]-u[d])&1;D[d]=k.s[d]-g[d];}cl1[e]=(U+D[e])/2;cr2[e]=(U-D[e])/2;if(abs(cl1[e])>C||abs(cr2[e])>C||max({abs(o1.r[e]),abs(o1.l[e]),abs(o2.r[e]),abs(o2.l[e])})>C)continue;
  auto sq=[](V a){return a[0]*a[0]+a[1]*a[1];};int W=sq(cl1)+sq(cr2)-sq(o1.r)-sq(o1.l)-sq(o2.r)-sq(o2.l)-3;if(W<0)continue;
  if(cl){if(I.r!=V{0,0}||J.l!=V{0,0}||I.l!=cl1||J.r!=cr2||I.sg!=g)continue;I.r=o1.r;I.l=o1.l;J.r=o2.r;J.l=o2.l;I.h+=W;I.f=J.b=-1;I.sg={0,0};I.a=0;pairf++;opened++;}
  else{if(I.r!=o1.r||I.l!=o1.l||J.r!=o2.r||J.l!=o2.l||I.h<W)continue;I.r={0,0};J.l={0,0};I.l=cl1;J.r=cr2;I.h-=W;I.f=k.j;J.b=k.i;I.a=k.a;I.sg=g;pairf++;closed_++;}}}
void mv(S&w){S o=w;int n=w.size();for(int i=0;i<n;i++){for(int d=0;d<2;d++)w[i].z[d]+=o[i].r[d]+o[i].l[d];if(o[i].f<0&&o[i].b<0)continue;w[i].r=o[i].b>=0?o[o[i].b].r:o[i].l;w[i].l=o[i].f>=0?o[o[i].f].l:o[i].r;}}
void um(S&w){S o=w;int n=w.size();for(int i=0;i<n;i++){if(o[i].f>=0||o[i].b>=0){w[i].r=o[i].f>=0?o[o[i].f].r:o[i].l;w[i].l=o[i].b>=0?o[o[i].b].l:o[i].r;}}for(int i=0;i<n;i++)for(int d=0;d<2;d++)w[i].z[d]-=w[i].r[d]+w[i].l[d];}
void step(S&w){contact(w);flips(w,false);pairs(w,false);mv(w);} void back(S&w){um(w);pairs(w,true);flips(w,true);contact(w);}
array<int,3> EP(const S&w){array<int,3>e={0,0,0};for(auto&q:w){for(int d=0;d<2;d++){e[0]+=q.r[d]*q.r[d]+q.l[d]*q.l[d];e[1+d]+=q.r[d]+q.l[d];}e[0]+=q.h-(q.f>=0?3:0);}return e;}
bool law(const S&w){for(int i=0;i<(int)w.size();i++){if(w[i].f>=0)for(int d=0;d<2;d++)if(st(w,i,d)!=w[i].sg[d]+w[i].l[d]-w[w[i].f].r[d])return false;for(int d=0;d<2;d++)if(max(abs(w[i].r[d]),abs(w[i].l[d]))>C)return false;if(w[i].h<0)return false;}return true;}
void bond(S&w,int i,int j,int a,V g){w[i].f=j;w[j].b=i;w[i].a=a;w[i].sg=g;for(int d=0;d<2;d++)w[j].z[d]=w[i].z[d]+A[a][d]+g[d]+w[i].l[d]-w[j].r[d];}
S cold(int N,int code){S w;for(int i=0;i<N;i++)w.push_back(loose({0,0},{0,0}));for(int i=0;i+1<N;i++){int c=code>>(3*i)&7;bond(w,i,i+1,c&1,{c>>1&1,c>>2&1});}return w;}
int main(){C=3;map<string,array<int,5>>g;string ex;for(int N=2;N<=3;N++)for(int code=0;code<(1<<(3*(N-1)));code++)for(int at=0;at<N;at++)for(int v=-3;v<=3;v++)for(int u=-3;u<=3;u++)if(v||u){
  S w=cold(N,code);w.push_back(loose({w[at].z[0]-30*v,w[at].z[1]-30*u},{v,u}));opened=0;S b0=w;bool stop=false,again=false;int late=0;for(int t=0;t<150;t++){step(w);bool m=w[N].r!=V{0,0}||w[N].l!=V{0,0};if(!m)stop=true;else if(stop){again=true;late=t;}}
  int A=max(abs(v),abs(u)),B=min(abs(v),abs(u));auto&q=g["("+to_string(A)+","+to_string(B)+")"];q[0]++;q[1]+=stop;q[2]+=again;q[3]+=opened>0;q[4]+=(w[N].r!=V{0,0}||w[N].l!=V{0,0})&&stop;
  if(opened&&ex.empty()){char c[200];sprintf(c,"N=%d shape %d struck %d v=(%d,%d)",N,code,at,v,u);ex=c;}
  if(again&&ex.size()<400&&!opened&&g.count("p")==0&&A==1&&B==0){g["p"];printf("pushed again, example: N=%d shape %d struck %d v=(%d,%d), last motion of the loose one at step %d of 150\n",N,code,at,v,u,late);}}
 for(auto&k:g)if(k.first!="p")printf("approach from 30 steps away, speeds %s: %d, stopped %d, pushed again later %d, bond opened %d, loose one moving at step 150: %d\n",k.first.c_str(),k.second[0],k.second[1],k.second[2],k.second[3],k.second[4]);printf("first opening: %s\n",ex.c_str());
 S w=cold(2,0);w.push_back(loose({w[0].z[0]-30*3,w[0].z[1]-30*3},{3,3}));for(int t=0;t<36;t++){opened=0;step(w);if(t>27&&t<34){printf(" t%d",t+1);for(auto&q:w)printf(" (%d,%d)%s",q.z[0],q.z[1],q.f>=0?"-":"");printf(" heat %d%s\n",w[0].h+w[1].h+w[2].h,opened?"  OPENS":"");}}}
