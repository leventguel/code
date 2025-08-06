
/**
 * Beschreiben Sie hier die Klasse ArrayListFromArray.
 * 
 * Create an ArrayList from an array of strings.
 * 
 * @author (Ihr Name) 
 * @version (eine Versionsnummer oder ein Datum)
 */

import java.util.ArrayList;

public class ArrayListFromArray
{
  public static void main(String[] args) {
    // An array
    String[] name = {"Joe", "Jasper", "Abigail"};
    //  that will be used to provide
    //  initial data for an ArrayList
    ArrayList<String> nameAL = new ArrayList(name.length);
    
    // The add() method is used to append
    //  an element to the ArrayList
    for (String n: name) {
      nameAL.add(n);
    }
    // Printing an ArrayList results in each
    //  of its elements being displayed as
    //  in a comma-seperated list.
    System.out.println(nameAL);
  }
}