/**
 * Write a description of class RedirectOutputToFile here.
 *
 * @author (your name)
 * @version (a version number or a date)
 */

import java.io.File;
import java.io.PrintStream;
import java.io.FileOutputStream;

public class RedirectOutputToFile
{
    /**
     * Redirect output to a file
     */
    public static void main(String[] args) throws Exception{
      System.out.println("1. to standard output");
      PrintStream standard = System.out;
      File f = new File("myfile.txt");
      FileOutputStream fs = new FileOutputStream(f);
      PrintStream ps = new PrintStream(fs);
      System.setOut(ps);
      System.out.println("2. to the file");
      ps.close();
      System.setOut(standard);
      System.out.println("3. back to standard output");
    }
}
