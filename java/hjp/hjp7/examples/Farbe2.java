/* Farbe2.java */

public enum Farbe2
{
  ROT(255, 0 , 0),
  GRUEN(0, 255, 0),
  BLAU(0, 0, 255),
  GELB(255, 255, 0);

  private final int r;
  private final int g;
  private final int b;

  Farbe2(int r, int g, int b)
  {
    this.r = r;
    this.g = g;
    this.b = b;
  }

  public String toRGB()
  {
    return "(" + r + "," + g + "," + b + ")";
  }

  public static void main(String[] args)
  {
    for (Farbe2 f : Farbe2.values()) {
      System.out.println(f + ":" + f.toRGB());
    }
  }
}