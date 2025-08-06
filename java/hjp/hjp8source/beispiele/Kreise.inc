/* Kreise.inc */

public void paint(Graphics g)
{
  int r = 8;
  int i, j;
  int x, y;

  for (i=1; i<=10; ++i) {
    x = 150 - r * i;
    y = (int) (40 + (i - 1) * 1.7321 * r);
    for (j=1; j<=i; ++j) {
      g.drawOval(x,y,2*r,2*r);
      x += 2 * r;
    }
  }
}