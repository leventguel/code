
/**
 * Beschreiben Sie hier die Klasse Students.
 * 
 * @author (Ihr Name) 
 * @version (eine Versionsnummer oder ein Datum)
 */
import java.util.ArrayList;

public class Students
{
  ArrayList<Student> myList;
  
  public Students() {
    // create a list myList of three students
    myList = new ArrayList();
    myList.add(new Student("Jill",  "Lee", 'F', true));
    myList.add(new Student("Samantha", "Jones", 'F', true));
    myList.add(new Student("Robert",  "Smith", 'M', true));
  }
  
  public Student findStudent(int id) {
    for (Student s:   myList)
      if (s.getId() == id) return s;
    return null;
  }
}
