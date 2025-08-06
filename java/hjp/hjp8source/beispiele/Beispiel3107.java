/* Beispiel3107.java */

import java.awt.*;
import java.awt.event.*;

public class Beispiel3107
extends Frame
{
  public static void main(String[] args)
  {
    Beispiel3107 wnd = new Beispiel3107();
    wnd.setVisible(true);
  }

  public Beispiel3107()
  {
    super("Dialogelemente ohne Layoutmanager");
    addWindowListener(new WindowClosingAdapter(true));
    //Layout setzen und Komponenten hinzufügen
    setSize(300,250);
    setLayout(null);
    for (int i = 0; i < 5; ++i) {
      Button button = new Button("Button"+(i+1));
      button.setBounds(10+i*35,40+i*35,100,30);
      add(button);
    }
  }
}