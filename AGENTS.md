# Projektanweisungen für Vorlesung HTML

Lies `PROJECT.md` für die Ordnerstruktur, die Offline-Anforderungen und das Format des Manifests.

Wenn du eine neue Seite oder ein neues Folienprojekt hinzufügst, das im SQL Lab erscheinen soll, aktualisiere im selben Arbeitsschritt `slides/slides.json`. Trage den Eintrag mit `id` und `title` an der vorgesehenen Position ein. Die `id` muss exakt dem stabilen Ordnernamen entsprechen. Prüfe, dass das Manifest gültiges JSON ist und der registrierte Einstiegspunkt `slides/<id>/index.html` existiert.

Entwürfe können im Projekt liegen. Trage sie bei der Freigabe für das SQL Lab in das Manifest ein.

Nutze für neue HTML-Foliensätze `slides/_template/` und binde `../theme.css` sowie `../player.js` relativ ein. Ändere gemeinsame Gestaltungsvorgaben in `slides/theme.css`. Lege foliensatzspezifische Medien im jeweiligen Paket ab.

## PowerPoint-Folien gemeinsam analysieren

Exportiere jede PowerPoint-Folie vor der gemeinsamen Analyse als SVG. Liegt der SVG-Export aus der aktuellen Fassung bereits vor, verwende diesen als Grundlage der Analyse.

## PDF-Export für Foliensätze

Erzeuge bei jedem neuen HTML-Foliensatz im selben Arbeitsschritt ein farbiges PDF in A4-Querformat. Aktualisiere das PDF ebenfalls, wenn sich der Foliensatz ändert. Führe im Projektordner in PowerShell `./export-pdfs.ps1 -Deck <id>` aus. Ohne `-Deck` exportiert das Skript alle in `slides/slides.json` registrierten Foliensätze. Standardziel ist `slides/<id>/presentation.pdf`.

Das PDF enthält alle eigenständigen Folien und Zusatzfolien in der Vortragsreihenfolge. Bei Einblendungen innerhalb einer Folie zeige alle Elemente des letzten Zustands. Wenn mehrere aufeinanderfolgende HTML-Folien reine Animationszustände derselben Folie darstellen, gib allen Vorlagen der Folge denselben `data-print-group`-Wert. Im PDF erscheint dann nur die letzte Vorlage der Gruppe. Eigenständige Aufgabenkarten, Lösungen und inhaltlich eigenständige Schritte bleiben eigene PDF-Seiten.

Prüfe nach jedem Export Seitenzahl, Querformat, Farben und Lesbarkeit. Kontrolliere bei Animationsfolgen den vollständigen Endzustand und bei SQL-Folien die vollständige Abfrage im PDF.
