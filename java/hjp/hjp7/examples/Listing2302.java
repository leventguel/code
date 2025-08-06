/* Listing2302.java */

class MyThread2302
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

public class Listing2302
{
  public static void main(String[] args)
  {
    MyThread2302 t = new MyThread2302();
    t.start();
    try {
      Thread.sleep(2000);
    } catch (InterruptedException e) {
      //nichts
    }
    t.stop();
  }
}