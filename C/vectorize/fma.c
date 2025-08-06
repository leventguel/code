#include <immintrin.h>
#include <stdio.h>

int main(void)
{
  __m128d veca = _mm_setr_pd(1.0, 2.0);
  __m128d vecb = _mm_setr_pd(5.0, 10.0);
  __m128d vecc = _mm_setr_pd(7.0, 14.0);
  __m128d result = _mm_fmadd_pd(veca, vecb, vecc);

  double *res = (double*)&result;

  printf("%lf, %lf\n", res[0], res[1]);

  return 0;
}
