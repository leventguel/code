/* TextArea2.inc */

public void textValueChanged(TextEvent event)
{
  TextArea tf = (TextArea)event.getSource();
  System.out.println("textValueChanged: "+tf.getText());
}