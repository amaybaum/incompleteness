import re
s=open('K1/k13.c').read();i=s.index('int main(){')
open('K1/k14.c','w').write(s[:i]+r'''
static I *ta,*tb;static int same(){ // equal up to c + c' chi
 if(D==1){int u=a[0]-ta[0];for(int i=0;i<V;i++)if(a[i]-ta[i]!=u||b[i]-tb[i]!=u)return 0;return 1;}
 int u[2],v[2];u[0]=a[0]-ta[0];u[1]=a[1]-ta[1];v[0]=b[0]-tb[0];v[1]=b[1]-tb[1];if(u[0]!=v[1]||u[1]!=v[0])return 0;
 for(int i=0;i<V;i++){int p=(i%L+i/L%L+i/L/L)&1;if(a[i]-ta[i]!=u[p]||b[i]-tb[i]!=v[p])return 0;}return 1;}
int main(){int c[][4]={{4,1,2,2000},{6,1,2,2000},{8,1,2,2000},{12,1,2,1000},{16,1,2,1000},{2,3,2,2000},{4,3,1,200},{4,3,3,200}};
 for(int j=0;j<8;j++){net(c[j][0],c[j][1]);ta=malloc(4*V);tb=malloc(4*V);int per=0,hot=0,und=0,still=0,mx=0;for(int n=0;n<c[j][3];n++){
  for(int i=0;i<V;i++){a[i]=(I)(U()*(c[j][2]+1));b[i]=(I)(U()*(c[j][2]+1));}
  LL T=1;LL l=0;int st=2;memcpy(ta,a,4*V);memcpy(tb,b,4*V);
  for(LL t=0;t<1<<16;t++){step(0);l++;if(same()){st=0;break;}if(l==T){T*=2;l=0;memcpy(ta,a,4*V);memcpy(tb,b,4*V);}if(t%256==0&&E3()/3>60LL*V){st=1;break;}}
  if(st==0){per++;if(l>mx)mx=l;if(l==1)still++;}else if(st==1)hot++;else und++;}
  printf("d%d side %d start 0..%d: periodic %d (longest %d), hot %d, undecided %d\n",D,L,c[j][2],per,mx,hot,und);}
 // wrap: side 64
 net(64,3);k[0]=k[1]=k[2]=2*M_PI*3/64;w=k[0];for(int q=24;q<=40;q+=16){start(q/8.,1,.1);double r,i;amp(0,&r,&i);double r00=r,i00=i;printf("wrap q %d:",q);
  for(int t=1;t<=q*q*.4;t++){step(q);if(t%(q*q/20)==0){amp(t,&r,&i);printf(" %.2f:%.2f",t/(double)q/q,(r*r00+i*i00)/(r00*r00+i00*i00));}}printf("\n");}
}''')
