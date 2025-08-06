/* Listing4705.java */

import javax.persistence.*;

public class Listing4705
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

    //An dieser Stelle können Sie mit Hilfe des EntityManagers auf
    //die Datenbank zugreifen

    //Abschluss der Transaktion mit einem Commit
    tx.commit();                                       
    
    //Freigabe der Ressourcen des EntityManagers
    manager.close();

    //Schließen der EntityManagerFactory und Freigeben der
    //belegten Ressourcen
    emf.close(); 
  }
}