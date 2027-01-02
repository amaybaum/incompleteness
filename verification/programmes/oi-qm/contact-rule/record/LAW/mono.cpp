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
void rec(int k){if(k==9){one++;for(int s1=1;s1>-2;s1-=2)for(int s2=1;s2>-2;s2-=2){int n=words({M,turn(1,s1),turn(2,s2)});if(n){found++;
  int n2=s1==s2?words({M,turn(1,s1),turn(2,s2),SW}):-9;printf("turns %+d %+d reached %d, with exchange %d :",s1,s2,n,n2);
  for(int q=0;q<9;q++){int r=R[q];printf(" %c%c<-%s%c%c",I[r/4],I[r%4],M.g[r]<0?"-":"",I[M.c[r]/4],I[M.c[r]%4]);}puts("");}}return;}
 int r=R[k];for(int c=0;c<16;c++)if(!used[c])for(int g=1;g>-2;g-=2){M.c[r]=c;M.g[r]=g;set_[r]=1;if(part(r)){used[c]=1;rec(k+1);used[c]=0;}set_[r]=0;}}
int main(){for(int i=1;i<4;i++)for(int j=1;j<4;j++)for(int a=1;a>-2;a-=2)for(int b=1;b>-2;b-=2){S s(16,0);s[0]=1;s[4*i]=a;s[j]=b;s[4*i+j]=a*b;ST.push_back(s);}
 for(int r=0;r<16;r++){SW.c[r]=4*(r%4)+r/4;SW.g[r]=1;}
 int F[7][2]={{0,0},{4,4},{1,5},{5,1},{2,2},{8,10},{10,8}};for(auto&f:F){M.c[f[0]]=f[1];M.g[f[0]]=1;set_[f[0]]=1;used[f[1]]=1;}
 rec(0);printf("survive one contact %ld; survive all words %d\n",one,found);}
