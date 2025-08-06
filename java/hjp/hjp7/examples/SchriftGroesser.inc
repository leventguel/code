/* SchriftGroesser.inc */

public void paint(Graphics g)
{
  Font font = getFont();

  if (font.getSize() <= 64) {
    setFont(
      new Font(
        font.getFamily(),
        font.getStyle(),
        font.getSize() + 1
      )
    );
  }
  g.drawString("Hello, World",40,100);
}