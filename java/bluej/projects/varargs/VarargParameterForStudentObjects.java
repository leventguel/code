
/**
 * Beschreiben Sie hier die Klasse VarargParameterForStudentObjects.
 * 
 * 3 students declare Math - one call
 * 
 * @author (Ihr Name) 
 * @version (eine Versionsnummer oder ein Datum)
 */
public class VarargParameterForStudentObjects
{
  public static void main(String[] args){
    Subject math = new Subject("Math", "Mathematics");
    
    Student jill = new Student("Jill", "Lee", 'F', true);
    Student sam = new Student("Samantha", "Jones", 'F', true);
    Student bob = new Student("Robert", "Smith", 'M', true);
    
    // Each student is majoring in Math
    // A single call to declareMajors
    //declareMajors(math, jill, sam, bob);
    
    Student[] students = {jill, sam, bob}; // An array of students
    
    // now call declareMajors with the subject and the student array
    declareMajors(math, students);
    
    System.out.println("Math majors = " + math.getMajors());
  }
  
  // varargs used for last parameter
  public static void declareMajors(Subject m, Student ... s){
    // Set each student to have a major in m.
    // s is an array of Student
    for (Student student: s){
      student.setMajor(m);
      m.addMajor(student);
    }
  }
}