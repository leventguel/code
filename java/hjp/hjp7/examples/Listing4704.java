/* Listing4704.java */

import javax.persistence.*;

public class Listing4704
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

    //An dieser Stelle können Sie mit Hilfe des EntityManagers auf
    //die Datenbank zugreifen
   
    //Freigabe der Ressourcen des EntityManagers
    manager.close();

    //Schließen der EntityManagerFactory und Freigeben der
    //belegten Ressourcen
    emf.close();    
  }
}