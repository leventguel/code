/* Listing3405.java */

import java.awt.*;
import java.awt.event.*;

public class Listing3405
extends Frame
{
  public static void main(String[] args)
  {
    Listing3405 wnd = new Listing3405();
  }

  public Listing3405()
  {
    super("Bitmap-Komponente");
    setBackground(Color.lightGray);
    setSize(250,150);
    setVisible(true);
    //Hinzufügen der Komponenten
    setLayout(new GridLayout(2,2));
    add(new BitmapComponent("duke.gif"));
    add(new BitmapComponent("duke.gif"));
    add(new BitmapComponent("duke.gif"));
    add(new BitmapComponent("duke.gif"));
    pack();
    //WindowListener
    addWindowListener(new WindowClosingAdapter(true));
  }
}