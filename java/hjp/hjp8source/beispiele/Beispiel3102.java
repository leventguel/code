/* Beispiel3102.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel3102
extends Frame
{
  public static void main(String[] args)
  {
    Beispiel3102 wnd = new Beispiel3102();
    wnd.setVisible(true);
  }

  public Beispiel3102()
  {
    super("Test FlowLayout");
    addWindowListener(new WindowClosingAdapter(true));
    //Layout setzen und Komponenten hinzufügen
    setLayout(new FlowLayout(FlowLayout.LEFT,20,20));
    add(new Button("Button 1"));
    add(new Button("Button 2"));
    add(new Button("Button 3"));
    add(new Button("Button 4"));
    add(new Button("Button 5"));
    pack();
  }
}