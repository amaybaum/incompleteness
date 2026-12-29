#include "r.h"
int main(){ // hot crowds
 mt19937 g(7);auto U=[&](int a,int b){return a+int(g()%unsigned(b-a+1));};
 for(int mode=0;mode<4;mode++){ll lab=0,bo=0,bad=0,st=0,rv=0;nC=nBr=nBi=0;MUT=mode==2?2:0;BADH=mode==3;
  for(int tr=0;tr<60;tr++){int n=U(2,40),two=mode==1||mode==0?tr%2:0;S s;int L=two?18:80;for(int i=0;i<n;i++)s.push_back(mk(U(0,L),two?U(0,L):0,U(-3,3),two?U(-3,3):0,U(0,12)));
   for(int k=0;k<n;k++){int i=U(0,n-1),j=U(0,n-1),t=two?U(0,1):0;if(i!=j&&s[i].out[0]<0&&s[i].out[1]<0&&s[j].in[0]<0&&s[j].in[1]<0&&!bonded(s[i],j)){link(s,i,j,t);s[j].z[t]=s[i].z[t]+A+U(-1,1);s[j].z[1-t]=s[i].z[1-t];s[j].y[t]=s[j].z[t]-U(-2,2);s[j].y[1-t]=s[j].z[1-t];}}
   S s0=s;int T=60;for(int t=0;t<T;t++){ll e=E2(s),p=Pm(s,0),q=Pm(s,1);step(s);st++;bool b=E2(s)!=e||Pm(s,0)!=p||Pm(s,1)!=q;for(auto&u:s)b|=u.h<0;bad+=b;}
   if(mode<2){vector<int>pm(n);for(int i=0;i<n;i++)pm[i]=i;shuffle(pm.begin(),pm.end(),g);auto per=[&](const S&s){S r(n);for(int i=0;i<n;i++){P q=s[i];for(int t=0;t<2;t++){if(q.out[t]>=0)q.out[t]=pm[q.out[t]];if(q.in[t]>=0)q.in[t]=pm[q.in[t]];}r[pm[i]]=q;}return r;};
    S u=per(s0),b=s0;for(auto&p:b){p.y[0]-=3;p.y[1]+=2;}for(int t=0;t<T;t++){step(u);step(b);}lab+=!(u==per(s));for(auto&p:b){p.z[0]-=3*T;p.y[0]-=3*(T-1);p.z[1]+=2*T;p.y[1]+=2*(T-1);}bo+=!(b==s);
    for(int t=0;t<T;t++)back(s);rv+=!(s==s0);}}
  printf("crowd mode %d (0,1 true rule; 2 wrong heat; 3 wrong force): steps %lld, steps with wrong E/P/heat %lld, runs not undone %lld, order of list matters %lld, common velocity matters %lld, contacts %lld breaks %lld made %lld\n",mode,st,bad,rv,lab,bo,nC,nBr,nBi);}
}
