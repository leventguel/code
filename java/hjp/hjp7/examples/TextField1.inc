/* TextField1.inc */

public void actionPerformed(ActionEvent event)
{
  Object obj = event.getSource();
  if (obj instanceof TextField) {
    System.out.println(
      "ButtonAction: "+event.getActionCommand()
    );
  } else if (obj instanceof Button) {
    if (event.getActionCommand().equals("Ende")) {
      endDialog();
    }
  }
}