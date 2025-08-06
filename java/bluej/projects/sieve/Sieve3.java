
/**
 * Beschreiben Sie hier die Klasse Sieve3.
 * 
 * Sieve of Eratosthenes using 4 methods including main
 * 
 * @author (Ihr Name) 
 * @version (eine Versionsnummer oder ein Datum)
 */

import javax.swing.JOptionPane;
import javax.swing.JScrollPane;
import javax.swing.JTextArea;
import java.util.ArrayList;
import java.util.List;
import java.util.ListIterator;
import javax.swing.JFrame;
import java.awt.*;

public class Sieve3
{
  public static void main(String[] args) {
    int limit = getLimitFromUser();
    ArrayList<Integer> result = applySieve(limit);
    displayResults(result);
  }
  
  // Method to split an ArrayList into smaller ArrayLists
  public static <T> List<ArrayList<T>> splitArrayList(ArrayList<T> original, int size) {
    List<ArrayList<T>> subLists = new ArrayList<>();

        for (int i = 0; i < original.size(); i += size) {
            int end = Math.min(i + size, original.size());
            subLists.add(new ArrayList<>(original.subList(i, end)));
        }

        return subLists;
    }
  
  public static void
  displayResults(ArrayList<Integer> listOfPrimes)
  {
    ArrayList<String> subl = new ArrayList<>();
    for (Integer i: listOfPrimes) {
        subl.add(i.toString());
    }
    
    int splitSize = 10;
    List<ArrayList<String>> sublists = splitArrayList(subl, splitSize);
    int sublSize = sublists.size();
    String formatted = "";
    
    for (int i=0; i < sublSize; i++) {
      formatted += String.format("%s\n", sublists.get(i));
    }
    
    JOptionPane.showMessageDialog(null, "list of primes: \n" + formatted);
  }
  
  public static int getLimitFromUser() {
    String limitAsString = JOptionPane.showInputDialog("Enter upper limit:");
    int number = Integer.parseInt(limitAsString);
    return number;
  }
  
  public static ArrayList<Integer> applySieve(int upperlimit) {
    // set up the list of integers
    ArrayList<Integer> list = new ArrayList<>();
    for (int i=0; i <= upperlimit; i++) {
      list.add(i);
    }
    // apply the sieve technique
    for (int next=2; next < upperlimit; next++) {
      if(list.get(next) != 0) {
        // cross off multiple of next
        int p = 2*next;
        while (p <= upperlimit) {
          // cross off this element
          list.set(p, 0);
          p += next;
        }
      }
    }
    // the list of primes to return
    ArrayList<Integer> result = new ArrayList<>();
    for (int i=2; i < upperlimit; i++) {
      if (list.get(i) != 0) {
        result.add(i);
      }
    }
    return result;
  }
}