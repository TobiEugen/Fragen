# Fragen

Eine kleine App, um sich auf Gespräche vorzubereiten:

- Gruppen und Personen mit eigenen Fragen und Infofeldern
- Top 3 Favoriten-Fragen pro Person und Gruppe
- Geburtstage und weitere Termine, mit Hinweis auf der Startseite
- Nachfragen mit Datum („In 2 Wochen nachfragen“)
- Spickzettel-Ansicht vor einem Treffen
- Eigener Bereich für eine Person mit Gesprächsthemen und Notizen
- 5 eigene Small-Talk-Fragen auf der Startseite

## Dateien

- `fragen.html` – Quelle der App (so wird sie auch als Claude-Artifact veröffentlicht)
- `index.html` – vollständige Seite für GitHub Pages, erzeugt mit `build.ps1`
- `build.ps1` – baut `index.html` aus `fragen.html`

## Speichern der Daten

- In der Claude-Version werden die Daten im Claude-Konto gespeichert und zwischen Geräten abgeglichen.
- Auf GitHub Pages bleiben die Daten nur im Browser des jeweiligen Geräts (localStorage).
