/* Listing3103.java */

import java.awt.*;
import java.awt.event.*;

public class Listing3103
extends Frame
{
  public static void main(String[] args)
  {
    Listing3103 wnd = new Listing3103();
    wnd.setVisible(true);
  }

  public Listing3103()
  {
    super("Test GridLayout");
    addWindowListener(new WindowClosingAdapter(true));
    //Layout setzen und Komponenten hinzufügen
    setLayout(new GridLayout(4,2));
    add(new Button("Button 1"));
    add(new Button("Button 2"));
    add(new Button("Button 3"));
    add(new Button("Button 4"));
    add(new Button("Button 5"));
    add(new Button("Button 6"));
    add(new Button("Button 7"));
    pack();
  }
}