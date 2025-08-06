/* Listing2701.java */

import java.awt.*;

public class Listing2701
{
  public static void main(String[] args)
  {
    Frame frame = new Frame("Frame entfernen");
    frame.setSize(300,200);
    frame.setVisible(true);
    try {
       Thread.sleep(3000);
    } catch (InterruptedException e) {
       //nichts
    }
    frame.setVisible(false);
    frame.dispose();
    System.exit(0);
  }
}