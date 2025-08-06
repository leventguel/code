/* Clipping.inc */

public void paint(Graphics g)
{
  int[] arx = {150,175,200,150};
  int[] ary = {100,150,100,100};

  g.setClip(50,50,150,80);
  //---J
  g.fillRect(70,40,20,80);
  g.fillArc(30,90,60,60,225,180);
  //---a
  g.fillOval(100,100,40,50);
  g.fillRect(120,100,20,50);
  //---v
  g.fillPolygon(arx,ary,arx.length);
  //---a
  g.fillOval(210,100,40,50);
  g.fillRect(230,100,20,50);
}