# Password Generator

Eine kleine Delphi-VCL-Anwendung, die zufällige Passwörter erzeugt.

## Was macht der Code?

- Der Nutzer gibt eine gewünschte Passwortlänge ein (`edtLength`)
- Über Checkboxen wählt er aus, welche Zeichentypen enthalten sein sollen:
  - Großbuchstaben
  - Kleinbuchstaben
  - Ziffern
  - Sonderzeichen
- Klick auf **"Generieren"** erzeugt ein zufälliges Passwort aus den gewählten Zeichen und zeigt es in `edtPassword` an
- Klick auf **"Kopieren"** kopiert das Passwort in die Zwischenablage

## Kleine Hinweise

- Es muss mindestens eine Zeichenart ausgewählt sein, sonst kommt eine Fehlermeldung
- Die Länge muss eine gültige, positive Zahl sein
- Verwendet Delphis normalen `Random()`-Zufallsgenerator (kein kryptografisch sicherer Zufall)
