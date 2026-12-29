/* gen out.cnf wx wy wz T dx dy dz sg M|0 q c sym demand   ; q>0 -> wrap, raw values 0..q-1 background c
 sym 0 none,1 mirror y,2 mirror y&z,3 y,z mirror + swap (C4v), 4 swap y,z only ,5 full Oh (cube box, d=0) ; demand 1: some |S|>=2  2: some |u|>=2  3: some u!=0 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static int par=2,w[3],T,d[3],sg,M,q,c0,sym,dem,V,TR; static int nv=0; static long nc=0; static FILE*f; static int*base;
static char*buf;static size_t bn=0,bc=1<<28;
static void cl(int n,const int*l){int o=0;for(int i=0;i<n;i++)if(l[i]==TR)return;for(int i=0;i<n;i++)if(l[i]!=-TR){bn+=sprintf(buf+bn,"%d ",l[i]);o++;}bn+=sprintf(buf+bn,"0\n");nc++;if(bn>bc-1000){fwrite(buf,1,bn,f);bn=0;}}
static int fd(int a,int b){int r=a/b;if(a%b<0)r--;return r;}
static int idx(int t,int x,int y,int z){return (((t*w[0]+x)*w[1]+y)*w[2]+z);}
/* literals of level>=k (k=1..V) into o[0..V-1] */
static void lit(int t,int x,int y,int z,int*o){int s=1;int m=fd(t,T);t-=m*T;x-=m*d[0];y-=m*d[1];z-=m*d[2];if(m&1)s=sg;
 int sx=fd(d[0]*t,T),sy=fd(d[1]*t,T),sz=fd(d[2]*t,T);x-=sx;y-=sy;z-=sz;
 int bg=q?c0:M;
 if((par<2&&(((x+sx+y+sy+z+sz+t)&1)!=par))||x<0||y<0||z<0||x>=w[0]||y>=w[1]||z>=w[2]){for(int k=1;k<=V;k++)o[k-1]=bg>=k?TR:-TR;return;}
 if(sym==1||sym==2||sym==3)if(w[1]-1-y<y)y=w[1]-1-y; if(sym==2||sym==3)if(w[2]-1-z<z)z=w[2]-1-z; if(sym==3||sym==4)if(z<y){int h=y;y=z;z=h;}
 if(sym==5){int n=w[0];if(n-1-x<x)x=n-1-x;if(n-1-y<y)y=n-1-y;if(n-1-z<z)z=n-1-z;int h;if(x>y){h=x;x=y;y=h;}if(y>z){h=y;y=z;z=h;}if(x>y){h=x;x=y;y=h;}}
 int b=base[idx(t,x,y,z)];if(!b){b=base[idx(t,x,y,z)]=nv+1;nv+=V;for(int k=1;k<V;k++){int l[2]={-(b+k),b+k-1};cl(2,l);}}
 for(int k=1;k<=V;k++)o[k-1]= s==1? b+k-1 : -(b+V-k); /* -u: v'=V-v ; v'>=k <=> v<=V-k <=> not v>=V-k+1 */
}
static int isc(int l){return l==TR||l==-TR;}
static void merge(int*a,int na,int*b,int nb,int*o){ int n=na+nb;
 int ca=1,cb=1;for(int i=0;i<na;i++)if(!isc(a[i]))ca=0;for(int i=0;i<nb;i++)if(!isc(b[i]))cb=0;
 if(ca||cb){int*k=ca?a:b,*v=ca?b:a;int nk=ca?na:nb,nn=ca?nb:na;int s=0;for(int i=0;i<nk;i++)if(k[i]==TR)s++;for(int i=1;i<=n;i++)o[i-1]= i<=s?TR: i-s<=nn? v[i-s-1]:-TR;return;}
 for(int i=0;i<n;i++)o[i]=++nv; for(int i=1;i<n;i++){int l[2]={-o[i],o[i-1]};cl(2,l);}
 for(int i=0;i<=na;i++)for(int j=0;j<=nb;j++){ if(i+j>0){int l[3],k=0;if(i)l[k++]=-a[i-1];if(j)l[k++]=-b[j-1];l[k++]=o[i+j-1];cl(k,l);} if(i+j<n){int l[3],k=0;if(i<na)l[k++]=a[i];if(j<nb)l[k++]=b[j];l[k++]=-o[i+j];cl(k,l);} }
}
int main(int ac,char**av){f=fopen(av[1],"w");for(int i=0;i<3;i++)w[i]=atoi(av[2+i]);T=atoi(av[5]);for(int i=0;i<3;i++)d[i]=atoi(av[6+i]);sg=atoi(av[9]);M=atoi(av[10]);q=atoi(av[11]);c0=atoi(av[12]);sym=atoi(av[13]);dem=atoi(av[14]);if(ac>15)par=atoi(av[15]);if(par<2&&((T+d[0]+d[1]+d[2])&1)){printf("parity mismatch\n");return 1;}
 V=q?q-1:2*M;buf=malloc(bc);base=calloc(T*w[0]*w[1]*w[2],sizeof(int));TR=++nv;fprintf(f,"p cnf %-12d %-12d\n",0,0);bn+=sprintf(buf+bn,"%d 0\n",TR);nc++;
 int*D=malloc(sizeof(int)*4000000);int nD=0;int S[6][200],a[400],b[400],e[400],s[800],r[1200];int six[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};
 for(int t=0;t<T;t++){int sh[3];for(int i=0;i<3;i++)sh[i]=fd(d[i]*t,T);
  for(int x=-2;x<w[0]+2;x++)for(int y=-2;y<w[1]+2;y++)for(int z=-2;z<w[2]+2;z++){
   if((sym==1||sym==2||sym==3)&&w[1]-1-y<y)continue;if((sym==2||sym==3)&&w[2]-1-z<z)continue;if((sym==3||sym==4)&&z<y)continue;if(sym==5&&(w[0]-1-x<x||w[2]-1-z<z||w[1]-1-y<y||x>y||y>z))continue;
   int X=x+sh[0],Y=y+sh[1],Z=z+sh[2];if(par<2&&(((X+Y+Z+t+1)&1)!=par))continue;for(int n=0;n<6;n++)lit(t,X+six[n][0],Y+six[n][1],Z+six[n][2],S[n]);
   merge(S[0],V,S[1],V,a);merge(S[2],V,S[3],V,b);merge(S[4],V,S[5],V,e);merge(a,2*V,b,2*V,s);merge(s,4*V,e,2*V,r);
   int up[200],um[200];lit(t+1,X,Y,Z,up);lit(t-1,X,Y,Z,um);merge(up,V,um,V,s);
   if(!q){for(int j=1;j<=2*V;j++){int l=s[j-1],g=r[3*j-2];int k1[2]={-l,g},k2[2]={l,-g};cl(2,k1);cl(2,k2);}
     if(dem==1){D[nD++]=r[6*M+2-1];D[nD++]=-r[6*M-1-1];}}
   else for(int A=0;A<=2*V;A++)for(int B=0;B<=2*V;B++)if((A-B)%q){int l[4],k=0;if(A)l[k++]=-s[A-1];if(A<2*V)l[k++]=s[A];if(B)l[k++]=-r[3*B-2];if(B<2*V)l[k++]=r[3*B+1];cl(k,l);}
   if(dem>=2){lit(t+1,X,Y,Z,up);if(!q){if(dem==2){D[nD++]=up[M+1];D[nD++]=-up[M-2];}else{D[nD++]=up[M];D[nD++]=-up[M-1];}}
     else {int h=dem==2?2:1;if(c0+h<=V)D[nD++]=up[c0+h-1];if(c0-h>=0)D[nD++]=-up[c0-h];}}
  }}
 int*D2=malloc(sizeof(int)*(nD+1));int n2=0;for(int i=0;i<nD;i++)if(D[i]==TR){printf("demand trivially true\n");}else if(D[i]!=-TR)D2[n2++]=D[i];
 for(int i=0;i<n2;i++)bn+=sprintf(buf+bn,"%d ",D2[i]);bn+=sprintf(buf+bn,"0\n");nc++;
 fwrite(buf,1,bn,f);rewind(f);fprintf(f,"p cnf %-12d %-12ld",nv,nc);fclose(f);
 char nm[300];sprintf(nm,"%s.map",av[1]);f=fopen(nm,"w");fprintf(f,"%d %d %d %d %d %d %d %d %d %d %d %d\n",w[0],w[1],w[2],T,d[0],d[1],d[2],sg,M,q,c0,V);
 /* map of slices 0,1 (absolute coordinates) */
 for(int t=0;t<2;t++)for(int x=0;x<w[0];x++)for(int y=0;y<w[1];y++)for(int z=0;z<w[2];z++){int o[200];int X=x+fd(d[0]*t,T),Y=y+fd(d[1]*t,T),Z=z+fd(d[2]*t,T);lit(t,X,Y,Z,o);fprintf(f,"%d %d %d %d",t,X,Y,Z);for(int k=0;k<V;k++)fprintf(f," %d",o[k]);fprintf(f,"\n");}
 fclose(f);printf("vars %d clauses %ld\n",nv,nc);}
