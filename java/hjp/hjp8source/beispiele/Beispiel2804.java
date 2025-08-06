/* Beispiel2804.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel2804
extends Frame
{
  public static void main(String[] args)
  {
    Beispiel2804 wnd = new Beispiel2804();
  }

  public Beispiel2804()
  {
     super("Nachrichtentransfer");
     setBackground(Color.lightGray);
     setSize(300,200);
     setLocation(200,100);
     setVisible(true);
     addKeyListener(
       new KeyAdapter() {
         public void keyPressed(KeyEvent event)
         {
           if (event.getKeyCode() == KeyEvent.VK_ESCAPE) {
             setVisible(false);
             dispose();
             System.exit(0);
           }
         }
       }
     );
   }

  public void paint(Graphics g)
  {
    g.setFont(new Font("Serif",Font.PLAIN,18));
    g.drawString("Zum Beenden bitte ESC drücken...",10,50);
  }
}