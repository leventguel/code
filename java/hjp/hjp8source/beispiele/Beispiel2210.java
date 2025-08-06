/* Beispiel2210.java */
import java.io.IOException;
import java.nio.charset.Charset;
import java.nio.file.*;
import java.util.Arrays;

public class Beispiel2210
{
  public static void main(String[] args) throws IOException 
  {
    String[] lines = {"Zeile1", "Zeile2"};
    
    // Textdatei schreiben
    Path out = Paths.get("readme.txt");  
    Files.write(
      out, Arrays.asList(lines), Charset.defaultCharset(), 
      StandardOpenOption.CREATE, 
      StandardOpenOption.TRUNCATE_EXISTING);
  }
}