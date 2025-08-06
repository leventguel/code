/* TimeServiceRegistration.java */

import java.rmi.*;

public class TimeServiceRegistration
{
  public static void main(String[] args)
  {
    System.setSecurityManager(new RMISecurityManager()); 
    try {
      System.out.println("Registering TimeService");
      TimeServiceImpl tsi = new TimeServiceImpl();
      Naming.rebind("rmi://ph01:1099/TimeService", tsi);
      System.out.println("  Done.");
    } catch (Exception e) {
      System.err.println(e.toString());
      System.exit(1);
    }
  }
}