#include "r.h"
int main(){int dir[4][2]={{1,0},{-1,0},{0,1},{0,-1}};
 for(int sh=0;sh<2;sh++)for(int n:{2,3,4,5,8,20}){printf("%s n=%d: for each hit place j and side (+x,-x,+y,-y): lowest speeds 1..14 that break within 400 steps\n",sh?"stairs":"straight",n);
  for(int j=0;j<(n<9?n:3);j++){for(int d=0;d<4;d++){printf(" j%d%s ",j,d==0?"+x":d==1?"-x":d==2?"+y":"-y");for(int v=1;v<=14;v++){S s;for(int i=0;i<n;i++){s.push_back(sh?mk(A*((i+1)/2),A*(i/2)):mk(A*i,0));if(i)link(s,i-1,i,sh?1-i%2:0);}
    s.push_back(mk(s[j].z[0],s[j].z[1],v*dir[d][0],v*dir[d][1]));S b=s;int t;for(t=1;t<=400;t++){step(s);bool o=0;for(int i=0;i<n;i++)for(int u=0;u<2;u++)o|=b[i].out[u]>=0&&s[i].out[u]!=b[i].out[u];if(o)break;}
    printf("%c",t<=400?'B':'-');}}printf("\n");}}
 // 10000 steps, straight, stairs, pushes 0..3, 1..8 places; also top displacement seen
 for(int n:{2,3,5,8,30})for(int v=0;v<=3;v++)for(int d=0;d<4;d+=2){S s;for(int i=0;i<n;i++){s.push_back(mk(A*((i+1)/2),A*(i/2)));if(i)link(s,i-1,i,1-i%2);}
  s[n/3].y[d/2]-=v; S b=s;ll e=E2(s);ll dev=0;int mw=0,ms=0;bool ch=0;for(int t=1;t<=10000;t++){step(s);for(int c=0;c<2;c++){ll m=0;for(int i=0;i<n;i++){m+=s[i].z[c]-b[i].z[c];mw=max(mw,abs(s[i].z[c]-s[i].y[c]));ms=max(ms,abs(s[i].z[c]-b[i].z[c]-s[0].z[c]+b[0].z[c]));}ll x=m-(ll)t*(c==d/2?v:0);dev=max(dev,x<0?-x:x);}}
  for(int i=0;i<n;i++)for(int t=0;t<2;t++)ch|=s[i].out[t]!=b[i].out[t];
  printf("stairs n=%d push %d along %c: after 10000 steps energy off %lld, N*|centre-(start+tP/N)| max %lld, bonds changed %d, largest single step %d, largest distortion %d\n",n,v,d?'y':'x',E2(s)-e,dev,ch,mw,ms);}
}
