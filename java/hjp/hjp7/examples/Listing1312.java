/* Listing1312.java */

import java.io.*;

public class Listing1312
{
  public static void main(String[] args) {
    
    FileInputStream fin = null;  
    try {
      fin = new FileInputStream("test.txt");
      int b;
      while ((b = fin.read()) > -1) {
        // verarbeite b ...
      }                          
    }
    catch (IOException e) {
      e.printStackTrace();
    }
    finally {
      if (fin != null) {
        try {
          fin.close();
        }
        catch (IOException e) {
          e.printStackTrace();
        }
      }
    }
  }
}