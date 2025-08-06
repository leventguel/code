import javax.swing.JOptionPane;

public class UsingDialogBox
{
    public static void main(String[] args){
      String firstName = JOptionPane.showInputDialog("Enter first name");
      String lastName = JOptionPane.showInputDialog("Enter last name");
      
      JOptionPane.showMessageDialog(null, "Your name is " + firstName + " " + lastName);
    }
}
