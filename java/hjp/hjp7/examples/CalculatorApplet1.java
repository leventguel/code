/* CalculatorApplet1.java */

import java.awt.*;
import java.applet.*;

public class CalculatorApplet1
extends Applet
{
  Calculator calc;

  public void init()
  {
    calc = new Calculator();
    calc.setLocation(100, 100);
    calc.setSize(200, 130);
  }

  public void start()
  {
    calc.setVisible(true);
  }

  public void stop()
  {
    calc.setVisible(false);
  }
}