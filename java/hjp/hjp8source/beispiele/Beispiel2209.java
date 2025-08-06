/* Beispiel2209.java */
import java.io.IOException;
import java.nio.charset.Charset;
import java.nio.file.*;
import java.util.List;

public class Beispiel2209
{
  public static void main(String[] args) throws IOException 
  {
    Path in = Paths.get(
      "C:/Program Files/Java/jre8/readme.txt");
    
    // Textdatei einlesen
    List<String> lines = 
      Files.readAllLines(in, Charset.defaultCharset());
    for (String line : lines) {
      System.err.println(line);
    }
  }
}