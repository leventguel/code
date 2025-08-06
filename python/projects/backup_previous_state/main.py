from cli_interface import run_cli, reset_cli_prompt
from gui_interface import run_gui
from event_manager import EventManager, FileImportEventManager  # Import EventManager


def main():
    print("Welcome to the Poem Management System!")
    print("1. Command-Line Interface (CLI)")
    print("2. Graphical User Interface (GUI)")
    
    # Erstelle Instanzen des Event Managers für CLI und GUI
    event_manager = EventManager()  # Für CLI
    file_import_event_manager = FileImportEventManager()  # Für GUI
    
    menu_active = True  # Steuerung, ob das Hauptmenü oder die Sub-Optionen aktiv sind
    
    while menu_active:
        reset_cli_prompt()  # Setzt den CLI Prompt zurück

        # Der Benutzer wählt die gewünschte Schnittstelle
        choice = input("Choose an interface (1 for CLI, 2 for GUI, or 'q' to quit): ").strip()
        
        if choice == '1':
            menu_active = False
            run_cli(event_manager)  # Übergibt den Event Manager für CLI
            menu_active = True  # Wieder ins Menü zurückkehren, wenn CLI abgeschlossen ist
        elif choice == '2':
            menu_active = False
            run_gui(event_manager)  # Übergibt den Event Manager für GUI
            menu_active = True  # Wieder ins Menü zurückkehren, wenn GUI abgeschlossen ist
        elif choice.lower() == 'q':
            print("Exiting. Goodbye!")
            break  # Beendet die Schleife und das Programm
        else:
            print("Invalid choice. Please try again.")

if __name__ == "__main__":
    main()
