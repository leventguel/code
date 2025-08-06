/**
 * Write a description of class UsingDialogBox here.
 *
 * @author (your name)
 * @version (a version number or a date)
 */

import javax.swing.JOptionPane;

public class UsingDialogBox
{
    public static void main(String[] args){
      double netPay, grossPay, deductions;
      grossPay = 100.00;
      deductions = 10.00;
      // Calculate net pay
      netPay = grossPay - deductions;
      JOptionPane.showMessageDialog(null, "net pay is " + netPay);
    }
}
