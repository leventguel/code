/* Beispiel1603.java */

import java.util.*;
import java.util.function.*;

public class Beispiel1603
{
  public static void main(String[] args)
  {
    List woerter = new ArrayList();
    woerter.add("Es");
    woerter.add("war");
    woerter.add("einmal");
    
    woerter.forEach(new Consumer()  
    {
      public void accept(Object o)
      {
        System.out.println(o);
      }
    }); 
  }
}