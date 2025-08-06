
/**
 * Write a description of class TimesTableWithFors here.
 *
 * 5x5 times table with columdn and row headings
 * using nested for statements
 * 
 * @author (your name)
 * @version (a version number or a date)
 */
public class TimesTableWithFors
{
  public static void main(String[] args){
    // heading and column headings
    System.out.println("\n\t5x5 Times Table");
    System.out.println();
    System.out.print("   |");
    for (int i=1; i<=5; i++){
      System.out.print("\t" + i);
    }
    System.out.println();
    System.out.print("___|________________________________________");
    System.out.println();
    // compute and print rows of times table
    for (int i=1; i<=5; i++){
      // row heading and row contents
      System.out.print(i);
      System.out.print("  |");
      for (int j=1; j<=5; j++)
        System.out.print("\t" + (i*j));
      System.out.println();
    }
  }
}