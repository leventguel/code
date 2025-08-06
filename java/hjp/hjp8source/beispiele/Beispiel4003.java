/* Beispiel4003.java */

import java.io.*;
import java.util.*;

public class Beispiel4003
{
  public static void main(String[] args)
  {
    try {
      FileOutputStream fs = new FileOutputStream("test2.ser");
      ObjectOutputStream os = new ObjectOutputStream(fs);
      os.writeInt(123);
      os.writeObject("Hallo");
      os.writeObject(new Time(10, 30));
      os.writeObject(new Time(11, 25));
      os.close();
    } catch (IOException e) {
      System.err.println(e.toString());
    }
  }
}