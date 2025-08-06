/* TextField3.inc */

private void customizeLayout(Panel panel)
{
  panel.setLayout(new FlowLayout(FlowLayout.LEFT));
  Panel labelPanel = new Panel();
  labelPanel.setLayout(new GridLayout(3,1));
  labelPanel.add(new Label("Name",Label.LEFT));
  labelPanel.add(new Label("Vorname",Label.LEFT));
  labelPanel.add(new Label("Ort",Label.LEFT));
  Panel editPanel = new Panel();
  editPanel.setLayout(new GridLayout(3,1));

  //Dieses Textfeld sendet Action- und Text-Ereignisse
  TextField tf = new TextField("Meier",20);
  tf.addActionListener(this);
  tf.addTextListener(this);
  editPanel.add(tf);

  //Diese Textfelder senden keine Ereignisse
  editPanel.add(new TextField("Luise",20));
  editPanel.add(new TextField("Hamburg",20));
  panel.add(labelPanel);
  panel.add(editPanel);
}