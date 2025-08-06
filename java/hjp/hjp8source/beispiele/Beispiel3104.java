/* Beispiel3104.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel3104
extends Frame
{
  public static void main(String[] args)
  {
    Beispiel3104 wnd = new Beispiel3104();
    wnd.setVisible(true);
  }

  public Beispiel3104()
  {
    super("Test BorderLayout");
    addWindowListener(new WindowClosingAdapter(true));
    //Layout setzen und Komponenten hinzufügen
    setSize(300,200);
    setLayout(new BorderLayout());
    add(new Button("Button 1"), BorderLayout.NORTH);
    add(new Button("Button 2"), BorderLayout.SOUTH);
    add(new Button("Button 3"), BorderLayout.WEST);
    add(new Button("Button 4"), BorderLayout.EAST);
    add(new Button("Button 5"), BorderLayout.CENTER);
  }
}