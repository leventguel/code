/* Beispiel1708.java */

public class Beispiel1708
{
  public static void main(String[] args)
  {
    try {
      Runtime.getRuntime().exec("notepad");
    } catch (Exception e) {
      System.err.println(e.toString());
    }
  }
}