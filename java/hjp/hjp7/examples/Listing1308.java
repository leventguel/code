/* Listing1308.java */

class Exception_A extends Exception
{
  // Typ A
}

class Exception_B extends Exception
{
  // Typ B
}

public class Listing1308
{
  void methode_A() throws Exception_A
  {
  }

  void methode_B() throws Exception_B
  {
  }
  
  public static void main(String[] args) throws Exception_A, Exception_B 
  {
    Listing1308 l = new Listing1308();
    try {
      l.methode_A();
      l.methode_B();
    }
    catch (Exception x) {  
      throw x; 
    }
  }
}