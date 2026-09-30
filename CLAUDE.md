# Projekt-Notizen für Claude

Diese Datei ist das Gedächtnis zwischen den Chats. Lies sie zuerst und arbeite
weiter, als wärst du im alten Chat dabei gewesen. Schreib neue Erkenntnisse und
offene Aufgaben hier rein, damit der nächste Chat sie kennt (egal ob Laptop oder PC).

## Nutzer

- Roblox-Name: `Emir787`
- Spricht Deutsch, bitte auf Deutsch antworten und einfach erklären.
- Arbeitet abwechselnd auf Laptop und PC. Der Chatverlauf wandert nicht mit,
  deshalb alles Wichtige hier und im Repo speichern.

## Projekt: „Chopped or Mogged“ (Roblox Studio)

Stand laut Screenshot vom 30.09.2026:

- Aura-System: Spieler haben einen Aura-Wert über dem Kopf
  (z. B. „Emir787 · Mogger · 814.1K AURA“).
- Rang-Stationen auf der Map mit Namen und benötigter Aura,
  z. B. „Gigachad – 75K Aura“, „Chad – 3?K Aura“, „LTN – 800 Aura“.
- Die LTN-Station hat ein Bodenfeld mit schwarzem Sonnen-Symbol und
  zusätzlich ein Label „100 Aura“.
- Map: Gras, orangene Wege, Kisten, ein lila Portal links, bunte Gebäude.
- Der Spieler hält eine Waffe/ein Werkzeug (Hammer/Axt).

Die Skripte des Spiels liegen noch **nicht** in diesem Repo, sondern nur in
Roblox Studio. Ziel: wichtige Skripte hier unter `src/` speichern.

## Offene Aufgaben

- [ ] Schwebende Köpfe/Gesichter bei den Rang-Stationen (Chad, LTN, ...) entfernen,
      sie sind im Weg. Klären, ob sie im Workspace liegen oder per Skript
      erzeugt werden.
- [ ] Doppeltes Label an der LTN-Station prüfen („800 Aura“ und „100 Aura“).
- [ ] Spiel-Skripte aus Roblox Studio ins Repo kopieren.

## Weitere Arbeit im Repo

- Branch `claude/affectionate-euler-ujxmdj`: `src/BauhausBuilder.server.lua`,
  ein Skript, das ein Bauhaus-Gebäude in Roblox baut (27.09.2026).
