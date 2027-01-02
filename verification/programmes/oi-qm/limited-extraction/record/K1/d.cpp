// K1: Theorem F for bits, own certificate: primitive group with a cycle of prime length p<=13 on 16 points contains all even permutations (Jordan 1873)
#include <bits/stdc++.h>
using namespace std; typedef array<uint8_t,16> P; int w(int a,int b){auto g=[](int v,int i){return v>>i&1;};return (g(a,0)&g(b,1))^(g(a,1)&g(b,0))^(g(a,2)&g(b,3))^(g(a,3)&g(b,2));}
P mul(const P&a,const P&b){P c;for(int i=0;i<16;i++)c[i]=b[a[i]];return c;}
bool aff(const P&g){for(int a=0;a<16;a++)for(int b=0;b<16;b++)if((g[a]^g[b]^g[0])!=g[a^b])return false;return true;}
bool symp(const P&g){for(int a=0;a<16;a++)for(int b=0;b<16;b++)if(w(g[a]^g[0],g[b]^g[0])!=w(a,b))return false;return true;}
int pcycle(const P&g){int cnt[17]={0};bool s[16]={0};for(int i=0;i<16;i++)if(!s[i]){int l=0,j=i;while(!s[j]){s[j]=1;j=g[j];l++;}cnt[l]++;}
 for(int p:{5,7,11,13}){int c=0,o=0;for(int l=1;l<=16;l++)if(l%p==0){c+=cnt[l];if(l==p)o=1;}if(c==1&&o)return p;}return 0;} // a power is a single p-cycle
size_t clos(const vector<P>&gen,const P&t,bool&has){set<P>S;P e;iota(e.begin(),e.end(),0);vector<P>q{e};S.insert(e);for(size_t i=0;i<q.size();i++)for(auto&g:gen){P n=mul(q[i],g);if(S.insert(n).second)q.push_back(n);}has=S.count(t);return S.size();}
int main(){auto mk=[](auto f){P g;for(int s=0;s<16;s++){int x=s&1,p=s>>1&1,y=s>>2&1,q=s>>3&1;f(x,p,y,q);g[s]=x|p<<1|y<<2|q<<3;}return g;};
 P gentle=mk([](int&x,int&p,int&y,int&q){y^=x;}),gentlep=mk([](int&x,int&p,int&y,int&q){y^=p;});
 vector<P>gen={mk([](int&x,int&p,int&y,int&q){swap(x,p);}),mk([](int&x,int&p,int&y,int&q){swap(y,q);}),mk([](int&x,int&p,int&y,int&q){y^=x;p^=q;}),mk([](int&x,int&p,int&y,int&q){swap(x,y);swap(p,q);})};
 vector<P>sh;for(int i=0;i<4;i++){P g;for(int s=0;s<16;s++)g[s]=s^(1<<i);sh.push_back(g);}
 bool h;size_t n=clos(gen,gentle,h);printf("offered linear group %zu, has gentle contact: %d\n",n,h);
 // primitive: translations + a linear group whose orbits on nonzero vectors can't be put together to an invariant subspace (1, 3 or 7 vectors)
 {set<int>left;for(int i=1;i<16;i++)left.insert(i);printf("orbits on nonzero differences:");while(!left.empty()){set<int>o{*left.begin()};for(int r=0;r<16;r++)for(int v:vector<int>(o.begin(),o.end()))for(auto&g:gen)o.insert(g[v]);printf(" %zu",o.size());for(int v:o)left.erase(v);}puts(" (no union has 1, 3 or 7 elements => primitive)");}
 mt19937 R(1);int na=0,cert=0,fail=0,as=0,an=0,ang=0;map<size_t,int>sz;map<int,int>pc;
 vector<int>pm{0,1,2,3};do{if(is_sorted(pm.begin(),pm.end()))continue;for(int f=0;f<256;f++){P g;for(int s=0;s<16;s++){int x=s&1,p=s>>1&1,c=s>>2;int c2=x?pm[c]:c;g[s]=x|((p^(f>>(x|c<<1)&1))<<1)|c2<<2;}
  vector<P>a=gen;a.insert(a.end(),sh.begin(),sh.end());
  if(!aff(g)){na++;a.push_back(g);P t=g;int ok=0;for(int i=0;i<20000&&!ok;i++){t=mul(t,a[R()%a.size()]);ok=pcycle(t);}if(ok)cert++,pc[ok]++;else fail++;}
  else {P l;for(int s=0;s<16;s++)l[s]=g[s]^g[0];if(symp(g)){as++;}else{an++;vector<P>b=gen;b.push_back(l);bool h1;size_t z=clos(b,gentle,h1);bool h2;if(an<=3)clos(b,gentlep,h2);else h2=h1;sz[z]++;if(h1&&h2)ang++;}}}
 }while(next_permutation(pm.begin(),pm.end()));
 printf("not affine %d, certified to contain all even permutations %d, not certified %d\naffine, pairing kept %d; affine, pairing broken %d of which contain gentle contact %d; group sizes:",na,cert,fail,as,an,ang);for(auto&z:sz)printf(" %zu(x%d)",z.first,z.second);puts("");
 // control: the certificate must never appear in the offered affine group (translations+Sp): any p-cycle there would be false
 P t=gen[0];int bad=0;vector<P>a=gen;a.insert(a.end(),sh.begin(),sh.end());for(int i=0;i<200000;i++){t=mul(t,a[R()%a.size()]);bad+=pcycle(t)>0;}printf("control: certificates found in the offered group alone: %d of 200000\n",bad);}
