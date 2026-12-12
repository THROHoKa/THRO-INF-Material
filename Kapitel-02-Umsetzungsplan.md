# Kapitel 02 · Review und Umsetzungsplan

Die Nummern beziehen sich auf die 36 Folien der Original-PPTX **Chapter 2 – Relational models and relational algebra**. Die Folien werden auf Englisch im gemeinsamen Vorlesungsdesign umgesetzt. SVG-Exporte aller 36 Originalfolien liegen für die Analyse vor. Dieser Plan hält das Review für die spätere Fortsetzung fest.

## Gestaltungsregeln

- Das Titelblatt, die Tabellen, die farbigen Markierungen und die Hinweisflächen aus Kapitel 1 als Vorlage verwenden. Farben und Typografie kommen aus `slides/theme.css`.
- Pro Folie den Rechenschritt oder die Beziehung in den Vordergrund stellen. Tabellen, Formeln und Resultate aufeinander ausrichten. Pfeile dort einsetzen, wo sie eine konkrete Zuordnung, Transformation oder Verbindung erklären.
- Formeln einheitlich im LaTeX-Stil mit lesbaren Operatoren und Indizes setzen. Formel- und Grafikressourcen lokal einbinden, damit die Folien auch ohne Server funktionieren.
- Alle Beispiel-, Aufgaben- und Lösungsdaten aus der Vorlage abgleichen. Inhaltlich freigegebene Folien in das gemeinsame Design übertragen.

## 1. Grundlagen, Schema und Integrität

| Originalfolie | Umsetzung |
| --- | --- |
| 1 · Chapter 2 | Titelfolie aus Kapitel 1 übernehmen und Kapiteltitel ersetzen. |
| 2 · Relational algebra, calculus and languages | Edgar F. Codds Bild und den Text darunter übernehmen. Das Kästchendiagramm durch eine klare Darstellung direkt vom theoretischen Fundament über die praktischen Anforderungen zu den Datenbanksprachen ersetzen. |
| 3 · Relational algebra and SQL | Die fachliche Gegenüberstellung beibehalten, den Text kürzen und dieselbe kleine Anfrage zweimal zeigen. Deklarativ mit SQL vorgeben, welches Ergebnis gesucht wird. Prozedural den Weg mit Selektion und Projektion darstellen. |
| 4 · The relational data model | Bestehende Inhalte in drei gleichwertige Bereiche gliedern. **Structure**, **Operations** und **Integrity Constraints** auf einen Blick erkennbar machen. |
| 5 · Running example for this lecture | Das vorhandene Beispiel mit seinen Daten beibehalten. Die Darstellung mit einheitlichen Tabellen, Beschriftungen und Akzenten aufwerten. |
| 6 · Representation of relations and terms | Textliste und Pfeilgrafik in einer beschrifteten Beispieltabelle zusammenführen. Relation, Schema, Attribut, Tupel und Attributwert direkt am jeweiligen Bestandteil kennzeichnen. |
| 7–8 · Definition of the relational data model | Formeln im LaTeX-Stil setzen. **Relation schema**, **domain function** und **relational database schema** am selben Beispiel mit `Students` und `Grade` zeigen. Die konkreten Tupel in der Instanz sichtbar von oben nach unten als \(T_0, T_1, T_2, T_3, \ldots\) beschriften. |
| 9 · Key constraint | Die gelben Kästen durch Markierungen im Tabellenstil und Hinweise in den Vorlagenfarben ersetzen. Bestehende Schlüsselbeispiele erhalten. |
| 10 · Exercise | Die Suchaufgabe zu Einzelattributen, Attributkombinationen, Schlüsselkandidaten und Primärschlüsseln beibehalten. Tabellen und Fragelayout an die Vorlage anpassen. |
| 11 · Referential integrity | Die vorhandenen Beziehungen mit gerichteten Pfeilen darstellen. Fremdschlüssel und referenzierten Schlüssel eindeutig an den betreffenden Tabellenspalten markieren. |
| 12 · Structure is set! | Als Zusammenfassung mit den bekannten Tabellen gestalten. Schema, Attribut, Tupel, Attributwert, Schlüssel und referenzielle Integrität zusammenführen. Bei Bedarf um die Unterscheidung zwischen Schema und Instanz sowie zwischen Schlüssel und Fremdschlüssel ergänzen. |

## 2. Relationale Operationen und Übungsfolien

| Originalfolie | Umsetzung |
| --- | --- |
| 13 · How do I generate relations from base relations? | `Students` und `Grade` als Ausgangstabellen zeigen. Den bisherigen Textkasten durch eine klar gesetzte Leitfrage mit erkennbarem Bezug zu den Tabellen ersetzen. |
| 14 · Query operations on tables | Inhalt und Reihenfolge beibehalten. Die gemeinsame Gestaltung anwenden. |
| 15 · Relational algebra: overview | Die Übersicht visuell neu ordnen. Operation, Symbol und Wirkung schnell vergleichbar machen. |
| 16 · Projection | Ein kleines Beispiel mit Eingangstabelle und Ergebnistabelle zeigen. Gewählte Spalten markieren und den Wegfall doppelter Ergebnistupel sichtbar machen. |
| 17 · Projection: Augmentation | Die beiden aufeinanderfolgenden Projektionen und die gleichwertige direkte Projektion mit ruhigen, leicht geschwungenen Verbindungen zeigen. |
| 18 · Selection | Das Sigma beibehalten. Prädikat, passende Zeilen und Ergebnis in aufeinander abgestimmten Tabellen darstellen. |
| 19 · Selection: Commutativity | Zwei Filterreihenfolgen mit einem kleinen, unmittelbar nachvollziehbaren Beispiel zeigen und das gleiche Ergebnis hervorheben. |
| 20 · Selection: Transposition | Selektion und Projektion als zwei vergleichbare Wege zeigen. Am Beispiel erkennbar machen, dass die Projektion die für das Prädikat benötigten Attribute enthalten muss. |
| 21 · Cross product | Zwei kleine Eingabetabellen und die Ergebnistabelle zeigen. Mit klaren Linien veranschaulichen, wie jede Zeile der einen Relation mit jeder Zeile der anderen kombiniert wird. Ein Beispiel mit zwei mal drei Tupeln macht die sechs Kombinationen überschaubar. |
| 22–23 · How do I generate relations from base relations? | Die Fortsetzung der Tutor-Aufgabe in zwei aufeinander abgestimmte Schritte bringen. Die großen Textkästen durch eine kurze Leitfrage, die Ausgangstabellen und die jeweils sichtbare Zwischenstufe ersetzen. |
| 24–25 · Another example | Die Aufgabe zu Personen, Kindern und Enkelkindern mit ruhiger Frage- und Tabellenansicht setzen. Die Lösung als nachvollziehbare Beziehungskette zeigen und die untere Grafik neu zeichnen. |
| 26–28 · Union und Example Union | Die Vereinigungs-Grafik neu zeichnen. Im vorhandenen Studentenbeispiel die beiden Abfragen und ihre Vereinigung mit passenden Tabellen, klaren Zwischenschritten und dem Ergebnis darstellen. |
| 29–31 · Difference, Intersection und Laws for transformation | Ein abgestimmtes Tabellendesign verwenden, bei dem Eingaben und Ergebnistupel leicht vergleichbar sind. Für die Transformationsgesetze gleichwertige Wege nebeneinander darstellen. |
| 32 · Relational Algebra Summary | Die Folie umbenennen. **Projection**, **Selection**, **Cross Product** und **Union** jeweils mit Operator und Mini-Beispiel zusammenfassen. |

## 3. Anwendung, Abschluss und Prüfung

| Originalfolie | Umsetzung |
| --- | --- |
| 33–34 · Application example | `Bike`, `Manufacturer` und `Country` wie die Tabellen in Kapitel 1 gestalten. Schlüssel und Fremdschlüssel markieren, die Beziehungen `BManufacturer → MName` und `MCountry → CCode` zeigen und die Herleitung mit Formel, Bedingung, Projektion und Ergebnis nachvollziehbar darstellen. |
| 35 · Independence and completeness | Inhaltlich beibehalten und im gemeinsamen Design setzen. |
| 36 · Discussion | Fragen und Reihenfolge aus dem Original übernehmen. |

Bei der Fortsetzung zuerst die vorhandenen SVG-Exporte der PPTX zuordnen. Danach die drei Blöcke in dieser Reihenfolge abarbeiten und pro Block Daten, Ergebnisse und Formeln mit der Vorlage vergleichen. Den fertigen Foliensatz im vorgesehenen Kapitelordner unter `slides/` speichern, in `slides/slides.json` registrieren und Vortrag, Skript, Druckansicht sowie Formeln und Grafiken lokal im Browser prüfen. Die separate Überarbeitung von Kapitel 1 bleibt ebenfalls Teil des übergeordneten Ziels.
