/* Beispiel3101.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel3101
extends Frame
{
  public static void main(String[] args)
  {
    Beispiel3101 wnd = new Beispiel3101();
    wnd.setVisible(true);
  }

  public Beispiel3101()
  {
    super("Dialogtest");
    addWindowListener(new WindowClosingAdapter(true));
    setLayout(new FlowLayout());
    add(new Button("Abbruch"));
    add(new Button("OK"));
    pack();
  }
}