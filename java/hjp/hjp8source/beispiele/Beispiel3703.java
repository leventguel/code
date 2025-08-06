/* Beispiel3703.java */

import java.awt.*;
import javax.swing.*;

public class Beispiel3703
extends JFrame
{
  public Beispiel3703()
  {
    super("JTextArea");
    addWindowListener(new WindowClosingAdapter(true));
    Container cp = getContentPane();
    JTextArea ta = new JTextArea("Hello, world", 20, 30);
    ta.setTabSize(4);
    ta.setLineWrap(true);
    ta.setWrapStyleWord(true);
    cp.add(new JScrollPane(ta));
  }

  public static void main(String[] args)
  {
    Beispiel3703 frame = new Beispiel3703();
    frame.setLocation(100, 100);
    frame.setSize(300, 200);
    frame.setVisible(true);
  }
}