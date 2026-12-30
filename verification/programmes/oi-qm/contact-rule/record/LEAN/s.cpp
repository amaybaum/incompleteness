// all signed maps question -> question for the copy (question after written by questions before)
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <set>
#include <array>
#include <map>
using namespace std;
typedef array<int,3> T; // each entry: 2*q + (sign<0)
int Z1,sgn,both; int phi[15]; int L[9][3]; bool used[15]; int g[2][30]; long nodes=0; int memb[9];
int pr(int k,int l){return 6+3*k+l;}
bool good(const T&t){int ks=0;int s=0;for(int a:t){ks|=1<<(a>>1);s^=a&1;} if(__builtin_popcount(ks)<3)return false;
 for(int i=0;i<9;i++){int c=__builtin_popcount(ks&memb[i]); if(c==2)return false; if(c==3&&s)return false;} return true;}
int sw(int q){ if(q<3)return q+3; if(q<6)return q-3; int k=(q-6)/3,l=(q-6)%3; return pr(l,k);}
int ap(int*f,int a){int q=a>>1; if(f[q]<0)return -1; return f[q]^(a&1);}
int apsw(int a){int q=sw(a>>1); if(phi[q]<0)return -1; int r=phi[q]; return (sw(r>>1)*2+(r&1))^(a&1);}
bool ok(size_t&sz){ set<T> seen; vector<T> todo; for(auto&l:L){T t={2*l[0],2*l[1],2*l[2]}; seen.insert(t); todo.push_back(t);} 
 while(!todo.empty()){T t=todo.back();todo.pop_back(); for(int h=0;h<(both?4:3);h++){T u;bool d=true;for(int i=0;i<3;i++){int v=h<2?(g[h][t[i]]):(h==2?ap(phi,t[i]):apsw(t[i])); if(v<0){d=false;break;} u[i]=v;}
  if(!d)continue; if(seen.count(u))continue; if(!good(u))return false; seen.insert(u);todo.push_back(u);} } sz=seen.size(); return true;}
const char*nm[]={"x1","p1","y1","x2","p2","y2","xx","xp","xy","px","pp","py","yx","yp","yy"};
vector<int> order; int found=0;
int lim=60;
void rec(size_t i){nodes++; size_t z; if(i==order.size()){ok(z);found++; if(found<=lim){printf("%3zu ",z);for(int q=0;q<15;q++)printf("%s%s ",phi[q]&1?"-":"",nm[phi[q]>>1]);puts("");fflush(stdout);}return;}
 int bq=-1; vector<int> bv; for(int q:order)if(phi[q]<0){vector<int> w; for(int v=0;v<30;v++)if(!used[v>>1]){phi[q]=v;if(ok(z))w.push_back(v);phi[q]=-1; if(bq>=0&&w.size()>=bv.size())break;} if(bq<0||w.size()<bv.size()){bq=q;bv=w;} if(bv.size()<=1)break;}
 for(int v:bv){phi[bq]=v;used[v>>1]=1;rec(i+1);phi[bq]=-1;used[v>>1]=0;}}
int main(int c,char**v){Z1=atoi(v[1]);sgn=atoi(v[2]);both=atoi(v[3]);if(c>4)lim=atoi(v[4]);
 for(int k=0;k<3;k++)for(int l=0;l<3;l++){int i=3*k+l;L[i][0]=k;L[i][1]=3+l;L[i][2]=pr(k,l);memb[i]=1<<k|1<<(3+l)|1<<pr(k,l);}
 int ex[3]={1,0,2};int m=sgn<0;
 for(int q=0;q<15;q++)for(int s=0;s<2;s++){int k=q<3?q:(q<6?-1:(q-6)/3),l=q<3?-1:(q<6?q-3:(q-6)%3);
  int k2=k<0?-1:ex[k],l2=l<0?-1:ex[l]; auto id=[&](int a,int b){return a<0?3+b:(b<0?a:pr(a,b));};
  g[0][2*q+s]=2*id(k2,l)+(s^(m&&k==2)); g[1][2*q+s]=2*id(k,l2)+(s^(m&&l==2));}
 for(int q=0;q<15;q++)phi[q]=-1; auto fx=[&](int q,int r){phi[q]=2*r;used[r]=1;}; fx(0,0);fx(3,6);fx(6,3); if(Z1){fx(4,4);fx(1,10);fx(10,1);}
 int o[]={4,7,5,8,1,10,2,13,9,14,11,12}; for(int q:o)if(phi[q]<0)order.push_back(q);
 rec(0); printf("Z1=%d turn sign %d both directions %d: %d laws, %ld nodes\n",Z1,sgn,both,found,nodes);}
