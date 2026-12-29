#define NOMAIN
#include "hit.c"
static unsigned long long rs=88172645463325252ULL;static unsigned R(int n){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return (unsigned)((rs>>20)%n);}
static int C=L/2;
static void ini(){hi[0]=hi[1]=hi[2]=L-4;lo[0]=lo[1]=lo[2]=3;clr();}
static void ev(int n){for(int s=0;s<n&&!edge;s++){step();if(!edge)shrink();}}
static void grab(P*p){p->n=0;if(hi[0]<0)return;for(int t=0;t<2;t++)for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++){int v=(t?b:a)[I(i,j,k)];if(v&&p->n<59999){p->t[p->n]=t;p->x[p->n]=i-C;p->y[p->n]=j-C;p->z[p->n]=k-C;p->v[p->n++]=v;}}}
/* phase, axis permutation, reflection, sign */
static P Q[40];
static void phases(P*p){for(int f=0;f<p->T;f++){clr();for(int g=0;g<p->n;g++)put(p->t[g],C+p->x[g],C+p->y[g],C+p->z[g],p->v[g]);ev(f);grab(&Q[f]);Q[f].T=p->T;for(int q=0;q<3;q++)Q[f].d[q]=p->d[q];Q[f].sg=p->sg;}}
static void orient(P*s,P*o,int perm,int fl,int sg){*o=*s;for(int g=0;g<s->n;g++){int c[3]={s->x[g],s->y[g],s->z[g]},e[3];for(int q=0;q<3;q++)e[q]=c[(q+perm)%3]*((fl>>q&1)?-1:1);o->x[g]=e[0];o->y[g]=e[1];o->z[g]=e[2];o->v[g]=sg*s->v[g];}for(int q=0;q<3;q++)o->d[q]=s->d[(q+perm)%3]*((fl>>q&1)?-1:1);}
static void addp(P*p,int x,int y,int z){for(int g=0;g<p->n;g++)put(p->t[g],C+x+p->x[g],C+y+p->y[g],C+z+p->z[g],p->v[g]);}
static T FA[N],FB[N];static P tg,pr,tq,pq,pt,gT,gP,gB;
static int same(P*x,P*y){ /* compare as sorted lists: both come from grab order */ if(x->n!=y->n)return 0;for(int g=0;g<x->n;g++)if(x->t[g]!=y->t[g]||x->x[g]!=y->x[g]||x->y[g]!=y->y[g]||x->z[g]!=y->z[g]||x->v[g]!=y->v[g])return 0;return 1;}
static int subset(P*x){for(int g=0;g<x->n;g++)if((x->t[g]?b:a)[I(C+x->x[g],C+x->y[g],C+x->z[g])]!=x->v[g])return 0;return 1;}
static int hitmain(int ac,char**av){ /* hits target proj shots rT W */
 load(av[2],&tg);load(av[3],&pr);int shots=atoi(av[4]);double r=atof(av[5]),W=atof(av[6]);static P TQ[40];
 ini();phases(&tg);memcpy(TQ,Q,sizeof(P)*tg.T);phases(&pr);
 int ed1=0,ed2=0;int mov=tg.d[0]||tg.d[1]||tg.d[2];double cr=W*sqrt(3);int hits=0,surv=0,s10=0,intt=0,int10=0,projok=0,both=0,kick=0,ofc=0,ofchit=0,comp=0;
 for(int n=0;n<shots;n++){ tq=TQ[R(tg.T)];pq=Q[R(pr.T)];int pm=R(3),fl=R(8),sg=R(2)?1:-1;orient(&pq,&pt,pm,fl,sg);
  int nd=0;for(int q=0;q<3;q++)if(pt.d[q])nd++;int D=nd==3?6:7;int per=pr.T,dd=0;for(int q=0;q<3;q++)if(abs(pt.d[q])>dd)dd=abs(pt.d[q]);double vv=(double)dd/per;int off[3];for(int q=0;q<3;q++)off[q]=(int)R(7)-3-(pt.d[q]>0?D:pt.d[q]<0?-D:0);
  int th=(int)(D/vv+.5); double vT[3],vP[3];for(int q=0;q<3;q++){vT[q]=(double)tg.d[q]/tg.T;vP[q]=(double)pt.d[q]/per;}
  /* moving target: aim at where it will be */ if(mov)for(int q=0;q<3;q++)off[q]+=(int)lrint(vT[q]*th);
  int skip=0;if(mov&&vT[0]==vP[0]&&vT[1]==vP[1]&&vT[2]==vP[2])skip=1; if(skip){n--;continue;}
  int cT=(tq.x[0]+tq.y[0]+tq.z[0]+tq.t[0])&1,cP=(pt.x[0]+pt.y[0]+pt.z[0]+pt.t[0]+off[0]+off[1]+off[2])&1;
  int t1=th+(int)ceil(3*cr),t2=th+(int)ceil(10*cr);
  /* target mean centre */ double c0[3]={0,0,0};for(int g=0;g<tq.n;g++){c0[0]+=tq.x[g];c0[1]+=tq.y[g];c0[2]+=tq.z[g];}for(int q=0;q<3;q++)c0[q]/=tq.n;
  clr();addp(&tq,0,0,0);double ET=Etot(0);ev(t1);grab(&gT);clr();addp(&pt,off[0],off[1],off[2]);double EP=Etot(0);ev(t1);grab(&gP);
  clr();for(int g=0;g<gT.n;g++)put(gT.t[g],C+gT.x[g],C+gT.y[g],C+gT.z[g],gT.v[g]);for(int g=0;g<gP.n;g++)put(gP.t[g],C+gP.x[g],C+gP.y[g],C+gP.z[g],gP.v[g]);grab(&gB);static P gS;gS=gB;
  clr();addp(&tq,0,0,0);addp(&pt,off[0],off[1],off[2]);ev(t1);grab(&gB);int other=(cT!=cP)&&strcmp(av[7],"2")!=0;if(other)ofc++;
  if(edge)ed1++;if(edge||same(&gB,&gS))continue; hits++;if(other)ofchit++;
  int ok[2],it[2];for(int z=0;z<2;z++){int t=z?t2:t1;if(z){ev(t2-t1);if(edge)ed2++;}ok[z]=0;double bestE=-1;int bm=0;
   if(!edge){for(int f=mov?5:10;f<=(mov?15:10);f++)for(int i=-2;i<=2;i++)for(int j=-2;j<=2;j++)for(int k=-2;k<=2;k++){double x=C+c0[0]+vT[0]*t*f/10+i,y=C+c0[1]+vT[1]*t*f/10+j,zz=C+c0[2]+vT[2]*t*f/10+k;double e=Eball(x,y,zz,r);if(e>=ET/2&&e>bestE&&e>=Eball(x,y,zz,2*r)/2){bestE=e;bm=abs(i)+abs(j)+abs(k)>1;ok[z]=1;}}}
   it[z]=0;if(!edge){ if(z==0)it[0]=subset(&gT);else {/* free target at t2 */ static P sv;grab(&sv);clr();addp(&tq,0,0,0);ev(t2);grab(&gT);clr();for(int g=0;g<sv.n;g++)put(sv.t[g],C+sv.x[g],C+sv.y[g],C+sv.z[g],sv.v[g]);it[1]=subset(&gT);}}
   if(!z&&ok[0]&&bm&&!mov)kick++;}
  surv+=ok[0];s10+=ok[1];intt+=it[0];int10+=it[1]; double Ee=Etot(0);if(Ee<3*(ET+EP))comp++;}
 printf("%-14s <- %-10s shots %d (other colour %d, hits among them %d) hits %d | survive@3cr %d (%.0f%%) @10cr %d (%.0f%%) | exactly intact @3 %d @10 %d | displaced %d | total stays cold@10 %d | edge %d %d\n",strrchr(av[2],'/')+1,strrchr(av[3],'/')+1,shots,ofc,ofchit,hits,surv,100.*surv/(hits?hits:1),s10,100.*s10/(hits?hits:1),intt,int10,kick,comp,ed1,ed2);return 0;}
static int dust(int ac,char**av){ /* dust pat p n H */ load(av[2],&tg);double p=atof(av[3]);int n=atoi(av[4]);int H=atoi(av[5]);ini();int tt[5]={5,10,20,40,60},ok[5]={0},cold[5]={0};int par=(tg.x[0]+tg.y[0]+tg.z[0]+tg.t[0])&1;unsigned th=(unsigned)(p*1e6);double Eb=0,Ed[5]={0},hot0=0;
 for(int r=0;r<n;r++){clr();addp(&tg,0,0,0);for(int t=0;t<2;t++)for(int i=-H;i<=H;i++)for(int j=-H;j<=H;j++)for(int k=-H;k<=H;k++)if(((i+j+k+t-par)&1)==0&&i*i+j*j+k*k>12&&R(1000000)<th)put(t,C+i,C+j,C+k,R(2)?1:-1);
  double E0=Etot(0);Eb+=E0;int t=0;for(int q=0;q<5;q++){ev(tt[q]-t);t=tt[q];if(edge)break;int np=t/5;/* mover at multiple of 5: pattern shifts d*t/T, sign */ int f=0;P*u=&tg;int s=1,sh[3];if(tg.T==5){for(int g=0;g<3;g++)sh[g]=tg.d[g]*np;}else{for(int g=0;g<3;g++)sh[g]=tg.d[g]/2*np;if(np&1)s=-1;}
    f=1;for(int g=0;g<u->n;g++)if((u->t[g]?b:a)[I(C+u->x[g]+sh[0],C+u->y[g]+sh[1],C+u->z[g]+sh[2])]!=s*u->v[g]){f=0;break;}ok[q]+=f;double E=Etot(0);Ed[q]+=E;if(E<2*E0)cold[q]++;}}
 (void)hot0;printf("dust %s p=%g: mean E0 %.1f; intact at t=5,10,20,40,60: %d %d %d %d %d of %d; E growth %.2f %.2f %.2f %.2f %.2f; still cold %d %d %d %d %d\n",av[2],p,Eb/n,ok[0],ok[1],ok[2],ok[3],ok[4],n,Ed[0]/Eb,Ed[1]/Eb,Ed[2]/Eb,Ed[3]/Eb,Ed[4]/Eb,cold[0],cold[1],cold[2],cold[3],cold[4]);return 0;}
static int heat(int ac,char**av){ /* heat pat h n r pre */ load(av[2],&tg);int h=atoi(av[3]),n=atoi(av[4]);double r=atof(av[5]);ini();int tt[5]={0,4,8,16,24};double s[5]={0},s2[5]={0},sb[5]={0};int H=28;double cx=0,cy=0,cz=0,ET;for(int g=0;g<tg.n;g++){cx+=tg.x[g];cy+=tg.y[g];cz+=tg.z[g];}cx/=tg.n;cy/=tg.n;cz/=tg.n;clr();addp(&tg,0,0,0);ET=Etot(0);
 for(int q=0;q<n;q++){double e[2][5];unsigned long long s0=rs;for(int w=0;w<2;w++){rs=s0+0*w;clr();for(int t=0;t<2;t++)for(int i=-H;i<=H;i++)for(int j=-H;j<=H;j++)for(int k=-H;k<=H;k++){int v=(int)R(2*h+1)-h;if(v)put(t,C+i,C+j,C+k,v);}if(w==0)addp(&tg,0,0,0);int t=0;for(int z=0;z<5;z++){ev(tt[z]-t);t=tt[z];double f=(double)t/tg.T;e[w][z]=Eball(C+cx+f*tg.d[0],C+cy+f*tg.d[1],C+cz+f*tg.d[2],r);}}
  for(int z=0;z<5;z++){double d=e[0][z]-e[1][z];s[z]+=d;s2[z]+=d*d;sb[z]+=e[1][z];}}
 printf("heat %s h=%d body E %.1f: extra energy in ball at t=0,4,8,16,24:",av[2],h,ET);for(int z=0;z<5;z++)printf(" %.1f+-%.1f (bg %.0f)",s[z]/n,sqrt((s2[z]/n-s[z]*s[z]/n/n)/n),sb[z]/n);printf("\n");return 0;}
int main(int ac,char**av){if(!strcmp(av[1],"hits"))return hitmain(ac,av);if(!strcmp(av[1],"dust"))return dust(ac,av);return heat(ac,av);}
