/* Beispiel2705.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel2705
extends Frame
{
  public static void main(String[] args)
  {
    Beispiel2705 wnd = new Beispiel2705();
  }

  public Beispiel2705()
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