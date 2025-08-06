/* Beispiel4219.java */

import java.awt.*;
import javax.swing.*;

public class Beispiel4219 extends JFrame
{
  private String title;
  private Color fgcolor;
  private Color bgcolor;
  private Font font;

  public Beispiel4219()
  {
    readConfig();

    setTitle(title);

    addWindowListener(new WindowClosingAdapter());
    JLabel label = new JLabel("Hello, World", JLabel.CENTER);
    label.setPreferredSize(new Dimension(200, 200));

    Container pane = getContentPane();
    pane.setLayout(new FlowLayout());
    pane.add(label);

    pane.setBackground(bgcolor);
    label.setForeground(fgcolor);
    label.setFont(font);

    pack();
  }

  private void readConfig()
  {
    // ... zunächst leer
  }

  public static void main(String[] args) 
  {
    Beispiel4219 window = new Beispiel4219();
    window.setVisible(true);
  }
}