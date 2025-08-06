

import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
 
public class SimpleFileIO {
 
  public static void main(String[] args) {
 
    // Die Writer und Reader deklarieren
    FileWriter fw = null;
    FileReader fr = null;
    // try-catch-Block, da Filesystem-Zugriffe zu Fehlern
    // führen können.
    try {
      // Den Writer initialisieren. Bei der Initialisierung
      // wird ihm mitgeteilt, wohin er schreiben soll
      fw = new FileWriter("C:/javaio.txt");
      // Schreiben eines Textes
      fw.write("Ein Simpler Text als Beispiel ");
      fw.write("aus dem Java Blog Buch");
    }
    catch (IOException e) {
      e.printStackTrace();
    }
    finally {
      // WICHTIG: Streams nach der Verwendung wieder schließen!
      // Am Besten im finally-Block
      fw.close();
    }
    try {
      // Die Textdatei wurde unter "C:\" mit dem Namen
      // "javaio.txt" erstellt und befüllt. Jetzt können Sie
      // sie auch wieder auslesen. Hierzu initialisieren Sie
      // den Reader. Diesem wird auch mitgegeben, aus welcher
      // Datei er lesen soll.
      fr = new FileReader("C:/javaio.txt");
      // Die Methode read eines jeden Streams liest Zeichen
      // für Zeichen bzw. Byte für Byte einer Quelle. Sobald
      // keine Daten mehr vorhanden sind, wird -1 ausgegeben.
      // Wir lesen also solange, bis read -1 zurück gibt. In
      // der Schleife wird das Gelesene ausgegeben.
      for (int i = fr.read(); i != -1; i = fr.read()) {
        // Den Integer noch in ein Zeichen konvertieren ...
        System.out.print((char)i);
      }
    }
    catch (IOException e) {
      e.printStackTrace();
    }
    finally {
      // FileReader schließen
      fr.close();
    }
  }
}

