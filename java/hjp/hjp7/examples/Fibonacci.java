/* Fibonacci.java */

public class Fibonacci
{
  private final static int N = 500000;
  private final int[] werte = new int[N]; 
  
  Fibonacci()
  {
    werte[0] = 0;
    werte[1] = 1;
  }
  
  private void fibonacci()
  {
    for (int i = 2; i < N; i++) {
      werte[i] = werte[i-1] + werte[i-2]; 
    }
  }
}