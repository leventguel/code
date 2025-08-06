/* Auto3.java */

public class Auto3
implements Groesse, Comparable
{
  public String name;
  public int    erstzulassung;
  public int    leistung;
  public int    laenge;
  public int    hoehe;
  public int    breite;

  public int laenge()
  {
    return this.laenge;
  }

  public int hoehe()
  {
    return this.hoehe;
  }

  public int breite()
  {
    return this.breite;
  }

  public int compareTo(Object o)
  {
    int ret = 0;
    if (leistung < ((Auto3)o).leistung) {
      ret = -1;
    } else if (leistung > ((Auto3)o).leistung) {
      ret = 1;
    }
    return ret;
  }
}