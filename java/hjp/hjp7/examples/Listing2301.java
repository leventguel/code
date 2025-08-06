/* Listing2301.java */

class MyThread2301
extends Thread
{
  public void run()
  {
    int i = 0;
    while (true) {
      System.out.println(i++);
    }
  }
}

public class Listing2301
{
  public static void main(String[] args)
  {
    MyThread2301 t = new MyThread2301();
    t.start();
  }
}