/* List2.inc */

public void itemStateChanged(ItemEvent event)
{
  List list = (List) event.getItemSelectable();
  String str1 = list.getSelectedItem();
  int pos = ((Integer) event.getItem()).intValue();
  System.out.println("list.getSelectedItem: " + str1);
  System.out.println("event.getItem:        " + pos);
}

public void actionPerformed(ActionEvent event)
{
   Object obj = event.getSource();
   if (obj instanceof List) {
      System.out.println("ListAction: "+event.getActionCommand());
   } else if (obj instanceof Button) {
      if (event.getActionCommand().equals("Ende")) {
         endDialog();
      }
   }
}