/* Beispiel1114.java */

public class Beispiel1114
{
  public static double summe(DoubleMethod f, int von, int bis)
  {
    double ret = 0;
    for (int i = von; i <= bis; ++i) 
    {
      ret += f.compute(i);
    }
    return ret;
  }
  
  public static void main(String[] args)
  {
    //1 + 2 + 3 + ... + n ergibt n(n+1)/2
    System.out.println(summe(x -> x, 1, 100));
    
    //1 + 1/2 + 1/4 + 1/8 + ... strebt gegen 2
    System.out.println(summe(x -> 1 / Math.pow(2, x), 0, 40));
    
    //1 - 1/3 + 1/5 - 1/7 + ... strebt gegen pi/4
    DoubleMethod f = x -> Math.pow(-1, x) / (2 * x + 1);
    System.out.println(4 * summe(f, 0, 10000000));
  }
}