# Projektanweisungen für Vorlesung HTML

Lies `PROJECT.md` für die Ordnerstruktur, die Offline-Anforderungen und das Format des Manifests.

Wenn du eine neue Seite oder ein neues Folienprojekt hinzufügst, das im SQL Lab erscheinen soll, aktualisiere im selben Arbeitsschritt `slides/slides.json`. Trage den Eintrag mit `id` und `title` an der vorgesehenen Position ein. Die `id` muss exakt dem stabilen Ordnernamen entsprechen. Prüfe, dass das Manifest gültiges JSON ist und der registrierte Einstiegspunkt `slides/<id>/index.html` existiert.

Entwürfe können im Projekt liegen. Trage sie bei der Freigabe für das SQL Lab in das Manifest ein.

Nutze für neue HTML-Foliensätze `slides/_template/` und binde `../theme.css` sowie `../player.js` relativ ein. Ändere gemeinsame Gestaltungsvorgaben in `slides/theme.css`. Lege foliensatzspezifische Medien im jeweiligen Paket ab.

## PowerPoint-Folien gemeinsam analysieren

Exportiere jede PowerPoint-Folie vor der gemeinsamen Analyse als SVG. Liegt der SVG-Export aus der aktuellen Fassung bereits vor, verwende diesen als Grundlage der Analyse.
