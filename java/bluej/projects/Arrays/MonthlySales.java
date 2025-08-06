
/**
 * Beschreiben Sie hier die Klasse MonthlySales.
 * 
 * From monthly sales calculate monthly average.
 * 
 * @author (Ihr Name) 
 * @version (eine Versionsnummer oder ein Datum)
 */

import java.util.Scanner;

public class MonthlySales
{
  public static void main(String[] args) {
    double[] sales = new double[12];
    Scanner kb = new Scanner(System.in);
    System.out.println("Enter monthly sales"
    + " enter -1 after last value");
    int numberMonths = 0;
    double aSale = kb.nextDouble(); // 1st month
    while (aSale != -1) {
      sales[numberMonths++] = aSale;
      aSale = kb.nextDouble();
    }
    double sum = 0;
    for (int i = 0; i<numberMonths; i++)
      sum +=sales[i];
    if (numberMonths > 0) System.out.println("average = " + (sum/numberMonths));
  }
}