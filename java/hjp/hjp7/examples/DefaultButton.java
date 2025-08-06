/* DefaultButton.java */

import javax.swing.*;

public class DefaultButton
extends JButton
{
  public DefaultButton(String title, JRootPane rootpane)
  {
    super(title);
    rootpane.setDefaultButton(this);
  }
}