
/**
 * Write a description of class IntegerArithmetic here.
 *
 * @author (your name)
 * @version (a version number or a date)
 */
public class IntegerArithmetic
{
    public static void main(String[] args){
      // Use integer arithmetic
      // Division: no remainder
      // Modulo: yields hte remainder
      int number, digit;
      number = 1297;
      
      // Get right-most digit
      digit = number % 10;
      System.out.println(digit);
      
      // Decrease number by a factor of 10
      // and get next digit
      number = number / 10;
      digit = number % 10;
      System.out.println(digit);
      
      // do the same for the third digit
      number = number / 10;
      digit = number % 10;
      System.out.println(digit);
      
      // do the same for the fourth digit
      number = number / 10;
      digit = number % 10;
      System.out.println(digit);
    }
}
