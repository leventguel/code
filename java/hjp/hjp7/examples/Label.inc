/* Label.inc */

private void customizeLayout(Panel panel)
{
  panel.setLayout(new GridLayout(4,1));
  panel.add(new Label("Default"));
  panel.add(new Label("Links",Label.LEFT));
  panel.add(new Label("Zentriert",Label.CENTER));
  panel.add(new Label("Rechts",Label.RIGHT));
}