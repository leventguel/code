/* Beispiel3904.java */

class A3904
{
  int irgendwas;
  //...
}

class B3904
extends A3904
implements Runnable
{
   public void run()
   {
      int i = 0;
      while (true) {
         if (Thread.interrupted()) {
            break;
         }
         System.out.println(i++);
      }
   }
}

public class Beispiel3904
{
   public static void main(String[] args)
   {
      B3904 b = new B3904();
      Thread t = new Thread(b);
      t.start();
      try {
         Thread.sleep(1000);
      } catch (InterruptedException e){
         //nichts
      }
      t.interrupt();
   }
}