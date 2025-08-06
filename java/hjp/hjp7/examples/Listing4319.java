/* Listing4319.java */

import java.awt.*;
import javax.swing.*;

public class Listing4319 extends JFrame
{
  private String title;
  private Color fgcolor;
  private Color bgcolor;
  private Font font;

  public Listing4319()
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
    pane.setForeground(fgcolor);
    label.setFont(font);

    pack();
  }

  private void readConfig()
  {
    // ... zunächst leer
  }

  public static void main(String[] args) 
  {
    Listing4319 window = new Listing4319();
    window.setVisible(true);
  }
}