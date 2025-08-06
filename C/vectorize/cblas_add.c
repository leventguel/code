#include <gsl/gsl_cblas.h>
#include <stdio.h>

int main(void)
{
  static double a[4]={1,2,5,6};
  static double b[4]={3,4,7,8};
  static double c[4]={17,20,57,68};

  int N=2;
  double res;

  for (int i=0; i<N; i++)
    for(int j=0; j<N; j++)
      res = cblas_ddot(N, &a[N*i],1,&b[j],2);

  printf("%f\n", res);
  return 0;
}
