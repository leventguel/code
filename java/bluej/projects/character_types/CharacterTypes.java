
/**
 * Write a description of class CharacterTypes here.
 * 
 * A string provided by the user is examined 
 * character by character to determine its type.
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;

public class CharacterTypes
{
  public static void main(String[] args) {
    Scanner kb = new Scanner(System.in);
    System.out.println("Enter a line: ");
    String line = kb.nextLine();
  
    // characters are examined one-by-one
    for (int i = 0; i < line.length(); i++) {
      char c = line.charAt(i);
      if (Character.isLetter(c))
        System.out.println(i + "\t" + c + "\t\tletter");
      else if(Character.isDigit(c))
        System.out.println(i + "\t" + c + "\t\tdigit");
      else
        System.out.println(i + "\t" + c + "\t\tother");
    }
  }
}
