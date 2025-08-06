/* Beispiel3901.java */

class MyThread3901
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

public class Beispiel3901
{
  public static void main(String[] args)
  {
    MyThread3901 t = new MyThread3901();
    t.start();
  }
}