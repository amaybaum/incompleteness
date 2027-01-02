#include "rule.h"
int main(){int good=0,all=0;for(int v=1;v<=3;v++)for(int x=-30;x<=-1;x++){S s;int first[6],len[6];for(int k=0;k<6;k++){first[k]=s.size();len[k]=7-k;for(int i=0;i<7-k;i++){s.push_back(mk(7*k,5*i));if(i)link(s,s.size()-2,s.size()-1,1);}}
  int nb=s.size();for(int k=0;k<6;k++)for(int u=1;u<=3;u++)s.push_back(mk(7*k+u,5*(6-k)));s.push_back(mk(x,0,v,0));ll e=E2(s);int l=links(s),T=110;for(int t=0;t<T;t++)step(s);
  int moved=0,which=-1;bool ok=E2(s)==e&&links(s)==l;for(int k=0;k<6;k++){int d=s[first[k]].z[0]-7*k;bool un=1;for(int i=0;i<len[k];i++)un&=s[first[k]+i].z[0]==7*k+d&&s[first[k]+i].z[1]==5*i&&s[first[k]+i].y[0]==s[first[k]+i].z[0]&&s[first[k]+i].y[1]==5*i;ok&=un;if(d){moved++;which=k;ok&=d==v;}}
  ok&=moved==1;if(ok){ok&=(7*which-x)%v==0;bool f=0;for(int i=nb;i<(int)s.size();i++)f|=s[i].z[1]==5*(6-which)&&s[i].z[0]==x+v*(T-(6-which))&&s[i].z[0]-s[i].y[0]==v&&s[i].y[1]==s[i].z[1];ok&=f;}
  good+=ok;all++;if(!ok)printf("fails v=%d x=%d moved %d\n",v,x,moved);}
 printf("six chains: %d of %d as expected\n",good,all);}
