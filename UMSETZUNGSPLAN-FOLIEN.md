# Umstellung der Vorlesungsfolien auf HTML

Die zwölf PowerPoint-Dateien im Projektordner sind der Umfang des Umbaus. Für das Design gelten [FOLIEN-DESIGN.md](FOLIEN-DESIGN.md) und für ausführbare Abfragen [SQL-STYLE.md](SQL-STYLE.md). Die Layouts aus Introduction und Relational Algebra sind die Referenz. Die vorhandenen Übungsdateien, Datenbanken und der Docker-Stack gehören nicht zum Umbau.

## Vorgehen pro Foliensatz

1. Die PowerPoint-Folien in ihrer tatsächlichen Reihenfolge als SVG exportieren. Die exportierten Folien als visuelle Referenz neben der PPTX ablegen und die Anzahl mit der Quelle abgleichen. Auch ausgeblendete Originalfolien exportieren und ihren Status beim HTML-Import berücksichtigen.
2. Titel, Text, Tabellen, Formeln, Beispiele, Diagramme und aufeinander aufbauende Folien gegen den Export prüfen. Inhalt und Reihenfolge beibehalten, soweit keine freigegebene Änderung vorliegt. Fachliche Korrekturen und bewusste Vereinfachungen festhalten.
3. Das Kapitel mit einheitlichem Titelblatt und nativen HTML-Folien im gemeinsamen Design umsetzen. Tabellen, Abläufe und Beispiele mit den vorhandenen Komponenten setzen. Komplexe Originalgrafiken als lokal eingebundene Abbildungen in passende HTML-Layouts integrieren, sofern sie für die Erklärung benötigt werden.
4. Bei geeigneten lesenden Abfragen einen Editor und eine Ergebnisvorschau nach SQL-STYLE einbauen. Die Abfragen gegen den vorgesehenen Übungsdatensatz prüfen. Schreibende Beispiele als Lehrcode darstellen. Bei Bedarf vorhandene schrittweise Darstellungen als Einblendungen übernehmen.
5. Den fertigen Foliensatz in `slides/slides.json` registrieren. Reihenfolge, Daten und Formeln mit der Vorlage vergleichen sowie Vortrag, Skript, Druck und relative Medienpfade lokal prüfen. Einen Satz erst nach diesen Prüfungen in der Übersicht als fertig markieren.

## Kapitelreihenfolge

| PowerPoint-Satz | Originalfolien | Stand |
| --- | ---: | --- |
| 01 · Introduction | 31 | Überarbeitet, gemäß Kapitelplan 21 HTML-Folien |
| 02 · Relational models and relational algebra | 36 | Überarbeitet, 36 HTML-Folien |
| 03 · SQL introduction | 51 | 51 HTML-Folien und fünf Zoo-Beispiele geprüft |
| 04 · Relational database design | 86 | 86 HTML-Folien im Vortrag, im Skript und im Druck geprüft |
| 05 · Database design process | 13 | 13 HTML-Folien im Vortrag, im Skript und im Druck geprüft |
| 06 · Conceptional Database Design | 57 | 57 HTML-Folien im Vortrag, im Skript und im Druck geprüft |
| 07 · Advanced SQL, Part 1 | 39 | 39 Originalfolien und sechs Zoo-Demos im Vortrag, im Skript und im Druck geprüft |
| 07 · Advanced SQL, Part 2 | 32 | 32 Originalfolien und eine Zoo-Demo im Vortrag, im Skript und im Druck geprüft |
| 07 · Advanced SQL, Part 3 | 39 | 39 Originalfolien einschließlich einer Zusatzfolie im Vortrag, im Skript und im Druck geprüft |
| 07 · Advanced SQL, Part 4 | 22 | 22 Originalfolien einschließlich einer Zusatzfolie im Vortrag, im Skript und im Druck geprüft |
| 08 · Transaction Management | 51 | 51 Originalfolien im Vortrag, im Skript und im Druck geprüft |
| 09 · Application programming and JPA | 25 | 25 Originalfolien im Vortrag, im Skript und im Druck geprüft |

## Fachliche Präzisierungen in Kapitel 4

- Folie 11 zeigt alle Kursangebote aus der Ausgangstabelle. Die doppelte Zeile für DB im Original ist durch OOP in SS23 ersetzt.
- Folie 17 zählt die Teilmengen eines Attributsatzes mit 2ⁿ. Bell-Zahlen zählen Mengenpartitionen. Auf Folie 36 ist G in der Hülle von A enthalten.
- Die Folien zu 3NF und BCNF verwenden die Bedingungen für nichttriviale funktionale Abhängigkeiten. Die Folien zur Synthese unterscheiden die vollständige 3NF-Synthese mit Schlüsselrelation von einem unvollständigen Zwischenschritt, der zusätzliche Tupel erzeugt. [UC Berkeley: Normalization](https://db.cs.berkeley.edu/dbcourse/lecs/19Norm2.pdf)

## Fachliche Präzisierungen in Kapitel 6

- Die ternäre Zoo-Beziehung kann direkt als eigene Relation abgebildet werden. Die Folien unterscheiden diese Möglichkeit von den binären Alternativen, die zusätzliche Annahmen an den Fachbereich stellen.
- Die SQL-Beispiele für 1:1-Beziehungen setzen UNIQUE auf die benötigten Schlüsselspalten. Beim zusammengesetzten Fremdschlüssel auf Folie 43 entspricht die Spaltenfolge dem referenzierten Schlüssel. Auf Folie 46 bleiben Straßentyp und Länge aus dem ER-Modell im SQL-Schema erhalten.

## Fachliche Präzisierungen in Kapitel 7, Teil 1

- Die BikeStore-Originalabfragen bleiben als Lehrcode erhalten. Die sechs interaktiven Zoo-Beispiele wurden über die Folien-Schnittstelle geprüft. Die lokale BikeStore-Fassung enthält 727 Kunden, neben 1.445 im Beispiel der Originalpräsentation.
- Die Bestellwertbeispiele gruppieren je nach Aufgabe nach der Bestell- oder Kunden-ID. Der Netto-Bestellwert berücksichtigt den Rabatt mit `1 - discount`. Der Vergleich der beiden Top-k-Varianten berücksichtigt Gleichstände und schließt den neuesten Auftrag ein.
- Die Folien unterscheiden Equi-, Natural- und Semi-Joins, erläutern NULL bei Outer Joins und verwenden `UNION ALL` bei der Nachbildung eines Left Joins. Die logische Reihenfolge bei Aliasen richtet sich nach [Microsoft Learn: SELECT (Transact-SQL)](https://learn.microsoft.com/en-gb/sql/t-sql/queries/select-transact-sql).

## Fachliche Präzisierungen in Kapitel 7, Teil 2

- Die Zusatzfolie „Division“ bleibt in der ursprünglichen Reihenfolge im Skript und kann über die Übersicht geöffnet werden. Vorwärts- und Rückwärtsnavigation überspringen sie bei normalen Vorträgen.
- Die Tiefenbegrenzung steht im rekursiven Teil der Busabfrage. Das Zyklusbeispiel vergleicht vollständige Stationsnamen in einem begrenzten Pfad. PostgreSQL unterstützt CYCLE. [Microsoft Learn: Recursive CTEs](https://learn.microsoft.com/en-us/sql/t-sql/queries/recursive-common-table-expression-transact-sql) · [PostgreSQL: WITH Queries](https://www.postgresql.org/docs/current/queries-with.html)
- Die Divisionsbeispiele testen, ob jede angeforderte Eigenschaft vorkommt. Die Folien-Schnittstelle akzeptiert keine CTEs. Das ausführbare Divisionsbeispiel nutzt die freigegebenen Zoo-Tabellen, die Busabfragen bleiben als Lehrcode erhalten.

## Fachliche Präzisierungen in Kapitel 7, Teil 3

- Beim Beispiel mit Ausgabeparameter steht 10 für eine Erhöhung um 10 %. Die ABC-Klassifizierung macht ihren Umgang mit Gleichständen explizit.
- Die Folien unterscheiden erlaubte zeitabhängige Ausdrücke von unzulässigen Operationen in SQL-Server-Funktionen. Die Triggerbeispiele arbeiten mit allen betroffenen Zeilen in inserted oder deleted. Die Frage zu Lieblingsfutter unterscheidet „höchstens eins“ von „genau eins“. [Microsoft Learn: User-defined functions](https://learn.microsoft.com/sql/relational-databases/user-defined-functions) · [Microsoft Learn: inserted and deleted](https://learn.microsoft.com/en-us/sql/relational-databases/triggers/use-the-inserted-and-deleted-tables)

## Fachliche Präzisierungen in Kapitel 7, Teil 4

- Die Folien unterscheiden aktualisierbare Join-Views, mehrdeutige Schreiboperationen und die Wirkung von WITH CHECK OPTION auf Änderungen über die View. [Microsoft Learn: CREATE VIEW](https://learn.microsoft.com/en-us/sql/t-sql/statements/create-view-transact-sql)
- Die Rechtebeispiele unterscheiden Server-Login, Datenbankbenutzer, public-Rolle und weitere wirksame Berechtigungen. Die Anmeldedaten aus dem Beispiel sind als Bereitstellungsschritt beschrieben. [Microsoft Learn: Database-level roles](https://learn.microsoft.com/en-us/sql/relational-databases/security/authentication-access/database-level-roles)

## Fachliche Präzisierungen in Kapitel 8

- Der Kontotransfer im fehlerhaften Ablauf endet mit K3 = 1.100 und einer falschen Gesamtsumme von 3.100. Der Ablauf macht sichtbar, welches Update verloren geht.
- Präzedenzgraph und Wait-for-Graph werden getrennt erläutert. Ein azyklischer Präzedenzgraph kennzeichnet Konfliktserialisierbarkeit, während ein Zyklus im Wait-for-Graphen auf einen Deadlock hinweist. Ein Dirty Read setzt keinen solchen Zyklus voraus.
- Die Folien unterscheiden Sperrprotokolle und SQL-Isolationsstufen. Bei der Vergleichstabelle für Lost Updates wird das konkrete SQL-Server-Szenario benannt. [Microsoft Learn: Transaction isolation levels](https://learn.microsoft.com/en-us/sql/t-sql/statements/set-transaction-isolation-level-transact-sql) · [Microsoft Learn: Locking and row versioning](https://learn.microsoft.com/en-us/sql/relational-databases/sql-server-transaction-locking-and-row-versioning-guide)

## Fachliche Präzisierungen in Kapitel 9

- Die JDBC-Folien zeigen gebundene Parameter, kontrolliertes Schließen von Ressourcen und den Unterschied zwischen vorwärts laufenden und scrollbaren ResultSets. Die leeren Live-Coding-Folien zu persist, find und remove enthalten jetzt kurze Java-Beispiele.
- Das Persistenzbeispiel nutzt den Namensraum jakarta.persistence und ein validiertes JPA-3.2-XML-Schema. Die JOINED-Strategie wird an der Wurzel der Vererbung gesetzt. Reine Java- sowie JDBC- und JPA-Ausschnitte wurden mit javac und den API-Typen kompiliert. [Jakarta Persistence 3.2](https://jakarta.ee/specifications/persistence/3.2/jakarta-persistence-spec-3.2) · [Oracle: ResultSet](https://docs.oracle.com/en/java/javase/21/docs/api/java.sql/java/sql/ResultSet.html)

## Abschlussprüfung

- Die zwölf PowerPoint-Dateien enthalten 482 Originalfolien. Der SVG-Abgleich erfasst alle 482. Der HTML-Stand umfasst 479 Vorlesungsfolien. Kapitel 1 ist gemäß seiner Review-Vorgaben gekürzt, und Advanced SQL enthält sieben zusätzliche interaktive Beispiele. Der separate SQL-Test umfasst eine weitere Folie.
- Alle 13 Manifest-Einträge wurden mit dem endgültigen gemeinsamen Theme und Player lokal in Chrome in zwei Fenstergrößen geprüft. Der Test umfasst Vortrag, Skript, relative Ressourcen und die Navigation von Zusatzfolien. Für die zwölf Kapitel liegen PDF-Ausgaben mit der jeweils erwarteten Folienanzahl vor.
- Der SQL-Lab-Importer verarbeitete alle 13 Einträge und ihre gemeinsamen Ressourcen in einem isolierten Test. Die 13 eingebauten Abfragen ergaben die hinterlegten Ergebnisvorschauen am lokalen Endpunkt. Bearbeitete Abfragen, die Fehlermeldung bei einer ungültigen Abfrage und das Zurücksetzen im Browser wurden geprüft.
