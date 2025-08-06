
/**
 * Write a description of class UsingStringEquals here.
 *
 * @author (your name)
 * @version (a version number or a date)
 */
public class UsingStringEquals
{
    public static void main(String[] args){
      // both variables are of type String
      // third variable is of type boolean
      String s1 = "John A. Smith";
      String s2 = "John A Smith";
      
      // Display s1 and s2
      // Display true or false according
      // to whether they are equal or not
      System.out.println("The Strings");
      System.out.println(s1);
      System.out.println(s2);
      System.out.println();
      
      // use the equals() method
      boolean equalsResult = s1.equals(s2);
      System.out.println("Are the strings equal?");
      System.out.println(equalsResult);
    }
}
