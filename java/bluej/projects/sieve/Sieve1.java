
/**
 * Beschreiben Sie hier die Klasse Sieve1.
 * 
 * Sieve of Eratosthenes
 * 
 * @author (Ihr Name) 
 * @version (eine Versionsnummer oder ein Datum)
 */

import javax.swing.JOptionPane;
import java.util.ArrayList;

public class Sieve1
{
  public static void main (String[] args) {
    // get limit from user
    String limitAsString = JOptionPane.showInputDialog("Enter upper limit:");
    int limit = Integer.parseInt(limitAsString);
    // set up the list of integers
    ArrayList<Integer> list = new ArrayList<>();
    for (int i = 0; i <= limit; i++) {
      list.add(i);
    }
    // apply he sieve technique
    for (int next=2; next<limit; next++) {
      if (list.get(next) != 0) {
        // cross off multiple of next
        int p = 2*next;
        while (p <= limit) {
          // cross of this element
          list.set(p, 0);
          p += next;
        }
      }
    }
    // display primes
    ArrayList<Integer> result = new ArrayList<>();
    for (int i = 2; i < limit; i++) {
      if (list.get(i) != 0) {
        result.add(i);
      }
    }
    JOptionPane.showMessageDialog(null, "primes < " + limit + " are: " + result);
  }
}