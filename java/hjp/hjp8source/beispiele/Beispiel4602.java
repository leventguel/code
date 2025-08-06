/* Beispiel4602.java */

public class Beispiel4602
{
  public static void main(String[] args)
  {
    int key = Integer.parseInt(args[0]);
    String msg = args[1];
    for (int i = 0; i < msg.length(); ++i) {
      System.out.print((char)(msg.charAt(i) ^ key));
    }
  }
}