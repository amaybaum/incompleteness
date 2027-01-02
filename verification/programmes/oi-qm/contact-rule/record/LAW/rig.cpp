// signed permutations of the 16 entries with copy + Z1; all words of copy, turns, exchange; start: 36 definite product states
#include <cstdio>
#include <vector>
#include <string>
#include <unordered_set>
#include <cstdint>
using namespace std; typedef vector<signed char> S; 
struct L{int c[16],g[16];};
uint64_t key(const S&s){uint64_t k=0;for(int i=0;i<16;i++)k=k*4+(s[i]+1);return k;}
bool ok(const S&s){for(int i=1;i<4;i++)for(int j=1;j<4;j++){int A=s[4*i],B=s[j],D=s[4*i+j];
 if(1+A+B+D<0||1+A-B-D<0||1-A+B-D<0||1-A-B+D<0)return false;}return true;}
S app(const L&M,const S&s){S t(16);for(int i=0;i<16;i++)t[i]=M.g[i]*s[M.c[i]];return t;}
vector<S> ST; 
int words(const vector<L>&G){unordered_set<uint64_t> seen;vector<S> st=ST;for(auto&s:st)seen.insert(key(s));
 while(!st.empty()){S s=st.back();st.pop_back();for(auto&M:G){S t=app(M,s);uint64_t k=key(t);if(!seen.count(k)){if(!ok(t))return 0;seen.insert(k);st.push_back(t);if(seen.size()>100000)return -1;}}}
 return seen.size();}
L turn(int cell,int sg){int q[4]={0,2,1,3},g[4]={1,1,1,sg};L T;for(int a=0;a<4;a++)for(int b=0;b<4;b++){int r=4*a+b;if(cell==1){T.c[r]=4*q[a]+b;T.g[r]=g[a];}else{T.c[r]=4*a+q[b];T.g[r]=g[b];}}return T;}
L M;int R[9]={12,3,7,13,11,14,15,6,9};bool set_[16],used[16];long one=0;int found=0;L SW;const char*I="1xpy";
bool part(int r){int i=r/4,j=r%4;for(int a=(i?i:1);a<=(i?i:3);a++)for(int b=(j?j:1);b<=(j?j:3);b++){int x=4*a,y=b,z=4*a+b;
 if(!set_[x]||!set_[y]||!set_[z])continue;for(auto&s:ST){int A=M.g[x]*s[M.c[x]],B=M.g[y]*s[M.c[y]],D=M.g[z]*s[M.c[z]];
 if(1+A+B+D<0||1+A-B-D<0||1-A+B-D<0||1-A-B+D<0)return false;}}return true;}

#include <map>
typedef vector<signed char> V;
vector<S> orbit(const vector<L>&G,vector<S> st,bool dual){unordered_set<uint64_t> seen;vector<S> out=st;for(auto&s:st)seen.insert(key(s));
 for(size_t n=0;n<out.size();n++)for(auto&M:G){S s=out[n],t(16);if(dual){for(int r=0;r<16;r++)t[M.c[r]]=M.g[r]*s[r];}else t=app(M,s);if(seen.insert(key(t)).second)out.push_back(t);}return out;}
const long P=1000003;long inv(long a){long r=1,e=P-2;a%=P;while(e){if(e&1)r=r*a%P;a=a*a%P;e/=2;}return r;}
// kernel of { E(X t)=0 for all reached t and pulled-back events E with E(t)=0 }, X zero on the fixed rows
int kernel(const vector<L>&G,const vector<int>&fr,vector<vector<long>>*basis=0){auto O=orbit(G,ST,false),D=orbit(G,ST,true);int n=fr.size()*16;
 map<int,vector<long>> piv;for(auto&t:O)for(auto&E:D){int d=0;for(int i=0;i<16;i++)d+=E[i]*t[i];if(d<0){puts("NEGATIVE");return -1;}if(d)continue;
  vector<long> v(n);for(size_t i=0;i<fr.size();i++)for(int j=0;j<16;j++)v[16*i+j]=((E[fr[i]]*t[j])%P+P)%P;
  for(int i=0;i<n;i++)if(v[i]){auto it=piv.find(i);if(it==piv.end()){long q=inv(v[i]);for(auto&z:v)z=z*q%P;piv[i]=v;break;}long q=v[i];for(int j=i;j<n;j++)v[j]=((v[j]-q*it->second[j])%P+P)%P;}
  if((int)piv.size()==n)return 0;}
 return n-piv.size();}
// three cells
typedef vector<signed char> T3;
bool ok3(const T3&s){for(int i=1;i<4;i++)for(int j=1;j<4;j++)for(int k=1;k<4;k++)for(int m=0;m<8;m++){int a=m&1?-1:1,b=m&2?-1:1,c=m&4?-1:1;
 if(1+a*s[16*i]+b*s[4*j]+c*s[k]+a*b*s[16*i+4*j]+a*c*s[16*i+k]+b*c*s[4*j+k]+a*b*c*s[16*i+4*j+k]<0)return false;}return true;}
struct L3{int c[64],g[64];};
L3 lift(const L&M,int u,int v){L3 R;int w[3]={16,4,1};int o=3-u-v;for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int d=0;d<4;d++){int r=a*w[u]+b*w[v]+d*w[o],q=4*a+b;R.c[r]=(M.c[q]/4)*w[u]+(M.c[q]%4)*w[v]+d*w[o];R.g[r]=M.g[q];}return R;}
int three(const vector<L3>&G,size_t cap){vector<T3> st;unordered_set<string> seen;for(int i=1;i<4;i++)for(int j=1;j<4;j++)for(int k=1;k<4;k++)for(int m=0;m<8;m++){T3 s(64,0);int a=m&1?-1:1,b=m&2?-1:1,c=m&4?-1:1;
  for(int e=0;e<8;e++)s[(e&1?16*i:0)+(e&2?4*j:0)+(e&4?k:0)]=(e&1?a:1)*(e&2?b:1)*(e&4?c:1);st.push_back(s);seen.insert(string(s.begin(),s.end()));}
 for(size_t n=0;n<st.size();n++)for(auto&M:G){T3 s=st[n],t(64);for(int r=0;r<64;r++)t[r]=M.g[r]*s[M.c[r]];if(seen.insert(string(t.begin(),t.end())).second){if(!ok3(t))return 0;st.push_back(t);if(st.size()>cap)return -1;}}return st.size();}
void extra(int s1,int s2){vector<int> f1,f2;for(int r:R)f1.push_back(r);f2=f1;f2.push_back(2);f2.push_back(8);f2.push_back(10);
 vector<L> G={M,turn(1,s1),turn(2,s2)};printf("   freedom to first order: with Z1 %d, without Z1 %d;",kernel(G,f1),kernel(G,f2));
 L t=turn(1,s1),id;for(int i=0;i<16;i++){id.c[i]=i;id.g[i]=1;}
 vector<L3> H={lift(M,0,1),lift(M,1,2),lift(M,0,2),lift(t,0,1),lift(t,1,2),lift(t,2,0)};printf(" three cells, contacts 12,23,13: %d;",three(H,60000));
 vector<L3> H2={lift(M,0,1),lift(M,1,2),lift(t,0,1),lift(t,1,2),lift(t,2,0)};printf(" 12,23 only: %d\n",three(H2,60000));fflush(stdout);}
void rec(int k){if(k==9){one++;for(int s1=1;s1>-2;s1-=2)for(int s2=1;s2>-2;s2-=2){int n=words({M,turn(1,s1),turn(2,s2)});if(n){found++;
  int n2=s1==s2?words({M,turn(1,s1),turn(2,s2),SW}):-9;printf("turns %+d %+d reached %d, with exchange %d :",s1,s2,n,n2);
  for(int q=0;q<9;q++){int r=R[q];printf(" %c%c<-%s%c%c",I[r/4],I[r%4],M.g[r]<0?"-":"",I[M.c[r]/4],I[M.c[r]%4]);}puts("");extra(s1,s2);}}return;}
 int r=R[k];for(int c=0;c<16;c++)if(!used[c])for(int g=1;g>-2;g-=2){M.c[r]=c;M.g[r]=g;set_[r]=1;if(part(r)){used[c]=1;rec(k+1);used[c]=0;}set_[r]=0;}}
int main(){for(int i=1;i<4;i++)for(int j=1;j<4;j++)for(int a=1;a>-2;a-=2)for(int b=1;b>-2;b-=2){S s(16,0);s[0]=1;s[4*i]=a;s[j]=b;s[4*i+j]=a*b;ST.push_back(s);}
 for(int r=0;r<16;r++){SW.c[r]=4*(r%4)+r/4;SW.g[r]=1;}
 int F[7][2]={{0,0},{4,4},{1,5},{5,1},{2,2},{8,10},{10,8}};for(auto&f:F){M.c[f[0]]=f[1];M.g[f[0]]=1;set_[f[0]]=1;used[f[1]]=1;}
 rec(0);printf("survive one contact %ld; survive all words %d\n",one,found);}
