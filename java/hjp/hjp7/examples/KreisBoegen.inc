/* KreisBoegen.inc */

public void paint(Graphics g)
{
  int line = 4;
  int gap = 3;
  int angle = 0;

  while (angle < 360) {
    g.drawArc(20,40,250,140,angle,line);
    angle += gap + line;
  }
}