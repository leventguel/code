/* Beispiel1906.java */

import java.io.*;

public class Beispiel1906
{
  public static void main(String[] args)
  {
    FileReader f;
    int c;

    try {
      f = new FileReader("/etc/hosts");
      while ((c = f.read()) != -1) {
         System.out.print((char)c);
      }
      f.close();
    } catch (IOException e) {
      System.out.println("Fehler beim Lesen der Datei");
    }
  }
}