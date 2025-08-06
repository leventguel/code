/* Beispiel1908.java */

import java.io.*;

public class Beispiel1908
{
  public static void main(String[] args)
  {
    BufferedReader f;
    String line;

    try {
      f = new BufferedReader(
          new FileReader("/etc/hosts"));
      while ((line = f.readLine()) != null) {
        System.out.println(line);
      }
      f.close();
    } catch (IOException e) {
      System.out.println("Fehler beim Lesen der Datei");
    }
  }
}