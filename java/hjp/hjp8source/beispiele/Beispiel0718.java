/* Beispiel0718.java */

public class Beispiel0718
{
  public static String getAndPrint(String s)
  {
    System.out.println(s);
    return s;
  }

  public static void main(String[] args)
  {
    Son son = new Son();
  }
}

class Father
{
  private String s1 = Beispiel0718.getAndPrint("Father.s1");

  public Father()
  {
    Beispiel0718.getAndPrint("Father.<init>");
  }
}

class Son
extends Father
{
  private String s1 = Beispiel0718.getAndPrint("Son.s1");

  public Son()
  {
    Beispiel0718.getAndPrint("Son.<init>");
  }
}