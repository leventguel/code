/* Beispiel2207.java */

import java.io.*;

public class Beispiel2207
{
  public static void main(String[] args)
  {
    try {
      File tmp = File.createTempFile("xyz", ".tmp", null);
    } catch (IOException e) {
      System.out.println(e.toString());
    }
  }
}