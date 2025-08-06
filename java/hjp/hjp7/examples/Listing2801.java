/* Listing2801.java */

import java.awt.*;
import java.awt.event.*;

public class Listing2801
extends Frame
{
  public static void main(String[] args)
  {
    Listing2801 wnd = new Listing2801();
  }

  public Listing2801()
  {
    super("Nachrichtentransfer");
    setBackground(Color.lightGray);
    setSize(300,200);
    setLocation(200,100);
    setVisible(true);
  }

  public void paint(Graphics g)
  {
    g.setFont(new Font("Serif",Font.PLAIN,18));
    g.drawString("Zum Beenden bitte ESC drücken...",10,50);
  }
}