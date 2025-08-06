/* Beispiel3602.java */

import javax.swing.*;
import java.awt.*;
import java.awt.event.*;

public class Beispiel3602
extends JFrame
{
  public Beispiel3602()
  {
    super("Ein einfacher JFrame");
    //WindowListener hinzufügen
    addWindowListener(new WindowClosingAdapter(true));
    //Layout setzen und Buttons hinzufügen
    Container contentPane = getContentPane();
    contentPane.setLayout(new GridLayout(3, 1));
    contentPane.add(new JButton("Button 1"));
    contentPane.add(new JButton("Button 2"));
    contentPane.add(new JButton("Button 3"));
  }

  public static void main(String[] args)
  {
    Beispiel3602 wnd = new Beispiel3602();
    wnd.setLocation(100, 100);
    wnd.setSize(300, 200);
    wnd.setVisible(true);
  }
}