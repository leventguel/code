/* TestResource.inc */

import java.io.*;
import java.awt.*;

//...

public String loadTextResource(String pkgname, String fname)
throws IOException
{
  String ret = null;
  InputStream is = getResourceStream(pkgname, fname);
  if (is != null) {
    StringBuffer sb = new StringBuffer();
    while (true) {
      int c = is.read();
      if (c == -1) {
        break;
      }
      sb.append((char)c);
    }
    is.close();
    ret = sb.toString();
  }
  return ret;
}

//...