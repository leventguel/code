/* List1.inc */

private void customizeLayout(Panel panel)
{
  panel.setLayout(new FlowLayout(FlowLayout.LEFT));
  List list = new List(6,false);
  list.addActionListener(this);
  list.addItemListener(this);
  list.add("Äpfel");
  list.add("Birnen");
  list.add("Bananen");
  list.add("Pfirsiche");
  list.add("Kirschen");
  list.add("Kiwis");
  list.add("Ananas");
  list.add("Erdbeeren");
  list.add("Blaubeeren");
  list.add("Mandarinen");
  panel.add(list);
  list.select(1);
}