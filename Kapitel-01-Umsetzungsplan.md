# Kapitel 01 · Introduction · Umsetzungsplan

**Umgesetzt:** Die 21 nativen HTML-Folien sind im Manifest registriert. Die Ausgangslage und die Spalte „Heute“ dokumentieren den Stand vor der Überarbeitung.

Die Spalte **Heute** bezieht sich auf die aktuelle Browserpräsentation mit 29 Folien. Die **SVG-Nummer** ist die Nummer aus der ursprünglichen PowerPoint-Datei. **Neu** ist die geplante Position nach dem Kürzen und Umbauen. Die neuen Folien werden auf Englisch im [gemeinsamen Foliendesign](FOLIEN-DESIGN.md) umgesetzt.

## Ausgangsstand

- Die HTML-Titelfolie, **So what is a database?** und **Advantages of the database compared to “storage on paper”** sind fertig. Ihre aktuelle Reihenfolge bleibt bestehen. Die frühere Frage „Why databases?“ und die frühere Fassung von „So what is a database?“ wurden entfernt. „…and many more operations!“ ist aus der Vorteilsfolie gestrichen.
- Die übrigen 26 Folien werden derzeit als SVG im ursprünglichen PowerPoint-Layout angezeigt. Die SVG-Exporte und die vorhandenen Tabellenwerte dienen als Quelle für den Umbau. Die HTML-Tabellen, nummerierten Markierungen und Vorteilkarten auf Folien 2 und 3 sind die unmittelbaren Designvorlagen.

## 1. Flat Files, Relationen und Ziele eines DBMS

| Heute | SVG | Neu | Umsetzung |
| --- | --- | --- | --- |
| 1–3 | – | 1–3 | Bestehende HTML-Folien übernehmen. |
| 4 · Why do we need a data model instead of using lists? | 06 | – | Entfernen. |
| 5 · Disadvantages of flat file databases | 07 | 4 | Die Adresstabelle wie auf „So what is a database?“ neu setzen. Originalwerte übernehmen und einzeilig zeigen. Redundanz und Inkonsistenz anhand der wiederholten Adresse und der abweichenden Schreibweisen markieren. Einfüge-, Änderungs- und Löschanomalie mit nummerierten Hinweisen den betroffenen Daten zuordnen. |
| 6 · Relations resolve these disadvantages | 08 | 5 | Die Personen-, Straßen-, Postleitzahl- und Ortstabellen im gemeinsamen Tabellenstil setzen. Zusammengehörige Werte kennzeichnen und die Referenzen zwischen den Tabellen mit klaren Verbindungen zeigen. Den vorhandenen Erklärungstext einschließlich des Beispiels mit mehreren Telefonnummern übernehmen. |
| 7 · Summary: Challenges of (relational) flat file databases | 09 | – | Entfernen. |
| 8 · Objectives and challenges of DBS | 10 | 6 | Die vier Bereiche als einheitliche Karten aufbauen. Große Datenmengen, parallele Zugriffe, Datenunabhängigkeit sowie Datenschutz und Datensicherheit mit den jeweiligen Leitfragen darstellen. Orangefarbene Akzente aus dem gemeinsamen Theme verwenden. |
| 9 · Is it good to have one data model? | 11 | – | Entfernen. |

## 2. Schemaarchitektur und Datenunabhängigkeit

| Heute | SVG | Neu | Umsetzung |
| --- | --- | --- | --- |
| 10 · Schema architecture introduction | 12 | 7 | Das Xoco-Beispiel und die Frage nach den unterschiedlichen Darstellungen beibehalten. Produktions- und Bestellsystem als zwei Ansichten desselben Datenbestands anordnen. Schema und Instanz knapp erklären und die drei Ebenen lesbar einführen. |
| 11 · External schemas | 13 | 8 | Produktions- und Bestellsicht mit den Originalwerten als HTML-Tabellen setzen. Beide Views klar beschriften. Lange Zutatenlisten erhalten ausreichend Platz oder eine Aufteilung in getrennte Einträge, damit einzelne Werte einzeilig bleiben. |
| 12 · Conceptual schema – representation in tables (relations) | 14 | 9 | Schokoladenprodukte, Zutaten und ihre Zuordnung als drei Tabellen zeigen. Primär- und Fremdschlüssel mit `PK` und `FK` markieren. Die beiden Verbindungen der Zuordnungstabelle zu Produkt und Zutat eindeutig am Schlüssel zeichnen. |
| 13 · Internal schema – internal organisation of the data | 15 | 10 | Suchbaum, gespeicherte Datensätze und den Überlaufbereich mit klar beschrifteten Knoten und Verbindungen neu zeichnen. Die Denkblasen durch kurze Hinweise im Tabellen- und Kartenstil ersetzen. Die vorhandenen Xoco-Datensätze als Beispiel verwenden. |
| 14–17 · Schema architecture – general / with example | 16–19 | 11 | Eine HTML-Folie mit einem festen Diagramm für **External**, **Conceptual** und **Internal** erstellen. Beim Weiterklicken erst die Produktionstabelle und Bestellsicht als externe Beispiele, dann die konzeptionellen Tabellen und zuletzt die interne Speicherstruktur einblenden. Die Darstellung der Abfrageverarbeitung und der Datenrepräsentation bleibt stehen. Rückwärtsnavigation und vollständige Lesefassung mitprüfen. |
| 18 · Schema architecture | 20 | 12 | In einer Übersicht Schema und Instanz gegenüberstellen, die drei Schemaebenen und ihren Bezug zu Anwendungen erklären und DDL und DML mit je einem kurzen Beispiel abgrenzen. |
| 19–20 · Data independence | 21–22 | 13 | Eine eigenständige Folie zu **Data independence** gestalten. Physische und logische Datenunabhängigkeit gegenüberstellen und mit je einem Beispiel zeigen, etwa einem geänderten Zugriffsweg und einer weiter nutzbaren View bei einer Schemaänderung. Die zweite separate Folie entfällt. |

## 3. Anwendungen, Systeme und Modelle

| Heute | SVG | Neu | Umsetzung |
| --- | --- | --- | --- |
| 21 · Application architectures (1) | 23 | 14 | Ein neues Zwei-Ebenen-Diagramm **Client ↔ Database Server** zeichnen. Eine kurze SQL-Anfrage und die dazugehörigen Ergebniszeilen sichtbar an den beiden Nachrichtenrichtungen platzieren. Auf dem Server zeigen, wo die Abfrage verarbeitet wird. |
| 22 · Application architectures (2) | 24 | 15 | Das gleiche Beispiel und dieselben Symbole für **Client ↔ Application Server ↔ Database Server** verwenden. Auf dem Hinweg HTTP-Anfrage und SQL-Abfrage zeigen, auf dem Rückweg Ergebniszeilen und HTTP-/JSON-Antwort. Die bereits erklärte Zwei-Ebenen-Darstellung aus dieser Folie streichen. |
| 23 · Why do we use a tier-architecture? | 25 | – | Die leere Fragefolie entfernen. |
| 24 · System architectures | 26 | – | Entfernen. |
| 25 · Example: Architecture of MySQL (simplified) | 27 | 16–17 | Durch zwei vergleichbar aufgebaute Architekturfolien ersetzen. **Microsoft SQL Server** zeigt eine T-SQL-Anfrage vom Client bis zum Ergebnis und die Rolle von Query Processor und Storage Engine. **PostgreSQL**, das ausdrücklich bestätigte Open-Source-Beispiel, zeigt dieselbe Ebene der Vereinfachung mit Clientverbindung, Backend-Prozess, Abfrageverarbeitung und Speicherung. Architekturdetails für beide Folien mit offizieller Dokumentation abgleichen. |
| 26 · Some specific systems | 28 | 18 | Eine Hersteller- und Systemübersicht mit **Object-relational databases**, **Object-oriented databases** und **XML database management systems** bauen. Jede Gruppe erhält eine passende visuelle Kennzeichnung. Produktlogos aus Hersteller- oder Projektquellen recherchieren, lokal einbinden und Quellen festhalten. Historische Beispiele bei Bedarf entsprechend kennzeichnen. |
| 27 · The term data model | 29 | 19 | **Structure**, **Operations** und **Integrity constraints** in drei gleichwertigen Bereichen zeigen. Die vorhandenen Beispiele zu Abfragen und zulässigen Werten passend zuordnen. |
| 28 · Examples of data models | 30 | 20 | Mit einem kleinen gemeinsamen Beispiel ein relationales Modell als Tabelle, ein ER-Modell als Entitäten mit Beziehung und einen Key-Value Store als Schlüssel-Wert-Paare nebeneinander zeigen. |
| 29 · Discussion | 31 | 21 | Alle vorhandenen Fragen in derselben Reihenfolge beibehalten. |

## Abschlussprüfung

1. Die Zielreihenfolge auf **21 Folien** prüfen. Mehrere Einblendungen auf derselben Folie zählen als eine Folie.
2. Tabellenwerte, Markierungen, Schlüsselbeziehungen und die unveränderten Diskussionsfragen gegen die SVG-Originale abgleichen. Für zusammengehörige Beispiele dieselben Daten verwenden.
3. Im Browser Vortrag, Skript, Folienübersicht und Tastatursteuerung prüfen. Die Schemaanimation schrittweise vorwärts und rückwärts durchgehen und die Tabellen bei schmalem Fenster auf abgeschnittene Werte prüfen.
4. Gemeinsame Gestaltung aus `slides/theme.css` verwenden. Grafiken und Logos lokal einbinden. Der Einstiegspunkt bleibt `slides/01_Introduction/index.html` mit der bestehenden Manifest-ID `01_Introduction`.
