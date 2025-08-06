/* Beispiel1213.java */

import java.io.*;

public class Beispiel1213
{
  public static void main(String[] args)
  {
    try (FileInputStream fin = new FileInputStream("test.txt")) {
      int b;
      while ((b = fin.read()) > -1) {
        // verarbeite b ...
      }
    } catch (IOException e) {
      e.printStackTrace();
    }
  }
}