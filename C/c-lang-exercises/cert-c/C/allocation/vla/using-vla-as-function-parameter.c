#include <stdio.h>

int matrix_sum(size_t rows, size_t columns, int m[rows][columns])
{
  int total = 0;

  for(size_t row = 0; row < rows; row++)
    for(size_t col = 0; col < columns; col++)
      total += m[row][col];

  return total;
}

int main(void)
{
}
