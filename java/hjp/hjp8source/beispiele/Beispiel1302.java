/* Beispiel1302.java */

public class Beispiel1302
{
  private int cnt = 0;

  public void printNext()
  {
    int value = cnt;
    System.out.println("value = " + value);
    int cnt = value + 1; 
  }

  public static void main(String[] args)
  {
    Beispiel1302 obj = new Beispiel1302();
    obj.printNext();
    obj.printNext();
    obj.printNext();
  }
}