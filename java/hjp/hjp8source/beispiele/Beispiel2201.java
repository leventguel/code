/* Beispiel2201.java */

import java.io.*;
import java.util.*;

public class Beispiel2201
{
  public static void main(String[] args)
  {
    File file = new File(args[0]);
    GregorianCalendar cal = new GregorianCalendar();
    cal.setTime(new Date(file.lastModified()));
    System.out.print("Letzte Änderung: ");
    System.out.println(
      cal.get(Calendar.DATE) + "." +
      (cal.get(Calendar.MONTH)+1) + "." +
      cal.get(Calendar.YEAR) + " " +
      cal.get(Calendar.HOUR_OF_DAY) + ":" +
      cal.get(Calendar.MINUTE) + ":" +
      cal.get(Calendar.SECOND)
    );
  }
}