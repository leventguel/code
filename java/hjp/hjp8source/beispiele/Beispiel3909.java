/* Beispiel3909.java */

public class Beispiel3909
extends Thread
{
  static int cnt = 0;

  public static void main(String[] args)
  {
    Thread t1 = new Beispiel3909();
    Thread t2 = new Beispiel3909();
    t1.start();
    t2.start();
  }

  public void run()
  {
    while (true) {
      System.out.println(cnt++);
    }
  }
}