// three alike cells: 16 sign choices of the exchange law, times 2 kinds of turn. Tests = word of acts, line, start, answers looked for.
#include <cstdio>
#include <vector>
#include <set>
#include <algorithm>
#include <array>
using namespace std;
struct Law{int q,e1,e2,u,v;}; // 1 = minus sign
struct S3{int a[3];int s;};
static int PI[4][4][2]={{{0,0},{1,1},{0,2},{1,3}},{{1,0},{0,1},{1,2},{0,3}},{{2,2},{3,3},{2,0},{3,1}},{{3,2},{2,3},{3,0},{2,1}}};
int sgn(const Law&L,int a,int b){ if(a==3&&(b==0||b==2))return L.e1; if(b==3&&(a==0||a==1))return L.e2; if((a==2&&b==1)||(a==3&&b==3))return L.u; if((a==3&&b==1)||(a==2&&b==3))return L.v; return 0;}
S3 act(const Law&L,int g,S3 x){ if(g<3){int k=x.a[g];x.a[g]=k==1?2:k==2?1:k; if(k==3)x.s^=L.q; return x;}
 static int I[6]={0,1,0,2,1,2},J[6]={1,0,2,0,2,1}; int i=I[g-3],j=J[g-3]; int a=x.a[i],b=x.a[j]; x.s^=sgn(L,a,b); x.a[i]=PI[a][b][0];x.a[j]=PI[a][b][1]; return x;}
int U[7][3]={{1,0,0},{0,1,0},{0,0,1},{1,1,0},{1,0,1},{0,1,1},{1,1,1}};
typedef array<S3,7> T;
bool neg(const T&t,int&st,int&g){for(st=0;st<27;st++){int k[3]={st/9+1,st/3%3+1,st%3+1};int v[7];bool any=false;for(int i=0;i<7;i++){v[i]=t[i].s?-1:1;for(int c=0;c<3;c++)if(t[i].a[c]&&t[i].a[c]!=k[c])v[i]=0;any|=v[i]!=0;}
 if(!any)continue; for(g=0;g<8;g++){int r=1;for(int i=0;i<7;i++){int p=0;for(int c=0;c<3;c++)p^=U[i][c]&(g>>c&1);r+=p?-v[i]:v[i];}if(r<0)return true;}}return false;}
T line(int m){int k[3]={m/9+1,m/3%3+1,m%3+1};T t;for(int i=0;i<7;i++){for(int c=0;c<3;c++)t[i].a[c]=U[i][c]*k[c];t[i].s=0;}return t;}
int main(){ vector<Law> A;for(int i=0;i<32;i++)A.push_back({i>>4&1,i>>3&1,i>>2&1,i>>1&1,i&1});
 struct Te{vector<int> w;int m,st,g;}; vector<Te> ts; auto hit=[&](const Law&L,const Te&t){T x=line(t.m);for(int h:t.w)for(auto&y:x)y=act(L,h,y);int k[3]={t.st/9+1,t.st/3%3+1,t.st%3+1};int r=1;for(int i=0;i<7;i++){int v=x[i].s?-1:1;for(int c=0;c<3;c++)if(x[i].a[c]&&x[i].a[c]!=k[c])v=0;int p=0;for(int c=0;c<3;c++)p^=U[i][c]&(t.g>>c&1);r+=p?-v:v;}return r<0;};
 for(auto&L:A){bool k=false;for(auto&t:ts)if(hit(L,t)){k=true;break;} if(k)continue; bool f=false;
  for(int n=1;n<=4&&!f;n++){int N=1;for(int i=0;i<n;i++)N*=9;for(int c=0;c<N&&!f;c++){vector<int> w;int x=c;for(int i=0;i<n;i++){w.push_back(x%9);x/=9;}
   for(int m=0;m<27&&!f;m++){T y=line(m);for(int h:w)for(auto&z:y)z=act(L,h,z);int st,g;if(neg(y,st,g)){ts.push_back({w,m,st,g});f=true;}}}}
  if(!f){ // closure
   auto key=[&](const T&t){array<int,7> a;for(int i=0;i<7;i++)a[i]=t[i].a[0]*32+t[i].a[1]*8+t[i].a[2]*2+t[i].s;sort(a.begin(),a.end());return a;};
   set<array<int,7>> seen;vector<T> todo;for(int m=0;m<27;m++){todo.push_back(line(m));seen.insert(key(todo.back()));}bool bad=false;
   for(size_t i=0;i<todo.size()&&!bad;i++){int st,g;if(neg(todo[i],st,g)){bad=true;break;}for(int h=0;h<9;h++){T u=todo[i];for(auto&z:u)z=act(L,h,z);if(seen.insert(key(u)).second)todo.push_back(u);}}
   printf("LAW q%d e1%d e2%d u%d v%d: %s, %zu tables\n",L.q,L.e1,L.e2,L.u,L.v,bad?"negative chance in closure":"closed, no negative chance",todo.size());}}
 for(auto&t:ts){printf("([");for(size_t i=0;i<t.w.size();i++)printf("%s%d",i?",":"",t.w[i]);printf("],%d,%d,%d), ",t.m,t.st,t.g);}puts("");}
