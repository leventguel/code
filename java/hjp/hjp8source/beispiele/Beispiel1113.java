/* Beispiel1113.java */

public class Beispiel1113
{
  public static void printTable(DoubleMethod meth)
  {
    System.out.println("Wertetabelle fuer " + meth.toString());
    for (double x = 0.0; x <= 5.0; x += 1) {
      System.out.println(" " + x + " -> " + meth.compute(x));
    }
  }

  public static void main(String[] args)
  {
    printTable((double v) -> { return v * v;});    //Quadrat
    printTable((double v) -> { return 2.0 * v;});  //Verdoppelung
    printTable((double v) -> { return v / 2.0;});  //Halbierung
  }
}