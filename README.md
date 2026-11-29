# Library Management System (JavaFX + MySQL)

A Java desktop application for keeping track of borrowed library books. It has a JavaFX interface defined in FXML and stores its data in a MySQL database through JDBC.

This is a **secondary school (high school) project**, published as it was written, and one of my first applications with a graphical interface and a database. The known issues are listed below instead of being hidden.

![Application window](images/app.png)

## What it does

The application has one window, "ČLANSKA KARTA" (member card). Each record is one card entry: the member (first name, last name, address), the book (title, author), the date it was borrowed and returned, and the ID of the library it belongs to.

- **Dodaj** (add) inserts a new card entry.
- **Izmijeni** (edit) updates an entry.
- **Izbriši** (delete) removes an entry.
- A table lists all entries and refreshes after every change.

To edit or delete an entry, type its card ID into the form; clicking a table row does not fill in the form.

## Technology

| Technology | Purpose |
|---|---|
| Java 8 | Language (project is set to source/target 1.8) |
| JavaFX + FXML | Desktop user interface |
| MySQL | Database |
| JDBC (`mysql-connector-j` 8.0.31) | Database connection |
| NetBeans + Apache Ant | IDE and build |

## Database

Two tables, created by [`database/database.sql`](biblioteka-project/database/database.sql):

| Table | Columns |
|---|---|
| `biblioteka` | `id_biblioteka` (PK), `naziv`, `adresa`, `telefon` |
| `kartica` | `id_kartica` (PK), `ime`, `prezime`, `adresa`, `datumd`, `datumv`, `naziv`, `pisac`, `id_biblioteka` (FK to `biblioteka`) |

The application reads and writes `kartica` only. Libraries are added directly in the database, and a library must exist before a card can reference it. Dates are stored as plain text.

## Project Structure

```text
biblioteka-project/
├── database/database.sql         # Schema and sample data
├── src/biblioteka1/
│   ├── Biblioteka1.java          # Application entry point
│   ├── FXMLDocument.fxml         # Window layout
│   ├── FXMLDocumentController.java  # Button handlers (add, edit, delete)
│   ├── kartica.java              # Model: one card entry
│   └── veza.java                 # Database connection and queries
├── nbproject/                    # NetBeans project files
├── build.xml
└── manifest.mf
```

## How to Run

**Requirements:** JDK 8 with JavaFX (for example Oracle JDK 8 or a JavaFX-bundled build), MySQL Server, NetBeans, and the MySQL Connector/J 8.0.31 jar.

1. Clone the repository:
   ```bash
   git clone https://github.com/exuaaq/library-management.git
   cd library-management/biblioteka-project
   ```
2. Create the database and sample data:
   ```bash
   mysql -u root -p < database/database.sql
   ```
3. Check the connection settings in `src/biblioteka1/veza.java`. By default it connects to `jdbc:mysql://localhost:3306/biblioteka` as user `root` with an empty password; change them to match your server.
4. Open the project in NetBeans (*File → Open Project*). `nbproject/project.properties` expects the driver at `C:\Program Files (x86)\MySQL\Connector J 8.0\mysql-connector-j-8.0.31.jar`. If yours is elsewhere, remove the missing library and add the jar under *Libraries → Add JAR/Folder*.
5. Run the project (*Run → Run Project*).

## Known Limitations

This was written while learning, and it shows in a few places:

- SQL statements for add, edit and delete are built by concatenating the text fields, so the application is vulnerable to SQL injection. They should be rewritten with parameterized queries.
- Edit updates every card of the same library as well as the card with the given ID, because of the `OR` in its `WHERE` condition.
- No login, search, or validation of input; dates are free text.
- Errors from the database are shown in Swing dialog boxes or printed to the console.
- The driver path in `project.properties` is specific to a Windows installation.

## Possible Improvements

If I came back to this project, I would start with:

- Parameterized queries and a corrected edit condition
- Fill the form when a table row is selected
- Manage libraries from the application
- Real date fields and input validation
- Search and filtering
- Maven or Gradle build instead of the NetBeans Ant project
