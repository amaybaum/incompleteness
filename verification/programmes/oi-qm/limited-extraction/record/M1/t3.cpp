#include "r.h"
// all lattice-path bodies (steps +x,-x,+y,-y without revisiting a site), hits on every particle from 4 sides
int main(int ac,char**av){int dir[4][2]={{1,0},{-1,0},{0,1},{0,-1}};
 int nmax=atoi(av[2]);for(int ia=3;ia<ac;ia++){int dd=atoi(av[ia]);DD=dd;
 for(int n=2;n<=nmax;n++){ll shapes=0,hits=0;ll taken[13]={0},br[13]={0},run[13]={0},jv[13]={0},chg[13]={0},wr=0,jump=0,far=0,line[13]={0};int nm=1;for(int k=1;k<n;k++)nm*=4;
  for(int m=0;m<nm;m++){bool st=1;for(int k=0,q=m;k<n-1;k++,q/=4)st&=!(q&1);if(!st)continue; // first step +x or, by symmetry of axes, enough; other starts covered by mirror/turn
   S b;b.push_back(mk(0,0));int mm=m;bool ok=1;for(int k=1;k<n&&ok;k++){int d=mm&3;mm>>=2;P q=mk(b[k-1].z[0]+A*dir[d][0],b[k-1].z[1]+A*dir[d][1]);for(auto&p:b)if(p.z[0]==q.z[0]&&p.z[1]==q.z[1])ok=0;b.push_back(q);if(d%2==0)link(b,k-1,k,d/2);else link(b,k,k-1,d/2);}
   if(!ok)continue;shapes++;
   bool full=1;
   for(int j=0;j<n;j++)for(int d=0;d<4;d++)for(int v=1;v<=12;v++){S s=b;s.push_back(mk(s[j].z[0],s[j].z[1],v*dir[d][0],v*dir[d][1]));
     ll e=E2(s);hits++;auto op=[&](const S&s){for(int i=0;i<n;i++)for(int t=0;t<2;t++)if(b[i].out[t]>=0&&s[i].out[t]!=b[i].out[t])return true;return false;};auto ch=[&](const S&s){if(op(s)||s[n].out[0]>=0||s[n].out[1]>=0)return true;for(int i=0;i<n;i++)for(int t=0;t<2;t++)if(s[i].out[t]!=b[i].out[t])return true;return false;};bool X=0;
     step(s); // the hit
     int tk=v*(dir[d][0]+dir[d][1]);bool t=(s[j].z[0]-s[j].y[0]+s[j].z[1]-s[j].y[1])==tk&&s[n].z[0]==s[n].y[0]&&s[n].z[1]==s[n].y[1];
     taken[v]+=t;bool B=0;int front=0;if(op(s))B=1;if(ch(s))X=1;
     if(!full)continue;run[v]++;for(int q=2;q<=60;q++){step(s);if(op(s))B=1;if(ch(s))X=1;
       if(!X&&q<=n)for(int i=0;i<n;i++){bool mv=s[i].z[0]!=b[i].z[0]||s[i].z[1]!=b[i].z[1];if(mv&&abs(i-j)>q-1){jump++;jv[v]++;bool nb=0;for(int u=0;u<n;u++)nb|=u!=i&&(abs(b[u].z[0]-b[i].z[0])+abs(b[u].z[1]-b[i].z[1])==A)&&abs(u-j)<abs(i-j)-1;if(!nb)far++;}if(abs(i-j)==q-1&&mv)front++;}}
     if(E2(s)!=e)wr++;br[v]+=B;chg[v]+=X;if(shapes==1&&j==0&&d==0)line[v]=B;}
  }
  printf("D=%g n=%d shapes %lld hits/speed %lld wrongE %lld ahead-of-front %lld (of these with no closer neighbour in space %lld)\n   taken:",dd/4.,n,shapes,hits/12,wr,jump,far);for(int v=1;v<=12;v++)printf(" %lld",taken[v]);printf("\n   broke:");for(int v=1;v<=12;v++)printf(" %lld",br[v]);printf(" (followed %lld per speed)\n   ahead of front by speed:",run[1]);for(int v=1;v<=12;v++)printf(" %lld",jv[v]);printf("\n   any bond change:");for(int v=1;v<=12;v++)printf(" %lld",chg[v]);printf("\n");}}
}
