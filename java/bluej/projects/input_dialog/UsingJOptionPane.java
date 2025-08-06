/**
 * Write a description of class UsingJOptionPane here.
 *
 * @author (your name)
 * @version (a version number or a date)
 */

import javax.swing.JOptionPane;

public class UsingJOptionPane
{
    public static void main(String[] args){
      String firstName = JOptionPane.showInputDialog("Enter first name");
      String lastName = JOptionPane.showInputDialog("Enter last name");
      
      System.out.println("Your name is " + firstName + " " + lastName);
    }
}
