/* Listing4713.java */

import javax.persistence.*;

public class Listing4713
{
  public static void main(String[] args)
  {
    //Erzeugen einer EntityManagerFactory mit Hilfe des symbolischen
    //Namens aus dem Persistenz Descriptor (persistence.xml)
    EntityManagerFactory emf =
      Persistence.createEntityManagerFactory("persistenceExample");

    //Erzeugen eines EntityManagers für den Zugriff auf
    //die Datenbank
    EntityManager manager = emf.createEntityManager();

    //Beginn einer neuen Transanktion
    EntityTransaction tx = manager.getTransaction();
    tx.begin();

    //Erzeugen eines neuen Java-Objekts
    Verzeichnis dir = new Verzeichnis("temp");    

    //Speichern des Java-Objekts mit Hilfe des EntityManagers
    manager.persist(dir);                     

    //Abschluss der Transaktion mit einem Commit
    tx.commit();

    // Ausgabe der Id des Datensatzes
    System.out.println(dir.toString());       

    //Freigabe der Ressourcen des EntityManagers
    manager.close();

    //Schließen der EntityManagerFactory und Freigeben der
    //belegten Ressourcen
    emf.close();
  }
}