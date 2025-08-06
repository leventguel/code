/* Kopieren.inc */

public void paint(Graphics g)
{
  int xorg = 4;
  int yorg = 28;
  int[] arx = {0,6,6,2,2,4,4,0,0};
  int[] ary = {0,0,6,6,4,4,2,2,8};
  for (int i = 0; i < arx.length; ++i) {
    arx[i] += xorg;
    ary[i] += yorg;
  }
  g.drawPolyline(arx,ary,arx.length);
  for (int x = 0; x <= 300; x += 8) {
    for (int y = 0; y <= 160; y += 8) {
      if (x != 0 || y != 0) {
        g.copyArea(xorg,yorg,8,8,x,y);
      }
    }
  }
}