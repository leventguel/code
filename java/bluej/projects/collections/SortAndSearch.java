
/**
 * Beschreiben Sie hier die Klasse SortAndSearch.
 * 
 * An array of names is sorted and then
 * searched for a specific name
 * 
 * @author (Ihr Name) 
 * @version (eine Versionsnummer oder ein Datum)
 */

import java.util.Scanner;
import java.util.Arrays;

public class SortAndSearch
{
  public static void main(String[] args) {
    String[] name = {"Joe","Linda","Mary","Peter","Lee","Patricia"};
    Arrays.sort(name);
    Scanner kb = new Scanner(System.in);
    System.out.println("Enter a name: ");
    String toFind = kb.next();
    int foundAt = Arrays.binarySearch(name, toFind);
    if (foundAt >= 0) {
      System.out.println("Found in position " + foundAt);
    }
    else
    {
      System.out.println("Not Found ");
    }
  }
}