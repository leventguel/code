
/**
 * Write a description of class Args here.
 * 
 * Print the values passed to the program
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

public class Args
{
  public static void main(String[] args) {
    System.out.println("The elements of args:");
    for (String s: args)
      System.out.println(" " + s);
  }
}