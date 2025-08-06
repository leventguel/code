/* Beispiel2211.java */
import java.io.IOException;
import java.nio.file.*;

public class Beispiel2211
{
  public static void main(String[] args) throws IOException 
  {
    FileSystem system = FileSystems.getDefault();
    System.err.println("getSeparator() = " + 
      system.getSeparator());
    
    Iterable<Path> directories = system.getRootDirectories();
    for (Path root : directories) {
      System.err.println("root = " + root);
    }
    
    Iterable<FileStore> stores = system.getFileStores();
    for (FileStore store : stores) {
      System.err.println("type() = " + store.type());
      
      System.err.println("getTotalSpace() = " + 
        store.getTotalSpace());
      System.err.println("getUsableSpace() = " + 
        store.getUsableSpace());
      System.err.println("getUnallocatedSpace() = " + 
        store.getUnallocatedSpace());
    }
  }
}