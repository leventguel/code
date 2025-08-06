/* Beispiel2706.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel2706
extends Frame
{
  int cnt = 0;

  public static void main(String[] args)
  {
    Beispiel2706 wnd = new Beispiel2706();
    wnd.setSize(250,150);
    wnd.setVisible(true);
    wnd.startAnimation();
  }

  public Beispiel2706()
  {
    super("Animierter Zähler");
    setBackground(Color.lightGray);
    addWindowListener(new WindowClosingAdapter(true));
  }

  public void startAnimation()
  {
    while (true) {
      repaint();
    }
  }

  public void paint(Graphics g)
  {
    ++cnt;
    g.drawString("Counter = "+cnt,10,50);
    try {
      Thread.sleep(1000);
    } catch (InterruptedException e) {
    }
  }
}