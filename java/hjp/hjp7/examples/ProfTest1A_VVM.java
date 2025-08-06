/* ProfTest1A_VVM.java */
import java.io.*;

public class ProfTest1A_VVM
{
  private static String s; 
  
  public static String dots(int len)
  {
    String ret = "";
    for (int i = 0; i < len; ++i) {
      ret += ".";
    }
    return ret;
  }

  private static void enter() throws IOException
  {
    System.out.println("Bitte Enter drücken");
    while (System.in.read() != '\n');
  }

  public static void main(String[] args) throws IOException
  {
    enter(); 
    s = dots(75000);
    System.out.println(s);
    enter(); 
  }
}