/* ModuloIntUtil.java */

interface ModuloIntUtil 
extends IntUtil
{
  default int add(int a, int b)
  {
    return (a+b)%5;
  }
  default int subtract(int a, int b)
  {
    return (a-b)%5;
  }
}