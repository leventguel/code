
/**
 * Write a description of class AverageTemp here.
 * 
 * Display average of 7 values
 * 
 * @author (your name)
 * @version (a version number or a date)
 */

import java.util.Scanner;

public class AverageTemp
{
  public static void main(String[] args) {
    Scanner kb = new Scanner(System.in);
    double[] temperature = new double[7];
    System.out.println("Enter 7 temperature values: ");
    for (int i = 0; i < temperature.length; i++) {
      temperature[i] = kb.nextDouble();
    }
    double sum = 0.0;
    for (double t: temperature) sum += t;
    
    System.out.println("average= " + (sum/temperature.length));
  }
}