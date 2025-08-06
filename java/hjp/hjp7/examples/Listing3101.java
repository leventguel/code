/* Listing3101.java */

import java.awt.*;
import java.awt.event.*;

public class Listing3101
extends Frame
{
  public static void main(String[] args)
  {
    Listing3101 wnd = new Listing3101();
    wnd.setVisible(true);
  }

  public Listing3101()
  {
    super("Dialogtest");
    addWindowListener(new WindowClosingAdapter(true));
    setLayout(new FlowLayout());
    add(new Button("Abbruch"));
    add(new Button("OK"));
    pack();
  }
}