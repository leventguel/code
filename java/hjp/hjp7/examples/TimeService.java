/* TimeService.java */

import java.rmi.*;

public interface TimeService
extends Remote
{
  public String getTime()
    throws RemoteException;

  public TimeStore storeTime(TimeStore store)
    throws RemoteException;
}