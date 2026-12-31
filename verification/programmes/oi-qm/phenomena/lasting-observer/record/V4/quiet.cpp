#include "full.h"
// noise d on live cells, e on the quiet cells of the device (both "written value replaced at random"). file d e T bit seed M samples ; reading rule 10 % of the live slots
int main(int c,char**v){BG b=rd(v[1]);double d=atof(v[2]),e=atof(v[3]);long T=atol(v[4]);int bit=atoi(v[5]);U sd=atoll(v[6]);int M=atoi(v[7]),S=atoi(v[8]);Full D(b,M);D.clean();vector<int>L,Qc;for(int i=0;i<D.N;i++)if(D.devc[i])(D.live[i]?L:Qc).push_back(i);mt19937_64 r(sd*31+5);
 if(bit)for(int i:L)for(int k=0;k<8;k++){((U*)&D.o[i])[k]=r();((U*)&D.w[i])[k]=r();}Hits a(d/2,L,sd*17+bit),q(e/2,Qc,sd*19+bit);
 long st=max(1L,T/S);double p=1,cr=-1,lt=0;vector<int>k,k1;double f=0,m=0,m1=0,mo=0;for(long t=1;t<=T;t++){D.step();a.go(D);q.go(D);if(t%st==0){D.count(k,0);f=m=0;for(int x:k){f+=(x>=0.1*2*L.size())==bit;m+=x;}f/=512;if(f<2/3.){cr=lt+(t-lt)*(p-2/3.)/(p-f);break;}p=f;lt=t;}}
 D.count(k,0);D.count(k1,1);m=0;for(int x:k)m+=x;for(int x:k1)m1+=x;
 double B=log(24.5*L.size()),B2=log(24.5*(L.size()+Qc.size()));
 printf("%s d=%g e/d=%g bit%d live %zu quiet %zu | T*d %s%.3f (T=%.0f) bound live %.1f, all cells %.1f | at the end wrong share live %.3f quiet %.4f\n",v[1]+6,d,d>0?e/d:-1,bit,L.size(),Qc.size(),cr<0?">":"",(cr<0?T:cr)*d,cr<0?(double)T:cr,B,B2,m/512/2/L.size(),m1/512/2/Qc.size());fflush(stdout);}
