/* Beispiel1021.java */

class Beispiel1021 
implements IntUtil
{
  public int add(int a, int b)
  {
    return (a + b) % 5;
  }
  
  public static void main(String[] args)
  {
    Beispiel1021 bsp = new Beispiel1021();
    System.out.println(bsp.add(7,3));
  }
}