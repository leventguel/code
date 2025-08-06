
/**
 * Write a description of class ValidateStudentNumber here.
 * 
 * A string provided by the user is examined
 * to determine whether or not it is numeric.
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;

public class ValidateStudentNumber
{
    public static void main(String[] args) {
      Scanner kb = new Scanner(System.in);
      System.out.println("Enter a number: ");
      String input = kb.next();
      
      // characters are examined one-by-one
      boolean valid = true;
      for (int i = 0; i < input.length(); i++) {
        char c = input.charAt(i);
        if(! Character.isDigit(c))
          valid = false;
      }
      if (valid) 
        System.out.println("Valid");
      else 
        System.out.println("Invalid");
    }
}
