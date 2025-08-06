/* Beispiel3906.java */

import java.io.*;

public class Beispiel3906
{
  public static void main(String[] args)
  {
    PrimeNumberTools pt = new PrimeNumberTools();
    BufferedReader   in = new BufferedReader(
                          new InputStreamReader(
                          new DataInputStream(System.in)));
    int num;

    try {
      while (true) {
        System.out.print("Bitte eine Zahl eingeben: ");
        System.out.flush();
        num = (new Integer(in.readLine())).intValue();
        if (num == -1) {
          break;
        }
        pt.printPrimeFactors(num);
      }
    } catch (IOException e) {
      //nichts
    }
  }
}