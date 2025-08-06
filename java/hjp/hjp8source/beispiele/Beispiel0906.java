/* Beispiel0906.java */

import java.util.StringJoiner;

public class Beispiel0906
{
  public static void main(String args[])
  {    
    StringJoiner joiner = new StringJoiner(", ", "{", "}");
    joiner.add("Es");
    joiner.add("war");
    joiner.add("einmal");
    joiner.add("eine");
    joiner.add("schöne");
    joiner.add("Prinzessin");
    
    System.out.println(joiner);
  }
}