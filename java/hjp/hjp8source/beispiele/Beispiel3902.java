/* Beispiel3902.java */

class MyThread3902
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

public class Beispiel3902
{
  public static void main(String[] args)
  {
    MyThread3902 t = new MyThread3902();
    t.start();
    try {
      Thread.sleep(2000);
    } catch (InterruptedException e) {
      //nichts
    }
    t.stop();
  }
}