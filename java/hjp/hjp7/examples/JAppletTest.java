/* JAppletTest.java */

import javax.swing.*;
import java.awt.*;

public class JAppletTest
extends JApplet
{
  public void init()
  {
    Container contentPane = getContentPane();
    contentPane.setLayout(new GridLayout(3, 1));
    contentPane.add(new JButton("Button 1"));
    contentPane.add(new JButton("Button 2"));
    contentPane.add(new JButton("Button 3"));
  }
}