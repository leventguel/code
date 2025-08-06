/* TextField2.inc */

public void textValueChanged(TextEvent event)
{
  TextField tf = (TextField)event.getSource();
  System.out.println("textValueChanged: "+tf.getText());
}