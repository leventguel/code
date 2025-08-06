/* Textausgabe.inc */

public void paint(Graphics g)
{
  int maxX=getSize().width-getInsets().left-getInsets().right;
  int maxY=getSize().height-getInsets().top-getInsets().bottom;

  g.drawString(
    "Die Client-Area ist "+maxX+"*"+maxY+" Pixel groﬂ",
    getInsets().left + maxX/2,
    getInsets().top + maxY/2
  );
}