/* Choice2.inc */

public void itemStateChanged(ItemEvent event)
{
  Choice choice = (Choice) event.getItemSelectable();
  String str1 = choice.getSelectedItem();
  String str2 = (String) event.getItem();
  System.out.println("choice.getSelectedItem: " + str1);
  System.out.println("event.getItem:          " + str2);
}