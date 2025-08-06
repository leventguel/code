/* Polygon.inc */

public void paint(Graphics g)
{
  int[] arx = {50,50,120,120,80,80,100,100,80,80};
  int[] ary = {170,40,40,70,70,100,100,130,130,170};

  g.drawPolygon(arx,ary,arx.length);
}