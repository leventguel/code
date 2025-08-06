/* Listing3803.java */

import java.awt.*;
import javax.swing.*;

public class Listing3803
extends JFrame
{
  public Listing3803()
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
    Listing3803 frame = new Listing3803();
    frame.setLocation(100, 100);
    frame.setSize(300, 200);
    frame.setVisible(true);
  }
}