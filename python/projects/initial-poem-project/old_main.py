import os
import glob
from prompt_toolkit import prompt
from prompt_toolkit.completion import PathCompleter
import sqlite3
import random
from datetime import datetime
from langdetect import detect, LangDetectException

# Language options for the user to select from (ISO 639-1 codes)
LANGUAGES = ['en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'zh', 'ar']
LANGUAGE_NAMES = ['English', 'Deutsch', 'Français', 'Español', 'Italiano', 'Português', 'Русский', '中文', 'العربية']

# Function to create a connection to a specific language database
def connect_db(language):
    db_name = f'poems_{language}.db'  # e.g., poems_en.db, poems_de.db
    conn = sqlite3.connect(db_name)
    return conn

# Function to create the poems table in the language-specific database if it doesn't exist
def create_table(language):
    conn = connect_db(language)
    cursor = conn.cursor()
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS poems (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            date_added TEXT NOT NULL,
            language TEXT NOT NULL
        )
    ''')
    conn.commit()
    conn.close()

# Function to choose the language of the poem, with a default and user option to override
def choose_language(content=None):
    detected_language = 'en'  # Default language
    if content:
        try:
            detected_language = detect(content)
        except LangDetectException:
            print("Die Sprache des Gedichts konnte nicht automatisch erkannt werden.")

    print(f"Erkannte Sprache: {detected_language}. Möchten Sie eine andere Sprache wählen?")
    print("Wählen Sie die Sprache des Gedichts:")
    for index, lang in enumerate(LANGUAGE_NAMES, 1):
        print(f"{index}. {lang}")
    print(f"{len(LANGUAGE_NAMES) + 1}. Andere Sprache (manuelle Eingabe)")

    while True:
        try:
            choice = input("Geben Sie die Nummer der Sprache ein (oder drücken Sie Enter, um die erkannte Sprache zu verwenden): ")
            if not choice:
                return detected_language  # Use the detected language if Enter is pressed
            choice = int(choice)
            if 1 <= choice <= len(LANGUAGE_NAMES):
                return LANGUAGES[choice - 1]
            elif choice == len(LANGUAGE_NAMES) + 1:
                manual_input = input("Geben Sie den Sprachcode (z.B. 'fr' für Französisch) ein: ")
                if manual_input in LANGUAGES:
                    return manual_input
                else:
                    print("Ungültiger Sprachcode. Bitte versuchen Sie es erneut.")
            else:
                print("Ungültige Eingabe. Bitte eine gültige Nummer wählen.")
        except ValueError:
            print("Ungültige Eingabe. Bitte eine gültige Nummer wählen.")

# Function to clean up content and preserve the intended structure
def clean_poem_content(content):
    # Replace multiple consecutive newlines with a single one
    content = "\n".join([line.strip() for line in content.splitlines() if line.strip()])  # Strip empty lines

    # Replace any sequence of multiple newlines with a single paragraph break
    content = content.replace("\n\n", "\n\n")  # Just ensure there are no extra line breaks

    return content

# Function to get poem content from user input
def get_poem_content():
    print("Geben Sie den Inhalt des Gedichts ein (oder fügen Sie es ein):")
    
    content = ""
    while True:
        line = input()
        if line == "":
            if content and content[-1] != "\n":  # Only add double line break for new paragraph
                content += "\n\n"
        else:
            content += line + "\n"  # Add line break after each line of the poem
        if line == "" and content.endswith("\n\n"):  # Break if the user presses Enter twice (new paragraph)
            break
    return clean_poem_content(content)  # Clean up content before saving it

# Function to add a new poem to the language-specific database
def add_poem(title, content):
    try:
        # Strip and validate UTF-8 for both title and content
        title = title.strip()
        content = clean_poem_content(content)

        if not content:  # If content is invalid after cleaning, abort
            print("Fehler: Das Gedicht enthält ungültige Zeichen.")
            return

        # Detect and allow language override
        language = choose_language(content)

        # Record the current timestamp
        date_added = datetime.now().strftime('%Y-%m-%d %H:%M:%S')

        # Ensure the database table exists for the chosen language
        create_table(language)

        # Insert the poem into the database
        conn = connect_db(language)
        cursor = conn.cursor()
        cursor.execute('''
            INSERT INTO poems (title, content, date_added, language)
            VALUES (?, ?, ?, ?)
        ''', (title, content, date_added, language))
        conn.commit()
        print(f"Gedicht erfolgreich in {language} hinzugefügt!")
        conn.close()

    except Exception as e:
        print(f"Fehler beim Hinzufügen des Gedichts: {e}")

# Function to display all poems from a specific language database
def show_all_poems(language):
    try:
        conn = connect_db(language)
        cursor = conn.cursor()
        cursor.execute('SELECT id, title, content, date_added, language FROM poems')
        poems = cursor.fetchall()

        if poems:
            print(f"Alle Gedichte in {language}:")
            for poem in poems:
                print(f"ID: {poem[0]}, Titel: {poem[1]}, Datum: {poem[3]}, Sprache: {poem[4]}")
                print(f"Inhalt: {poem[2]}\n{'-'*40}")
        else:
            print(f"Keine Gedichte in {language} gefunden.")
        conn.close()
    except Exception as e:
        print(f"Fehler beim Abrufen der Gedichte: {e}")

# Function to update an existing poem in the specified language database
def update_poem(language, poem_id, new_title=None, new_content=None):
    try:
        # Open connection to the database
        conn = connect_db(language)
        cursor = conn.cursor()

        # Fetch the existing poem to display it for editing
        cursor.execute('SELECT title, content FROM poems WHERE id = ?', (poem_id,))
        poem = cursor.fetchone()

        if not poem:
            print("Gedicht nicht gefunden.")
            return

        # Display the existing poem
        print(f"Aktuelle Titel: {poem[0]}")
        print(f"Aktuelle Inhalt: {poem[1]}")

        # If the new title is not provided, use the existing title
        if new_title is None:
            new_title = input(f"Geben Sie einen neuen Titel ein (aktuell: {poem[0]}): ")
            new_title = new_title.strip() if new_title else poem[0]  # Keep the old title if empty

        # If the new content is not provided, ask for new content
        if new_content is None:
            print("Geben Sie den neuen Inhalt ein (beenden mit einer leeren Zeile):")
            new_content = get_poem_content()  # Reuse the updated function to collect poem content

        if not new_content.strip():  # Prevent empty content
            print("Der Inhalt darf nicht leer sein!")
            return

        # Ensure UTF-8 encoding
        new_title = new_title.strip()
        new_content = new_content.strip()

        # Optionally, detect the language of the new content (if needed)
        new_language = choose_language(new_content)

        # Update the poem in the database
        cursor.execute('''
            UPDATE poems
            SET title = ?, content = ?, language = ?
            WHERE id = ?
        ''', (new_title, new_content, new_language, poem_id))
        conn.commit()

        if cursor.rowcount > 0:
            print("Gedicht erfolgreich aktualisiert.")
        else:
            print("Kein Gedicht mit dieser ID gefunden.")
        conn.close()

    except Exception as e:
        print(f"Fehler beim Aktualisieren des Gedichts: {e}")

# Function to delete a poem from the specific language database
def delete_poem(language, poem_id):
    try:
        conn = connect_db(language)
        cursor = conn.cursor()
        cursor.execute('DELETE FROM poems WHERE id = ?', (poem_id,))
        conn.commit()
        if cursor.rowcount > 0:
            print("Gedicht erfolgreich gelöscht.")
        else:
            print("Kein Gedicht mit dieser ID gefunden.")
        conn.close()
    except Exception as e:
        print(f"Fehler beim Löschen des Gedichts: {e}")

# Function to show a random poem
def show_random_poem(language):
    try:
        conn = connect_db(language)
        cursor = conn.cursor()
        cursor.execute('SELECT id, title, content, date_added, language FROM poems ORDER BY RANDOM() LIMIT 1')
        poem = cursor.fetchone()

        if poem:
            print(f"Zufälliges Gedicht in {language}:")
            print(f"Titel: {poem[1]}")
            print(f"Inhalt: {poem[2]}")
            print(f"Datum hinzugefügt: {poem[3]}")
            print(f"Sprache: {poem[4]}")
        else:
            print(f"Keine Gedichte in {language} gefunden.")
        conn.close()
    except Exception as e:
        print(f"Fehler beim Abrufen des zufälligen Gedichts: {e}")


# Function to get poem content from user input
def get_poem_content():
    print("Geben Sie den Inhalt des Gedichts ein (beenden mit einer leeren Zeile):")
    
    content = []
    while True:
        line = input()
        
        # If an empty line is entered, check if the content already has one empty line
        if line.strip() == "":
            # Stop collecting content when the user presses Enter twice in a row (empty line)
            if content and content[-1] == "":
                break
            else:
                content.append("")  # Add one empty line for paragraph separation
        else:
            content.append(line.strip())  # Strip leading/trailing spaces from each line

    # Join the content with line breaks and clean up the excessive line breaks
    poem_content = "\n".join(content).strip()
    return clean_poem_content(poem_content)  # Clean up content before saving it

# Function to clean up content and preserve the intended structure
# Ensure UTF-8 encoding for poem content
def clean_poem_content(content):
    try:
        # Ensure the content is valid UTF-8
        content = content.encode('utf-8').decode('utf-8')
    except UnicodeDecodeError:
        print("Fehler: Ungültige Zeichen im Gedicht. Bitte überprüfen Sie den Inhalt.")
        return ""

    # Remove consecutive empty lines and ensure paragraphs are separated by exactly one empty line
    lines = content.splitlines()
    cleaned_lines = []

    for line in lines:
        if line.strip():  # Add non-empty lines
            cleaned_lines.append(line.strip())
        elif cleaned_lines and cleaned_lines[-1] != "":  # Add one empty line between paragraphs
            cleaned_lines.append("")

    return "\n".join(cleaned_lines)  # Rejoin cleaned lines

# Ensure UTF-8 encoding for input content when adding a poem
def add_poem(title, content):
    try:
        # Strip and validate UTF-8 for both title and content
        title = title.strip()
        content = clean_poem_content(content)

        if not content:  # If content is invalid after cleaning, abort
            print("Fehler: Das Gedicht enthält ungültige Zeichen.")
            return

        # Detect and allow language override
        language = choose_language(content)

        # Record the current timestamp
        date_added = datetime.now().strftime('%Y-%m-%d %H:%M:%S')

        # Ensure the database table exists for the chosen language
        create_table(language)

        # Insert the poem into the database
        conn = connect_db(language)
        cursor = conn.cursor()
        cursor.execute('''
            INSERT INTO poems (title, content, date_added, language)
            VALUES (?, ?, ?, ?)
        ''', (title, content, date_added, language))
        conn.commit()
        print(f"Gedicht erfolgreich in {language} hinzugefügt!")
        conn.close()

    except Exception as e:
        print(f"Fehler beim Hinzufügen des Gedichts: {e}")

# Funktion für die Pfad-Vervollständigung
def complete_path(text, state):
    # Get the directory and the partial file name from the input
    dir_name, partial_file = os.path.split(text)
    # Use glob to find matching files
    matches = glob.glob(os.path.join(dir_name, partial_file + '*'))
    if state < len(matches):
        return matches[state]
    else:
        return None

# Function to complete file paths manually by showing suggestions
def show_path_suggestions(input_text):
    # Get the directory and the partial file name
    dir_name, partial_file = os.path.split(input_text)
    
    # Use glob to find matching files
    matches = glob.glob(os.path.join(dir_name, partial_file + '*'))
    
    # If there are any matching files, display them
    if matches:
        print("Mögliche Vervollständigungen:")
        for match in matches:
            print(match)
    else:
        print("Keine Übereinstimmungen gefunden.")

    
# Funktion zum Importieren eines Gedichts aus einer Datei mit Pfad-Vervollständigung
# Function to import a poem from a file with path completion
# Function to import a poem from a file with path suggestions
def import_poem_from_file(language):
    try:
        # Get the file path input from the user
        file_path = input("Geben Sie den Pfad zur Datei ein (Tippen Sie den Anfang des Pfades ein und drücken Sie Enter): ")
        
        # Show file path suggestions
        show_path_suggestions(file_path)

        # Prompt user for the complete path after suggestions are shown
        file_path = input("Geben Sie den vollständigen Pfad zur Datei ein: ")

        # Check if the path exists
        if not os.path.exists(file_path):
            print("Fehler: Datei wurde nicht gefunden.")
            return

        with open(file_path, 'r', encoding='utf-8') as file:
            lines = file.readlines()

        # Assuming first line is the title, rest is content
        if len(lines) < 2:
            print("Fehler: Datei enthält nicht genug Daten (mindestens Titel und Inhalt erforderlich).")
            return

        title = lines[0].strip()  # First line as title
        content = "".join(lines[1:]).strip()  # Rest as content

        # Add poem to database
        add_poem(title, content)
    except Exception as e:
        print(f"Fehler beim Importieren des Gedichts: {e}")

def import_poem_from_file(language):
    try:
        # Use PathCompleter to enable tab completion for file paths
        file_completer = PathCompleter(only_directories=False)  # Set to False for files, True for directories only
        
        # Get the file path input with tab completion
        file_path = prompt("Geben Sie den Pfad zur Datei ein: ", completer=file_completer)
        
        # Check if the path exists
        if not os.path.exists(file_path):
            print("Fehler: Datei wurde nicht gefunden.")
            return

        with open(file_path, 'r', encoding='utf-8') as file:
            lines = file.readlines()

        # Assuming first line is the title, rest is content
        if len(lines) < 2:
            print("Fehler: Datei enthält nicht genug Daten (mindestens Titel und Inhalt erforderlich).")
            return

        title = lines[0].strip()  # First line as title
        content = "".join(lines[1:]).strip()  # Rest as content

        # Add poem to database
        add_poem(title, content)
    except Exception as e:
        print(f"Fehler beim Importieren des Gedichts: {e}")


MENU_TRANSLATIONS = {
    'en': {
        'menu_title': "Poem Management System",
        'add_poem': "1. Add Poem",
        'show_all': "2. Show All Poems",
        'show_random': "3. Show Random Poem",
        'edit_poem': "4. Edit Poem",
        'delete_poem': "5. Delete Poem",
        'change_language': "6. Change Language",
        'import_file': "7. Import Poem from File",
        'exit': "8. Exit",
        'choose_action': "Choose an action (1-8): ",
        'language_changed': "Session language successfully changed to",
        'invalid_choice': "Invalid choice. Please try again."
    },
    'de': {
        'menu_title': "Gedichtverwaltungssystem",
        'add_poem': "1. Gedicht hinzufügen",
        'show_all': "2. Alle Gedichte anzeigen",
        'show_random': "3. Zufälliges Gedicht anzeigen",
        'edit_poem': "4. Gedicht bearbeiten",
        'delete_poem': "5. Gedicht löschen",
        'change_language': "6. Sprache ändern",
        'import_file': "7. Gedicht aus Datei importieren",
        'exit': "8. Beenden",
        'choose_action': "Wählen Sie eine Aktion aus (1-8): ",
        'language_changed': "Session-Sprache erfolgreich geändert zu",
        'invalid_choice': "Ungültige Auswahl. Bitte versuchen Sie es erneut."
    },
    # Add more languages here...
}

def display_menu(translations):
    print("\n" + translations['menu_title'])
    print(translations['add_poem'])
    print(translations['show_all'])
    print(translations['show_random'])
    print(translations['edit_poem'])
    print(translations['delete_poem'])
    print(translations['change_language'])
    print(translations['import_file'])
    print(translations['exit'])

def main():
    session_language = 'de'  # Default language
    translations = MENU_TRANSLATIONS.get(session_language, MENU_TRANSLATIONS['en'])  # Fallback to English

    while True:
        display_menu(translations)  # Dynamically display menu based on the session language

        action = input(translations['choose_action'])

        if action == '1':
            title = input("Geben Sie den Titel des Gedichts ein: ")  # Input remains in fixed language for simplicity
            content = get_poem_content()
            add_poem(title, content)
        elif action == '2':
            show_all_poems(session_language)
        elif action == '3':
            show_random_poem(session_language)
        elif action == '4':
            poem_id = int(input("Geben Sie die ID des zu bearbeitenden Gedichts ein: "))
            update_poem(session_language, poem_id)
        elif action == '5':
            poem_id = int(input("Geben Sie die ID des zu löschenden Gedichts ein: "))
            delete_poem(session_language, poem_id)
        elif action == '6':
            session_language = choose_language()
            translations = MENU_TRANSLATIONS.get(session_language, MENU_TRANSLATIONS['en'])
            print(f"{translations['language_changed']} {session_language}.")
        elif action == '7':
            import_poem_from_file(session_language)
        elif action == '8':
            print("Programm beendet.")  # Fixed language for exit message
            break
        else:
            print(translations['invalid_choice'])

if __name__ == "__main__":
    main()