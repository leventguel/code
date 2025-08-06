/* MyTimeStore.java */

import java.io.*;

public class MyTimeStore
implements TimeStore, Serializable
{
  String time;

  public void setTime(String time)
  {
    this.time = time;
  }

  public String getTime()
  {
    return this.time;
  }
}