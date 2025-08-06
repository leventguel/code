/* Beispiel4002.java */

import java.io.*;
import java.util.*;

public class Beispiel4002
{
  public static void main(String[] args)
  {
    try {
      FileOutputStream fs = new FileOutputStream("test1.ser");
      ObjectOutputStream os = new ObjectOutputStream(fs);
      Time time = new Time(10,20);
      os.writeObject(time);
      os.close();
    } catch (IOException e) {
      System.err.println(e.toString());
    }
  }
}