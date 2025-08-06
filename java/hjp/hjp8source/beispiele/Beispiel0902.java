/* Beispiel0902.java */

public class Beispiel0902
{
  public static void main(String[] args)
  {
    System.out.println(
      "Grüße aus Hamburg".regionMatches(
        8,
        "Greetings from Australia",
        8,
        2
      )
    );
    System.out.println(
      "Grüße aus Hamburg".regionMatches(
        6,
        "Greetings from Australia",
        15,
        3
      )
    );
  }
}