/* Beispiel1210.java */

class Exception_A extends Exception
{
  // Typ A
}

class Exception_B extends Exception
{
  // Typ B
}

public class Beispiel1210
{
  void methode_A() throws Exception_A
  {
  }

  void methode_B() throws Exception_B
  {
  }
  
  public static void main(String[] args) throws Exception_A, Exception_B 
  {
    Beispiel1210 l = new Beispiel1210();
    try {
      l.methode_A();
      l.methode_B();
    } catch (Exception x) {  
      throw x; 
    }
  }
}