/* MainMenu2.inc */

class MainMenu2
extends MenuBar
{
  public MainMenu2()
  {
    Menu m;
    MenuItem mi;
    MenuShortcut ms;

    //Datei
    m = new Menu("Datei");

    ms = new MenuShortcut(KeyEvent.VK_N);
    mi = new MenuItem("Neu",ms);
    m.add(mi);

    ms = new MenuShortcut(KeyEvent.VK_L);
    mi = new MenuItem("Laden",ms);
    m.add(mi);

    ms = new MenuShortcut(KeyEvent.VK_S);
    mi = new MenuItem("Speichern",ms);
    m.add(mi);

    ms = new MenuShortcut(KeyEvent.VK_E);
    mi = new MenuItem("Beenden",ms);
    m.add(mi);
    add(m);

    //Bearbeiten
    m = new Menu("Bearbeiten");

    ms = new MenuShortcut(KeyEvent.VK_X);
    mi = new MenuItem("Ausschneiden",ms);
    m.add(mi);

    ms = new MenuShortcut(KeyEvent.VK_C);
    mi = new MenuItem("Kopieren",ms);
    m.add(mi);

    ms = new MenuShortcut(KeyEvent.VK_V);
    mi = new MenuItem("Einfügen",ms);
    m.add(mi);
    add(m);
  }
}