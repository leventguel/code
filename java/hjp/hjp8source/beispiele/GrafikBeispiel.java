/* GrafikBeispiel.java */

import java.awt.*;
import java.awt.event.*;

public class GrafikBeispiel
extends Frame
{
  public static void main(String[] args)
  {
    GrafikBeispiel wnd = new GrafikBeispiel();
  }

  public GrafikBeispiel()
  {
    super("GrafikBeispiel");
    addWindowListener(new WindowClosingAdapter(true));
    setBackground(Color.lightGray);
    setSize(300,200);
    setVisible(true);
  }

  public void paint(Graphics g)
  {
    //wird in den folgenden Beispielen überlagert
  }
}