/* PapierBlatt.java */

public class PapierBlatt
implements Groesse
{
  public int format; //0=DIN A0, 1=DIN A1 usw.

  public int laenge()
  {
    int ret = 0;
    if (format == 0) {
      ret = 1189;
    } else if (format == 1) {
      ret = 841;
    } else if (format == 2) {
      ret = 594;
    } else if (format == 3) {
      ret = 420;
    } else if (format == 4) {
      ret = 297;
    }
    //usw...
    return ret;
  }

  public int hoehe()
  {
    return 0;
  }

  public int breite()
  {
    int ret = 0;
    if (format == 0) {
      ret = 841;
    } else if (format == 1) {
      ret = 594;
    } else if (format == 2) {
      ret = 420;
    } else if (format == 3) {
      ret = 297;
    } else if (format == 4) {
      ret = 210;
    }
    //usw...
    return ret;
  }
}