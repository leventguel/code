/* Listing3701.java */

import javax.swing.*;
import java.awt.event.*;

public class Listing3701
extends JFrame
{
  public Listing3701()
  {
    super("Ein einfacher JFrame");
    addWindowListener(
      new WindowClosingAdapter(true)
    );
  }

  public static void main(String[] args)
  {
    Listing3701 wnd = new Listing3701();
    wnd.setLocation(100, 100);
    wnd.setSize(300, 200);
    wnd.setVisible(true);
  }
}