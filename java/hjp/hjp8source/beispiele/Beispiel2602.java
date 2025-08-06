/* Beispiel2602.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel2602
extends Window
{
  public static void main(String[] args)
  {
    final Beispiel2602 wnd = new Beispiel2602();
    wnd.setLocation(new Point(0,0));
    wnd.setSize(wnd.getToolkit().getScreenSize());
    wnd.setVisible(true);
    wnd.requestFocusInWindow();
    wnd.addMouseListener(
      new MouseAdapter()
      {
        public void mouseClicked(MouseEvent e) {
          wnd.setVisible(false);
          wnd.dispose();
          System.exit(0);
        }
      }
    );
  }

  public Beispiel2602()
  {
    super(new Frame());
    setBackground(Color.black);
  }

  public void paint(Graphics g)
  {
    g.setColor(Color.red);
    g.drawString(
      "Bildschirmgröße ist "+
      getSize().width+"*"+getSize().height,
      10,
      20
    );
    g.drawString("Bitte mit der Maus klicken",10,40);
  }
}