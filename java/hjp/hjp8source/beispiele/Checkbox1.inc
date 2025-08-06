/* Checkbox1.inc */

private void customizeLayout(Panel panel)
{
  panel.setLayout(new GridLayout(3,1));
  Checkbox cb = new Checkbox("Checkbox 1");
  cb.addItemListener(this);
  panel.add(cb);
  cb = new Checkbox("Checkbox 2", true);
  cb.addItemListener(this);
  panel.add(cb);
  cb = new Checkbox("Checkbox 3", false);
  cb.addItemListener(this);
  panel.add(cb);
}