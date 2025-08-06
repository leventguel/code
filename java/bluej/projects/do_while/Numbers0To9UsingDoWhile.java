
/**
 * Write a description of class Numbers0To9UsingDoWhile here.
 *
 * Display the numbers from 0 to 9 using do_while construct
 * @author (your name)
 * @version (a version number or a date)
 */
public class Numbers0To9UsingDoWhile
{
  public static void main(String[] args){
    int count = 0;
    System.out.println("Numbers");
    do{
      System.out.println(count);
      count++;
    }
    while (count < 10);
    System.out.println("********");
  }
}
