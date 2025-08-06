/* Beispiel3804.java */

import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class Beispiel3804
extends JFrame
implements TableData
{
  public Beispiel3804()
  {
    super("JTable 1");
    addWindowListener(new WindowClosingAdapter(true));
    JTable table = new JTable(DATA, COLHEADS);
    Container cp = getContentPane();
    cp.add(new JLabel("Alte c\'t-Ausgaben:"), BorderLayout.NORTH);
    cp.add(new JScrollPane(table), BorderLayout.CENTER);
  }

  public static void main(String[] args)
  {
    Beispiel3804 frame = new Beispiel3804();
    frame.setLocation(100, 100);
    frame.setSize(300, 200);
    frame.setVisible(true);
  }
}