
/**
 * Write a description of class UsingStringCharAt here.
 *
 * @author (your name)
 * @version (a version number or a date)
 */
public class UsingStringCharAt
{
    public static void main(String[] args){
      // variable sin is of type String
      // variable firstHyphen is of type char
      String sin = "123-987-555";
      // use the charAt() method
      char firstHyphen = sin.charAt(3);
      // Display the string and
      // the character in position 3
      System.out.println("SIN is");
      System.out.println(sin);
      System.out.println();
      System.out.println("character at position 3 is");
      System.out.println(firstHyphen);
    }
}
