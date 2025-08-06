/* Beispiel1111.java */

public class Beispiel1111
{
  public static void main(String[] args)
  {
    DoubleMethod meth = (double v) -> { return Math.sqrt(v); }; 
    for (double x = 0.0; x <= 5.0; x += 1) {
      System.out.println(x + " -> " + meth.compute(x));
    }
  }
}