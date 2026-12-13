# Vorlesung HTML

Dieses Projekt enthält die HTML-Folienskripte der Datenbankvorlesung. Das SQL Lab liest `slides/slides.json`, um die eingebundenen Foliensätze und ihre Reihenfolge zu bestimmen.

## Git-Repository

Der Projektordner `Vorlesung_html` ist die Wurzel des Git-Repositories für die Vorlesungsmaterialien und HTML-Foliensätze. Das GitHub-Repository ist [THROHoKa/THRO-INF-Material](https://github.com/THROHoKa/THRO-INF-Material). Es ist als Remote `origin` eingerichtet. Der Hauptbranch `main` verfolgt `origin/main`.

## Ordnerstruktur

Jeder Foliensatz hat unter `slides/` einen eigenen Ordner mit einer `index.html`. Foliensatzspezifische Bilder und weitere Dateien werden mit diesem Ordner veröffentlicht. Die Folien verwenden relative Pfade wie `images/join-diagram.svg`, damit sich derselbe Foliensatz lokal und offline im Browser öffnen lässt.

Beispielstruktur:

```text
slides/
├── slides.json
├── theme.css
├── player.js
├── assets/
├── _template/
├── relational-model/
│   ├── index.html
│   └── images/
├── sql-joins/
│   ├── index.html
│   └── images/
└── recursion/
    ├── index.html
    └── examples/
```

## Gemeinsame Vorlage

Farben, Layouts und Beispiele für alle Kapitel stehen in der [Folien-Design-Richtlinie](FOLIEN-DESIGN.md). Aufbau und Verhalten interaktiver SQL-Beispiele stehen in der [SQL-Stilrichtlinie](SQL-STYLE.md).

Kopiere `slides/_template/` in einen eigenen Ordner unter `slides/` und ersetze den Kapiteltitel und die Beispielinhalte in `index.html`. Jede native Folie steht in einem `<template data-slide>` und erscheint in der Reihenfolge dieser Elemente. Die Vorlage enthält eine Titelfolie, eine Inhaltsfolie mit Tabelle, SQL-Code und Merksatz, eine Agenda und eine Bildergalerie.

- `slides/theme.css` enthält die gemeinsamen CSS-Regeln. Farben, Schriftgrößen und Abstände stehen als CSS-Variablen am Dateianfang. Ändere zum Beispiel `--accent`, um Hauptfarbe und die daraus abgeleiteten Akzentfarben aller Foliensätze zu ändern. Lade die Seite anschließend neu.
- Die Foliensätze verlinken `../theme.css`, `../player.js` und die gemeinsamen Grafiken unter `../assets/`. Gib für die Offline-Nutzung und die Veröffentlichung den Verzeichnisbaum ab `slides/` mit diesen relativen Pfaden weiter.
- Die Vorlage zeigt das optionale Titelfoto dezent am rechten Rand. Entferne das markierte Fotoelement, wenn du einen Kapitelstart ohne Foto möchtest.
- Die Agenda verwendet `agenda`, das Bildraster `image-gallery`. Für verlinkte Bilder enthält der Kartenlink das Bild und einen Text mit `image-gallery__label`. Für reine Abbildungen kann stattdessen `figure` mit `figcaption` verwendet werden. Die Klasse `image-gallery__contain` passt Diagramme proportional in das Bildraster ein, sodass sie vollständig sichtbar sind.
- Die zwölf PowerPoint-Foliensätze liegen als englischsprachige HTML-Folien vor. Kapitel 1 enthält 21 Folien gemäß dem [Kapitelplan](Kapitel-01-Umsetzungsplan.md). Kapitel 2 enthält 36 Folien mit lokalem MathML. Die Kapitelübersicht und die fachlichen Änderungen stehen im [Umsetzungsplan](UMSETZUNGSPLAN-FOLIEN.md).
- Ausgeblendete Originalfolien können mit `data-source-hidden="true"` als Zusatzfolien erhalten bleiben. Die Vortragsnavigation überspringt sie. Übersicht, Direktlink, Skript und Druck enthalten sie weiterhin.
- Der Modus **Skript** zeigt die zugehörige `presentation.pdf` an. **Drucken** verwendet das Drucklayout des Foliensatzes. Über **PDF öffnen** lässt sich das Dokument direkt im PDF-Viewer öffnen.

## Einbindung ins SQL Lab

`slides/slides.json` enthält eine geordnete Liste von Objekten mit `id` und `title`. Beispiel:

```json
[
  { "id": "relational-model", "title": "The Relational Model" },
  { "id": "sql-joins", "title": "Joins in SQL" },
  { "id": "recursion", "title": "Recursive Queries" }
]
```

- `id` entspricht exakt dem Ordnernamen unter `slides/` und bleibt stabil. Das SQL Lab öffnet relativ zu diesem Verzeichnis zum Beispiel `sql-joins/index.html`.
- `title` ist der sichtbare Titel im SQL Lab. Titel und Reihenfolge können in der JSON-Datei geändert werden, während die Ordnernamen und Links gültig bleiben.
- Die Reihenfolge der Einträge bestimmt die Anzeige im SQL Lab. Ein Entwurf kann bereits im Projekt liegen. Er erscheint im SQL Lab, sobald er in die Liste aufgenommen wird.
- Jede neue Seite und jedes neue Folienprojekt, die im SQL Lab eingebunden werden sollen, werden bei der Aufnahme in `slides/slides.json` eingetragen.
