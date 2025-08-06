/* Beispiel4406.java */

import java.net.*;
import java.io.*;

public class Beispiel4406
{
  public static void main(String[] args)
  {
    if (args.length != 2) {
      System.err.println(
        "Usage: java Beispiel4406 <host> <file>"
      );
      System.exit(1);
    }
    
    try {
      // Aufbau der Connection
      URL url = new URL("http", args[0], 80, args[1]);

      InputStream in = url.openStream();
      int len;
      byte[] b = new byte[4096];
      while ((len = in.read(b)) != -1) {
        System.out.write(b, 0, len);
      }
      
      //Programm beenden
      in.close();
    } catch (IOException e) {
      System.err.println(e.toString());
      System.exit(1);
    }
  }
}