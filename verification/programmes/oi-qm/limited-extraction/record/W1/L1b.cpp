#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <algorithm>
#include <functional>
using namespace std; const int INF=1000000;
int L;int ph[12][12];
// star with n leaves, orientation o_b=+1: s=x_leaf-x_c ; -1: s=x_c-x_leaf. s'=before; w=z-y ; d_b=w_leaf-w_c ; before stretch s' = s - o*d
// list of N*(2E inner) for class M mod N
static int bufA[100000],bufB[100000];
int lists(int n,const int*s,const int*o,int r,int*out){int N=n+1,c=0;int d[5];
  function<void(int,int,int,int)> f=[&](int b,int S,int Q,int U){if(b==n){int m=((S%N)+N)%N;if(m==r)out[c++]=N*Q-S*S+N*U;return;}
    for(int q=0;q<L;q++){int p=ph[q][s[b]];if(p>=INF)continue;int dd=o[b]*(s[b]-q);f(b+1,S+dd,Q+dd*dd,U+p);}};f(0,0,0,0);return c;}
int minst; // smallest number of states for M=1 over z
bool star(int n,const int*o){int s[5]={0};int N=n+1;for(;;){for(int r=1;2*r<N;r++){int a=lists(n,s,o,r,bufA),b=lists(n,s,o,N-r,bufB);if(r==1&&a<minst)minst=a;if(a!=b)return false;sort(bufA,bufA+a);sort(bufB,bufB+b);if(memcmp(bufA,bufB,a*sizeof(int)))return false;}
   int k=0;while(k<n&&++s[k]==L)s[k++]=0;if(k==n)break;}return true;}
// square 0-1-3-2: scalar displacement, bonds 0->1,2->3,0->2,1->3 with s=x_head-x_tail
bool square(){int B[4][2]={{0,1},{2,3},{0,2},{1,3}};vector<vector<int>>X;for(int a=-L;a<=L;a++)for(int b=-L;b<=L;b++)for(int c=-2*L;c<=2*L;c++){int x[4]={0,a,b,c};X.push_back({0,a,b,c});}
  auto leg=[&](const vector<int>&x,int*s){for(int k=0;k<4;k++){s[k]=x[B[k][1]]-x[B[k][0]];if(s[k]<0||s[k]>=L)return false;}return true;};
  int s[4],q[4];vector<vector<int>>G;for(auto&x:X)if(leg(x,s))G.push_back(x);
  for(auto&z:G){leg(z,s);vector<int>l[4];for(auto&y:G){leg(y,q);int U=0;for(int k=0;k<4;k++){int p=ph[q[k]][s[k]];U=p>=INF?INF:min(INF,U+p);}if(U>=INF)continue;int S=0,Q=0;for(int i=0;i<4;i++){int w=z[i]-y[i];S+=w;Q+=w*w;}l[((S%4)+4)%4].push_back(4*Q-S*S+4*U);}
    if(l[1].size()!=l[3].size())return false;sort(l[1].begin(),l[1].end());sort(l[3].begin(),l[3].end());if(l[1]!=l[3])return false;}return true;}
int main(int c,char**v){int o2[2]={1,-1},oo2[2]={1,1},o3[3]={1,-1,1},o4[4]={1,-1,1,-1};
 for(int cs=1;cs<4;cs++){L=cs+2;int V=cs==1?14:cs==2?3:1;int ne=L*(L+1)/2;vector<int>a(ne,0);long tot=0,p3=0,s3=0,s4=0,sq=0,mob3=0,mobs=0,mobsq=0;int shown=0;
  for(;;){int k=0,mn=INF;for(int i=0;i<L;i++)for(int j=i;j<L;j++){int x=a[k++];x=x>V?INF:x;ph[i][j]=ph[j][i]=x;mn=min(mn,x);}
   if(mn==0){tot++;minst=INF;if(star(2,o2)){p3++;bool m3=minst>0;mob3+=m3;bool both=star(2,oo2);minst=INF;bool S3=star(3,o3);bool mb=minst>0;
      if(S3){s3++;mobs+=mb;bool S4=star(4,o4);s4+=S4;bool Q=square();sq+=Q&&S4;mobsq+=Q&&S4&&mb;}
      if((m3&&shown<6)||(S3&&mb&&shown<12)){shown++;printf("  table");for(int i=0;i<L;i++){printf(" [");for(int j=0;j<L;j++)ph[i][j]>=INF?printf(" x"):printf(" %d",ph[i][j]);printf("]");}printf(" path mobile %d, other path %d, star3 %d\n",m3,both,S3);}}}
   k=0;while(k<ne&&++a[k]>V+1)a[k++]=0;if(k==ne)break;}
  printf("window %d values 0..%d or forbidden: tables %ld, pass path3 %ld (M=1 always has a state: %ld), also star3 %ld (%ld), star4 %ld, square %ld (%ld)\n",L,V,tot,p3,mob3,s3,mobs,s4,sq,mobsq);fflush(stdout);}
 // controls, wide window, middle z only
 L=12;for(int t=0;t<2;t++){for(int i=0;i<L;i++)for(int j=0;j<L;j++)ph[i][j]=0; int sc=t?4:1;/* energies *sc */ int ok=1;for(int s1=4;s1<8;s1++)for(int s2=4;s2<8;s2++){vector<int>l[3];for(int q1=0;q1<L;q1++)for(int q2=0;q2<L;q2++){int d1=s1-q1,d2=-(s2-q2);int S=d1+d2;int e=sc*(3*(d1*d1+d2*d2)-S*S)+3*((s1-6)*(q1-6)+(s2-6)*(q2-6));l[((S%3)+3)%3].push_back(e);}for(int i=1;i<3;i++)sort(l[i].begin(),l[i].end());for(int i=0;i<5;i++)ok&=l[1][i]==l[2][i];}
  printf("control %s: lowest 5 levels agree at M=1,-1 for all middle z: %d\n",t?"k=1/4":"k=1",ok);}
}
