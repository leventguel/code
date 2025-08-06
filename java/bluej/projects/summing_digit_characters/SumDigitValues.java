
/**
 * Write a description of class CharacterTypes here.
 * 
 * The sum of characters which are digits are calculated
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;

public class SumDigitValues
{
  public static void main(String[] args) {
    Scanner kb = new Scanner(System.in);
    System.out.println("Enter a line: ");
    String line = kb.nextLine();
    
    int sum = 0;
    // characters are examined one-by-one
    for (int i = 0; i < line.length(); i++) {
      char c = line.charAt(i);
      if(Character.isDigit(c)) {
        sum += Character.getNumericValue(c);
      }
    }
    System.out.println("sum = \t" + sum);
  }
}

