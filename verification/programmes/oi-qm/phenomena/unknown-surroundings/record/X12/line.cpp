// Clean ring, dirty inner columns = one line (W2 result 5, Lean).  u(t+2,z)=u(t,z)^[u(z-1)+u(z+1)>u(z)].  64 worlds at once.
// usage line rho T seed batches GAP SPAN mode(1: without E, 2: tracker as in W2, which also demands that the other parity half is quiet at E)
//   life of E by continuous tracking
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <algorithm>
#include <cmath>
using namespace std; typedef uint64_t u;
int main(int c,char**v){double rho=atof(v[1]);int T=atoi(v[2]);mt19937_64 g(atoi(v[3]));int B=atoi(v[4]),GAP=atoi(v[5]),SP=c>6?atoi(v[6]):40;int NOE=c>7&&atoi(v[7])==1,W2T=c>7&&atoi(v[7])==2; int L=2*T+64,H=L/2,R=min(1000,H-20);
 vector<vector<int>> ref; { int l=260,q=130;vector<int>o(l),n(l),m(l);o[q]=1;n[q+1]=1;n[q]=1;for(int s=2;s<100;s++){for(int z=1;z<l-1;z++)m[z]=o[z]^((n[z-1]+n[z+1])>n[z]);o=n;n=m;if(s>=88&&s<94){vector<int>f;for(int z=-3;z<=3;z++){f.push_back(o[q+z]);f.push_back(n[q+z]);}ref.push_back(f);}}}
 vector<double> life;int cens=0;vector<vector<u>> M(7,vector<u>(2*R+1));
 for(int b=0;b<B;b++){vector<u>o(L),n(L),o2(L),n2(L);for(auto&m:M)fill(m.begin(),m.end(),0);
  for(auto*A:{&o,&n,&o2,&n2}){double lg=log(1-rho),p=0;uniform_real_distribution<double>U(0,1);while(rho>0){p+=1+floor(log(1-U(g))/lg);if(p-1>=L*64.0)break;size_t q=(size_t)(p-1);if(abs((int)(q/64)-H)>2)(*A)[q/64]|=(u)1<<(q%64);}}
  if(!NOE)o[H]=n[H]=n[H+1]=~(u)0; u dead=0;vector<int>pos(64,0),last(64,1),Lf(64,-1);
  for(int s=2;s<=T;s++){int lo=max(1,s-1),hi=L-lo; u*O=&o[0];const u*N=&n[0];
   #pragma GCC ivdep
   for(int z=lo;z<hi;z++){u a=N[z-1],d=N[z+1],h=N[z];O[z]^=(a&d)|((a^d)&~h);}
   if(W2T){u*P=&o2[0];const u*Q=&n2[0];
   #pragma GCC ivdep
   for(int z=lo;z<hi;z++){u a=Q[z-1],d=Q[z+1],h=Q[z];P[z]^=(a&d)|((a^d)&~h);}
   swap(o2,n2);}
   swap(o,n);int cur=s%7,old=(s+1)%7;
   for(int p=-R;p<=R;p++){u m=0;for(auto&r:ref){u q=~(u)0;for(int z=-3+W2T;z<=3-W2T&&q;z++)q&=(r[(z+3)*2+1]?n[H+p+z]:~n[H+p+z])&(r[(z+3)*2]?o[H+p+z]:~o[H+p+z]);m|=q;}if(W2T)for(int z=-2;z<=2;z++)m&=~(o2[H+p+z]|n2[H+p+z]);M[cur][p+R]=m;}
   if(s>9)for(int k=0;k<64;k++)if(!(dead>>k&1)){bool f=false;int span=W2T?60:min(SP,3+(s-last[k])/2);for(int e=0;e<=span&&!f;e++)for(int sg=-1;sg<=1&&!f;sg+=2){int p=pos[k]+sg*e;if(abs(p)>R)continue;if((M[cur][p+R]&(W2T?~(u)0:M[old][p+R]))>>k&1){f=true;pos[k]=p;}}
     if(f)last[k]=s;else if(s-last[k]>GAP||s==T){if(s-last[k]>min(GAP,60)){Lf[k]=last[k];dead|=(u)1<<k;}}}
   if(!~dead)break;}
  for(int k=0;k<64;k++){if(Lf[k]<0){cens++;life.push_back(1e9);}else life.push_back(Lf[k]);}}
 sort(life.begin(),life.end());size_t K=life.size();
 // bootstrap error of the median
 vector<double> bs;for(int i=0;i<300;i++){vector<double>w(K);for(auto&x:w)x=life[g()%K];nth_element(w.begin(),w.begin()+K/2,w.end());bs.push_back(w[K/2]);}sort(bs.begin(),bs.end());
 printf("line rho %g T %d GAP %d: q10 %.0f q25 %.0f median %.0f [%.0f,%.0f] q75 %.0f alive %d/%zu median*rho %.1f\n",rho,T,GAP,life[K/10],life[K/4],life[K/2],bs[15],bs[285],life[K*3/4],cens,K,life[K/2]*rho);}
