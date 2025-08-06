/* Listing1402.java */

public class Listing1402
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
    Listing1402 obj = new Listing1402();
    obj.printNext();
    obj.printNext();
    obj.printNext();
  }
}