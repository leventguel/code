/* Listing1202.java */

public class Listing1202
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