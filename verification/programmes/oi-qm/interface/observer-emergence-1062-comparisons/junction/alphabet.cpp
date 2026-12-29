#include "rule.hpp"
int first[N],linkc[N],aa[N],nexta[N],acnt[N],con[N];
unsigned long long calls=0,vis=0;
long long total[2]={},matched=0;
// Test a word (a,b,c,d) and its image (u,v,k,d).
// With a shared last slice d, arbitrary neighbours force common t and p=d XOR t.
// Group a by compatible t. Group c by c XOR F(c,d) to find possible k.
// Only one orientation of each exchange is needed.
void run(int d){
 fill(aa,aa+N,-1);fill(acnt,acnt+N,0);fill(con,con+N,0);
 for(int a=0;a<N;a++){
  int t=F(d,a);
  if(((d^t)&~diag[a])==0){nexta[a]=aa[t];aa[t]=a;acnt[t]++;}
 }
 for(int c=diag[d];c;c=(c-1)&diag[d]){
   int h=c^F(c,d);linkc[c]=first[h];first[h]=c;
 }
 for(int c=diag[d];c;c=(c-1)&diag[d]){
  int g=F(c,d),z=c^g;
  for(int k=first[z];k;k=linkc[k]){
   int t=k^g,p=d^t;if(!acnt[t])continue;
   int mask=diag[k];
   if(make_pair(__builtin_popcount(mask),k)>make_pair(__builtin_popcount(diag[c]),c))continue;
   calls++;
   // b is a submask of diag[k], a=b XOR c XOR d. Try the shorter list.
   auto test=[&](int b){
    int a=b^d^c;if((p&~diag[b])||F(d,a)!=t||F(a,b)!=p)return;
    int v=F(b,c)^g,u=v^d^k;
    if((F(v,k)^F(k,d))!=b||F(d,u)!=t||F(u,v)!=p)return;
    if(c==k&&b>v)return;
    int flip=c!=k||b!=v;
    if(!flip){con[t]++;total[0]++;}
    else total[1]++;
    if(flip){
      int shift=-1;
      for(int sh:{0,1,4,5}){
       if(c==(C<<sh)&&k==c&&d==(D<<sh)&&a==(A[0]<<sh)&&b==(B[0]<<sh)&&u==(A[1]<<sh)&&v==(B[1]<<sh))shift=sh;
       if(a==(D<<sh)&&u==a&&d==(C<<sh)&&b==(A[1]<<sh)&&c==(B[1]<<sh)&&v==(A[0]<<sh)&&k==(B[0]<<sh))shift=sh;
      }
      assert(shift>=0);
    }
    if(flip||con[t]>1)
      cout<<flip<<" "<<hex<<a<<" "<<b<<" "<<c<<" | "<<u<<" "<<v<<" "<<k<<" d "<<d<<" t "<<t<<dec<<endl;
   };
   if(acnt[t]<(1<<__builtin_popcount(mask))){
    vis+=acnt[t];
    for(int a=aa[t];a>=0;a=nexta[a])if(!((a^c^d)&~mask))test(a^c^d);
   }else{
    vis+=1<<__builtin_popcount(mask);
    for(int b=mask;;b=(b-1)&mask){test(b);if(!b)break;}
   }
  }
 }
 for(int c=diag[d];c;c=(c-1)&diag[d])first[c^F(c,d)]=0;
 for(int i=0;i<N;i++)if(con[i]>1)matched+=con[i]*(con[i]-1LL)/2;
}
int main(){
 init();
 for(int d=0;d<N;d++)run(d);
 cout<<"Fixed nonzero words, exchanges, fixed pairs, candidate (d,c,k), inner visits"<<endl;
 cout<<total[0]<<" "<<total[1]<<" "<<matched<<" "<<calls<<" "<<vis<<endl;
 assert(!total[0] && total[1]==8 && !matched);
 cout<<"PASS"<<endl;
}
