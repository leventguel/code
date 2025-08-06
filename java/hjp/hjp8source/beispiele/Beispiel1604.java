/* Beispiel1604.java */

import java.util.*;

public class Beispiel1604
{
  public static void main(String[] args)
  {
    List woerter = new ArrayList();
    woerter.add("Es");
    woerter.add("war");
    woerter.add("einmal");
    
    woerter.forEach(System.out::println);
  }
}