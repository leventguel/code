/* Beispiel1502.java */

import java.util.*;

public class Beispiel1502
{
  public static void main(String[] args)
  {
    Stack s = new Stack();

    s.push("Erstes Element");
    s.push("Zweites Element");
    s.push("Drittes Element");
    while (true) {
      try {
        System.out.println(s.pop());
      } catch (EmptyStackException e) {
        break;
      }
    }
  }
}