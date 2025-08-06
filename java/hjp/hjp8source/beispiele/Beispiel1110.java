/* Beispiel1110.java */

public class Beispiel1110
{
  public static void main(String[] args)
  {
    DoubleMethod meth = new DoubleMethod() 
    {
      public double compute(double v) {
        return Math.sqrt(v);  
      }
    };
    
    for (double x = 0.0; x <= 5.0; x += 1) {
      System.out.println(x + "->" + meth.compute(x));
    }
  }
}