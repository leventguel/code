
/**
 * Write a description of class BasicOperationsOnArrayList here.
 * 
 * Create an ArrayList from an array of strings.
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.ArrayList;

public class BasicOperationsOnArrayList
{
  public static void main(String[] args) {
    // new empty ArrayList of people
    ArrayList<String> people = new ArrayList();
    // add some names
    people.add("Joe");
    people.add("Jasper");
    people.add("Dick");
    people.add("Abigail");
    // remove a name
    people.remove("Dick");
    // display the names in people
    for (String p: people) {
      //System.out.print(p + "    ");
      System.out.print(p + "\t\t");
    }
  }
}