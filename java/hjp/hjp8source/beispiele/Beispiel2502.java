/* Beispiel2502.java */

import java.awt.*;

public class Beispiel2502
extends Frame
{
  public static void main(String[] args)
  {
    Beispiel2502 wnd = new Beispiel2502();
  }

  public Beispiel2502()
  {
    super("Systemfarben");
    setBackground(SystemColor.desktop);
    setSize(200,100);
    setVisible(true);
    addWindowListener(new WindowClosingAdapter(true));
  }

  public void paint(Graphics g)
  {
    g.setFont(new Font("Serif",Font.PLAIN,36));
    FontMetrics fm = g.getFontMetrics();
    int sheight    = fm.getHeight();
    int curx       = 10;
    int cury       = getInsets().top + 10;
    //"Tag" in normaler Textfarbe
    int swidth  = fm.stringWidth("Tag");
    g.setColor(SystemColor.text);
    g.fillRect(curx,cury,swidth,sheight);
    g.setColor(SystemColor.textText);
    g.drawString("Tag",curx,cury+fm.getAscent());
    //"&" in Blau auf normalem Hintergrund
    curx += swidth + 5;
    swidth = fm.stringWidth("&");
    g.setColor(Color.blue);
    g.drawString("&",curx,cury+fm.getAscent());
    //"Nacht" in hervorgehobener Textfarbe
    curx += swidth + 5;
    swidth = fm.stringWidth("Nacht");
    g.setColor(SystemColor.textHighlight);
    g.fillRect(curx,cury,swidth,sheight);
    g.setColor(SystemColor.textHighlightText);
    g.drawString("Nacht",curx,cury+fm.getAscent());
  }
}