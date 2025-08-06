/* Beispiel4005.java */

import java.io.*;
import java.util.*;

public class Beispiel4005
{
  public static void main(String[] args)
  {
    try {
      FileInputStream fs = new FileInputStream("test2.ser");
      ObjectInputStream is = new ObjectInputStream(fs);
      System.out.println("" + is.readInt());
      System.out.println((String)is.readObject());
      Time time = (Time)is.readObject();
      System.out.println(time.toString());
      time = (Time)is.readObject();
      System.out.println(time.toString());
      is.close();
    } catch (ClassNotFoundException e) {
      System.err.println(e.toString());
    } catch (IOException e) {
      System.err.println(e.toString());
    }
  }
}