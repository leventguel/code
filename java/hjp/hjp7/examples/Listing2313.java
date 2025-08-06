/* Listing2313.java */

import java.util.*;

class Producer2313
extends Thread
{
  private Vector<String> v;

  public Producer2313(Vector<String> v)
  {
    this.v = v;
  }

  public void run()
  {
    String s;

    while (true) {
      synchronized (v) {
        s = "Wert "+Math.random();
        v.addElement(s);
        System.out.println("Produzent erzeugte "+s);
        v.notify();
      }
      try {
        Thread.sleep((int)(100*Math.random()));
      } catch (InterruptedException e) {
        //nichts
      }
    }
  }
}

class Consumer2313
extends Thread
{
   private Vector<String> v;

   public Consumer2313(Vector<String> v)
   {
      this.v = v;
   }

   public void run()
   {
      while (true) {
         synchronized (v) {
            if (v.size() < 1) {
               try {
                  v.wait();
               } catch (InterruptedException e) {
                  //nichts
               }
            }
            System.out.print(
              " Konsument fand "+ v.elementAt(0)
            );
            v.removeElementAt(0);
            System.out.println(" (verbleiben: "+v.size()+")");
         }
         try {
            Thread.sleep((int)(100*Math.random()));
         } catch (InterruptedException e) {
            //nichts
         }
      }
   }
}

public class Listing2313
{
   public static void main(String[] args)
   {
      Vector<String> v = new Vector<String>();

      Producer2313 p = new Producer2313(v);
      Consumer2313 c = new Consumer2313(v);
      p.start();
      c.start();
   }
}