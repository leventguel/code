/* Beispiel4601.java */

public class Beispiel4601
{
  public static void main(String[] args)
  {
    int key = Integer.parseInt(args[0]);
    String msg = args[1];
    for (int i = 0; i < msg.length(); ++i) {
      int c = (msg.charAt(i) - 'A' + key) % 26 + 'A';
      System.out.print((char)c);
    }
  }
}