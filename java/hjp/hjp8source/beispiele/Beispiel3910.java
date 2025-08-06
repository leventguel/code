/* Beispiel3910.java */

public class Beispiel3910
extends Thread
{
  static int cnt = 0;

  public static void main(String[] args)
  {
    Thread t1 = new Beispiel3910();
    Thread t2 = new Beispiel3910();
    t1.start();
    t2.start();
  }

  public void run()
  {
    while (true) {
      synchronized (getClass()) {
        System.out.println(cnt++);
      }
    }
  }
}