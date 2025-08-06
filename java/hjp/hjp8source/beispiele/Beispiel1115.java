/* Beispiel1115.java */ 

public class Beispiel1115
{
  public static void printTable(DoubleMethod meth)
  {
    System.out.println("Wertetabelle " + meth.toString());
    for (double x = 0.0; x <= 5.0; x += 1) {
      System.out.println(" " + x + " -> " + meth.compute(x));
    }
  }

  public static void main(String[] args)
  {
    int x = 17;
    printTable(v -> x * v); 
  }
}