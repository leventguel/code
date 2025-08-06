
/* Beispiel3716.java */

import java.io.File;

import javax.swing.JFileChooser;
import javax.swing.filechooser.FileFilter;

public class Beispiel3716
{
  public static void main(String[] args) 
  {
    JFileChooser dateidialog = new JFileChooser();
    dateidialog.addChoosableFileFilter(new FileFilter()
    {
      public String getDescription() 
      {
        return "Textdatei (*.txt)";
      }
      
      public boolean accept(File f) 
      {
        return f.isDirectory() || f.getName().endsWith(".txt");
      }
    });
    dateidialog.setAcceptAllFileFilterUsed(false);
    dateidialog.setFileSelectionMode(JFileChooser.FILES_ONLY);
    dateidialog.setDialogTitle("Dialogtitel");
    dateidialog.setApproveButtonToolTipText("Drück mich!");
    int auswahl = dateidialog.showOpenDialog(null);
    if (auswahl == JFileChooser.APPROVE_OPTION) {
      System.err.println(dateidialog.getSelectedFile());
    }
  }
} 