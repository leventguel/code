/* Beispiel1809.java */

import java.util.*;
import java.text.*;

public class Beispiel1809
{
  public static void print(Calendar cal, int style)
  {
    DateFormat df;
    df = DateFormat.getDateInstance(style);
    System.out.print(df.format(cal.getTime()) + " / ");
    df = DateFormat.getTimeInstance(style);
    System.out.println(df.format(cal.getTime()));
  }

  public static void main(String[] args)
  {
    GregorianCalendar now = new GregorianCalendar();
    print(now, DateFormat.SHORT);
    print(now, DateFormat.MEDIUM);
    print(now, DateFormat.LONG);
    print(now, DateFormat.FULL);
    print(now, DateFormat.DEFAULT);
  }
}