
/**
 * Write a description of class TotalQuantity here.
 * 
 * Four lines are read where each line contains
 * an item name, a comma, and a quantity
 * with no embedded spaces.
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;

public class TotalQuantity
{
  public static void main(String[] args) {
    Scanner kb = new Scanner(System.in);
    int totalQty = 0;
    
    for (int i = 0; i < 4; i++) {
      System.out.println("Enter next line: ");
      String line = kb.nextLine();
      int commaAt = line.indexOf(",");
      
      String qtyAsString = line.substring(commaAt+1);
      int qty = Integer.parseInt(qtyAsString);
      totalQty += qty;
    }
    System.out.println("total = " + totalQty);
  }
}