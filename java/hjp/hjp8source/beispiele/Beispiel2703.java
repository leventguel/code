/* Beispiel2703.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel2703
extends Frame
{
  private Image img;

  public static void main(String[] args)
  {
    Beispiel2703 wnd = new Beispiel2703();
  }

  public Beispiel2703()
  {
    super("Bitmap");
    setBackground(Color.lightGray);
    setSize(250,150);
    setVisible(true);
    //WindowListener
    addWindowListener(new WindowClosingAdapter(true));
    //Bild laden
    img = getToolkit().getImage("duke.gif");
    MediaTracker mt = new MediaTracker(this);
    mt.addImage(img, 0);
    try {
      //Warten, bis das Image vollständig geladen ist,
      mt.waitForAll();
    } catch (InterruptedException e) {
      //nothing
    }
    repaint();
  }

  public void paint(Graphics g)
  {
    if (img != null) {
      g.drawImage(img,40,40,this);
    }
  }
}