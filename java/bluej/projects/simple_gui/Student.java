
/**
 * Beschreiben Sie hier die Klasse Student.
 * 
 * A Student
 * 
 * @author (Ihr Name) 
 * @version (eine Versionsnummer oder ein Datum)
 */
public class Student
{
  // class fields
  private static int lastId;
  
  // instance fields
  private int id;
  private String firstName;
  private String lastName;
  private String fullName;
  private char gender;
  private boolean active;
  private Subject major;
  
  // first constructor, no arguments
  public Student(){
    id = nextId();
    
    // default values for a student:
    firstName = "unknown";
    lastName = "unknown";
    fullName = "unknown";
    gender = '?';
    active = false;
  }
  
  // second constructor, four arguments
  public Student(String firstName, String lastName, char gender, boolean active){
    id = nextId();
    //
    // when parameters and fields have the same
    // name they are distinguished this way:
    // A field name alone refers to the parameter;
    // A field name prefixed with "this." refers to an object's fields.
    this.firstName = firstName;
    this.lastName = lastName;
    this.fullName = fullName;
    this.gender = gender;
    this.active = active;
  }
  
  // private method for the class field
  private int nextId(){
    // increment lastId and return the new value
    // to be used for the new student.
    return ++lastId;
  }
  
  // our toString method for member display
  public String toString(){
    return id + " " + firstName + " " + lastName;
  }
  
  // equality method for Students (not memory equality)
  public boolean equals(Student s){
    return id == s.id;
  }
  
  // getters
  public static int getLastId(){
    return lastId;
  }
  
  public int getId(){
    return id;
  }
  
  public String getFirstName(){
    return firstName;
  }
  
  public String getLastName(){
    return lastName;
  }
  
  public String getFullName(){
    return firstName + " " + lastName;
  }
  public char getGender(){
    return gender;
  }
  
  public boolean isActive(){
    return active;
  }
  
  // setters
  // but no setter for the id field
  // public void setId(int newId){
  //    id = newId;
  // }
  
  public void setFirstName(String newFirstName){
    firstName = newFirstName;
  }
  
  public void setLastName(String newLastName){
    lastName = newLastName;
  }
  
  public void setGender(char newGender){
    gender = newGender;
  }
  
  public void setActive(boolean newActive){
    active = newActive;
  }
  
  // getters for association
  public Subject getMajor(){
    return major;
  }
  
  // setters for association
  public void setMajor(Subject newMajor){
    major = newMajor;
  }
}