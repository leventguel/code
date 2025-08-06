/* Beispiel3604.java */

import javax.swing.*;
import java.awt.*;
import java.awt.event.*;

public class Beispiel3604
extends JFrame
{
  private static final String[] QUARTALE = {
    "1. Quartal", "2. Quartal", "3. Quartal", "4. Quartal"
  };

  public Beispiel3604()
  {
    super("Test von JOptionPane");
    addWindowListener(new WindowClosingAdapter(true));
  }

  public static void main(String[] args)
  {
    Beispiel3604 wnd = new Beispiel3604();
    wnd.setLocation(100, 100);
    wnd.setSize(300, 200);
    wnd.setVisible(true);
    String ret = (String)JOptionPane.showInputDialog(
      wnd,
      "Wählen Sie das Quartal aus",
      "JOptionPane.showInputDialog",
      JOptionPane.QUESTION_MESSAGE,
      null,
      QUARTALE,
      QUARTALE[2]
    );
    System.out.println("Ausgewählt wurde " + ret);
  }
}