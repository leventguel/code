
/**
 * Write a description of class MonthLengths here.
 * 
 * Display number of days in each month
 * @author (your name)
 * @version (a version number or a date)
 */
public class MonthLengths
{
  public static void main(String[] args) {
    String[] months = {"jan", "feb", "mar", "apr", "may", "jun", "jul", 
      "aug", "sep", "oct", "nov", "dec"};
    int[] daysInMonth = {31,28,31,30,31,30,31,31,30,31,30,31};
    System.out.println("Days for each of "
                      + daysInMonth.length + " months " + "\n");
    for (int i = 0; i < daysInMonth.length; i++) {
      System.out.print(months[i] + ": \t" + daysInMonth[i] + "\n");
    }
  }
}