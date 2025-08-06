
/**
 * Write a description of class StudenInfo here.
 * 
 * Student information is in two arrays.
 * Find student number and report name.
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;

public class StudenInfo
{
  public static void main ( String [] args ) {
    String [] name = { "Joe" ,"Linda" ,"Mary" ,"Peter" ,"Lee" };
    int[] number = {123, 222, 345, 567, 890};
    Scanner kb = new Scanner(System.in);
    System.out.println(" Enter student number :");
    int toFind = kb.nextInt() ;
    for (int i=0; i<number.length; i++)
      if (toFind == number[i])
        System.out.println(name[i]);
  }
}