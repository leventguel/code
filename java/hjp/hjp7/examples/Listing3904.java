/* Listing3904.java */

import java.awt.*;
import java.awt.event.*;
import javax.swing.*;

public class Listing3904
extends JFrame
implements TableData
{
  public Listing3904()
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
    Listing3904 frame = new Listing3904();
    frame.setLocation(100, 100);
    frame.setSize(300, 200);
    frame.setVisible(true);
  }
}