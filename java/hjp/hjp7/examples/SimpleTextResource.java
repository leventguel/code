/* SimpleTextResource.java */

import java.util.*;

public class SimpleTextResource
extends ResourceBundle
{
  protected Hashtable data = new Hashtable();

  public Enumeration getKeys()
  {
    return data.keys();
  }

  public Object handleGetObject(String key)
  {
    return data.get(key);
  }

  public ResourceBundle getParent()
  {
    return parent;
  }
}