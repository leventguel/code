/* Beispiel1801.java */

import java.util.regex.*;

public class Beispiel1801
{
  public static void main(String[] args)
  {
    // Erzeugen eines Pattern-Objekts für den Ausdruck a*b
    Pattern p = Pattern.compile("a*b");

    // Erzeugen eines Matcher-Objekts für die Zeichenkette
    Matcher m = p.matcher("aaaaab");
		
    // Test, ob die Zeichenkette vom Ausdruck beschrieben wird
    boolean b = m.matches();  
  }
}