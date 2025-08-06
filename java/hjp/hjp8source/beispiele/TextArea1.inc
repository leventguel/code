/* TextArea1.inc */

private void customizeLayout(Panel panel)
{
  panel.setLayout(new FlowLayout(FlowLayout.LEFT));
  TextArea ta = new TextArea(10,40);
  ta.addTextListener(this);
  panel.add(ta);
}