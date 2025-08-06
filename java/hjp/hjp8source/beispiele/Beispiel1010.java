/* Beispiel1010.java */

interface EinDimensional
{
  public int laenge();
}

interface ZweiDimensional
extends EinDimensional
{
  public int breite();
}

interface DreiDimensional
extends ZweiDimensional
{
  public int hoehe();
}

interface VierDimensional
extends DreiDimensional
{
  public int lebensdauer();
}

public class Beispiel1010
implements VierDimensional
{
  public int laenge() { return 0; }
  public int breite() { return 0; }
  public int hoehe() { return 0; }
  public int lebensdauer() { return 0; }
}