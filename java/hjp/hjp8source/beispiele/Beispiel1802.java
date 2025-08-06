/* Beispiel1802.java */

import java.util.regex.*;

public class Beispiel1802
{
  public static void main(String[] args)
  {
    // Testet die Zeichenkette auf das Pattern
    boolean b = Pattern.matches("a*b", "aaaaab");
  }
}