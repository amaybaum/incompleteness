#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef struct{int r,l,x,p,q;}Pt; static int bad;
static int m4(int a){return a&3;}
static void turn(Pt*T,Pt*C){int s=C->x; for(int k=0;k<3;k++){ if(k!=1){int P=T->p;C->p=m4(C->p-s*P*P);T->x=m4(T->x+s*s*P);} else {int X=T->x;C->p=m4(C->p-s*X*X);T->p=m4(T->p-s*s*X);} }}
static void contact(Pt*A,Pt*B,int ctl){int ua=A->r+A->l,ub=B->r+B->l,fa=abs(ua)==4,fb=abs(ub)==4;
 if(fa!=fb){Pt*F=fa?A:B,*S=fa?B:A;F->x=m4(F->x+S->x);S->p=m4(S->p-F->p);S->q^=1;return;}
 int push=1; if(A->q!=B->q){ if(A->q)turn(A,B);else turn(B,A);} else if(!A->q)push=ctl?(A->x==3&&B->x==3):(A->x&1)&&(B->x&1);
 if(push){int d=ub-ua;if(d&1)return;int e=d/2;if(abs(A->r+e)>2||abs(A->l+e)>2||abs(B->r-e)>2||abs(B->l-e)>2)return;A->r+=e;A->l+=e;B->r-=e;B->l-=e;}}
static Pt un(int i){Pt a;a.q=i%2;i/=2;a.p=i%4;i/=4;a.x=i%4;i/=4;a.l=i%5-2;a.r=i/5-2;return a;}
static int id(Pt a){return ((((a.r+2)*5+a.l+2)*4+a.x)*4+a.p)*2+a.q;}
int main(){for(int ctl=0;ctl<2;ctl++){char*seen=calloc(640000,1);long dup=0,en=0,fv=0,lin=0,pair=0,n=0,act=0;
 for(int i=0;i<800;i++)for(int j=0;j<800;j++){Pt A=un(i),B=un(j),a=A,b=B;contact(&a,&b,ctl);n++;int o=id(a)*800+id(b);act+=o!=i*800+j;dup+=seen[o];seen[o]=1;
  en+=(A.r+A.l+B.r+B.l!=a.r+a.l+b.r+b.l)||(A.r*A.r+A.l*A.l+B.r*B.r+B.l*B.l!=a.r*a.r+a.l*a.l+b.r*b.r+b.l*b.l);
  if(A.x<2&&A.p<2&&B.x<2&&B.p<2){int f[16];for(int w=0;w<16;w++){Pt c=A,d=B;c.x+=2*(w&1);c.p+=(w&2);d.x+=2*(w>>2&1);d.p+=2*(w>>3&1);contact(&c,&d,ctl);
     if(c.r!=a.r||c.l!=a.l||d.r!=b.r||d.l!=b.l||c.q!=a.q||d.q!=b.q||(c.x^a.x)&1||(c.p^a.p)&1||(d.x^b.x)&1||(d.p^b.p)&1)fv++;
     f[w]=(m4(c.x-a.x)>>1)|(m4(c.p-a.p)>>1)<<1|(m4(d.x-b.x)>>1)<<2|(m4(d.p-b.p)>>1)<<3;}
    for(int u=0;u<16;u++)for(int w=0;w<16;w++){lin+=f[u^w]!=(f[u]^f[w]);
     #define PR(a,b) (((a&1)&(b>>1&1))^((a>>1&1)&(b&1))^((a>>2&1)&(b>>3&1))^((a>>3&1)&(b>>2&1)))
     pair+=PR(f[u],f[w])!=PR(u,w);}}}
 printf("%s: states %ld changed %ld, same image twice %ld, energy/momentum wrong %ld, visible depends on fine %ld, not linear %ld, pairing broken %ld\n",ctl?"CONTROL push iff x=3":"RF contact",n,act,dup,en,fv,lin,pair);free(seen);}}
