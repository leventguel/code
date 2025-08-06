/* Beispiel4004.java */

import java.io.*;
import java.util.*;

public class Beispiel4004
{
  public static void main(String[] args)
  {
    try {
      FileInputStream fs = new FileInputStream("test1.ser");
      ObjectInputStream is = new ObjectInputStream(fs);
      Time time = (Time)is.readObject();
      System.out.println(time.toString());
      is.close();
    } catch (ClassNotFoundException e) {
      System.err.println(e.toString());
    } catch (IOException e) {
      System.err.println(e.toString());
    }
  }
}