#define N 256

int A[256][256], B[256][256], C[256][256];

int main(void)
{
  int i,j,k;

  for(i=0; i<N; i++)
    {
      for(j=0; j<N; j++)
	{
	  for(k=0; k<N; k++)
	    {
	      C[i][j] += A[i][k]*B[k][j];
	    }
	}
    }
  
  return 0;
}
