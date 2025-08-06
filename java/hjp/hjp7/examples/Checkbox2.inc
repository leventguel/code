/* Checkbox2.inc */

public void itemStateChanged(ItemEvent event)
{
  Checkbox cb = (Checkbox) event.getItemSelectable();
  System.out.println(cb.getLabel() + ": " + cb.getState());
}