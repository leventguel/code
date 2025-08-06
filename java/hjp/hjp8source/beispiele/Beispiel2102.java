/* Beispiel2102.java */

import java.io.*;

public class Beispiel2102
{
  public static void main(String[] args)
  {
    try {
      RandomAccessFile f1 = new RandomAccessFile(
        args[0], "rw"
      );
      long len = f1.length();
      f1.setLength(2 * len);
      for (long i = 0; i < len; ++i) {
        f1.seek(i);
        int c = f1.read();
        f1.seek(2 * len - i - 1);
        f1.write(c);
      }
      f1.close();
    } catch (IOException e) {
      System.err.println(e.toString());
    }
  }
}