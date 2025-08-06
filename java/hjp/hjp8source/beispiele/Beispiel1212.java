/* Beispiel1212.java */

import java.io.*;

public class Beispiel1212
{
  public static void main(String[] args)
  {
    FileInputStream fin = null;  
    try {
      fin = new FileInputStream("test.txt");
      int b;
      while ((b = fin.read()) > -1) {
        // verarbeite b ...
      }                          
    } catch (IOException e) {
      e.printStackTrace();
    } finally {
      if (fin != null) {
        try {
          fin.close();
        } catch (IOException e) {
          e.printStackTrace();
        }
      }
    }
  }
}