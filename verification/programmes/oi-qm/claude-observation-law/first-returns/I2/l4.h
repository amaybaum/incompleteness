#include <stdio.h>
#include <stdlib.h>
#include <string.h>
typedef unsigned char u8;
static int LAW=1; /*0 REL 1 L4 2 RND*/
static inline u8 G(int l,int r){int s=(l+r); if(LAW==0)return s&3; if(LAW==1){s&=3;return (s&1)?s:0;} return ((l+r+1)/2)&3;}
#define W 1024
typedef struct{u8 p[W],c[W];}St; /* p: slice t-1, c: slice t */
static void step(St*s,int lo,int hi){u8 n[W];for(int i=lo;i<=hi;i++)n[i]=(G(s->c[i-1],s->c[i+1])+4-s->p[i])&3;
 memcpy(s->p+lo,s->c+lo,hi-lo+1);memcpy(s->c+lo,n+lo,hi-lo+1);}
static void rev(St*s){St t;memcpy(t.p,s->c,W);memcpy(t.c,s->p,W);*s=t;}
/* right carrier of value v at site m now: c[m]=v, p[m-1]=v ; left: c[m]=v,p[m+1]=v */
static void addR(St*s,int m,int v){s->c[m]=v;s->p[m-1]=v;}
static void addL(St*s,int m,int v){s->c[m]=v;s->p[m+1]=v;}
