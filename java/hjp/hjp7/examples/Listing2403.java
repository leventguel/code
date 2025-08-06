/* Listing2403.java */

import java.awt.*;

class Listing2403
{
  public static void main(String[] args)
  {
    Frame wnd = new Frame("Fenster schlieﬂen");
    wnd.addWindowListener(new WindowClosingAdapter(true));
    wnd.setSize(400,300);
    wnd.setVisible(true);
  }
}