/* Listing0818.java */

public class Listing0818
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
  private String s1 = Listing0818.getAndPrint("Father.s1");

  public Father()
  {
    Listing0818.getAndPrint("Father.<init>");
  }
}

class Son
extends Father
{
  private String s1 = Listing0818.getAndPrint("Son.s1");

  public Son()
  {
    Listing0818.getAndPrint("Son.<init>");
  }
}