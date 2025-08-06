
/**
 * Write a description of class LetterGradeToNumericGradeWithSwitch here.
 *
 * Letter grade translated to a numeric grade with switch.
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;

public class LetterGradeToNumericGradeWithSwitch
{
  public static void main(String[] args){
    String grade;
    double nGrade;
    System.out.println("Enter letter grade:");
    Scanner kb = new Scanner(System.in);
    grade = kb.next();
    switch (grade) {
      case "A": nGrade = 4.0;
        break;
      case "B": nGrade = 3.0;
        break;
      case "C": nGrade = 2.0;
        break;
      case "D": nGrade = 1.0;
      default: nGrade = 0.0;
    }
    System.out.println(grade + " --> " + nGrade);
  }
}
