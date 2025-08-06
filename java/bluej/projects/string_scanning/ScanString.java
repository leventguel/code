
/**
 * Write a description of class ScanString here.
 * 
 * Display token in a scanned string.
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;

public class ScanString
{
  public static void main(String[] args) {
    String sample = "one                two\tthree";
    
    Scanner s = new Scanner(sample);
    
    System.out.println("<<<<" + sample + ">>>>");
    while (s.hasNext()) {
      String token = s.next();
      System.out.println(token);
    }
    System.out.println("<<<< end of tokens >>>>");
  }
}
