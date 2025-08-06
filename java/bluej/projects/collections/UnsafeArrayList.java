
/**
 * Write a description of class UnsafeArrayList here.
 * 
 * Declaring an ArrayList that is not typesafe.
 * Not a recommended practice, but something
 * you might see in legacy code (OldStyle).
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;
import java.util.ArrayList;
import java.util.Random;

public class UnsafeArrayList
{
  public static void main(String[] args) {
    // No type specification for people.
    // Hence, any old object will do
    ArrayList people = new ArrayList();
    // add some elements
    people.add("Abigail");
    people.add("Jim");
    // these two adds are for demonstration
    people.add(System.out);
    people.add(new Random());
    //display the people
    for (Object p: people) {
      System.out.println(p);
    }
  }
}