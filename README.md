# TEST

## Bauhaus in Roblox Studio

`src/BauhausBuilder.server.lua` baut ein Bauhaus-Gebäude (inspiriert vom Bauhaus Dessau):

- Werkstattflügel mit Glasfassade, schwarzen Pfosten und weißem Flachdach
- Vertikaler Schriftzug „BAUHAUS“
- Weißer Atelierflügel mit Fensterbändern und blauen Balkonen
- Gelber zylindrischer Treppenturm
- Skulpturen: roter Kreis, gelbes Dreieck, blaues Quadrat
- Betonplatz mit Spawn-Punkt

### So verwendest du es

1. Roblox Studio öffnen und einen Ort (z. B. „Baseplate“) erstellen.
2. **Dauerhaft bauen:** *View → Command Bar* öffnen, den Inhalt der Datei einfügen und Enter drücken.
   Das Modell `Bauhaus` erscheint im Workspace und wird mit dem Ort gespeichert.
3. **Oder beim Spielstart bauen:** Ein neues `Script` in `ServerScriptService` anlegen, den Code einfügen und *Play* drücken.

Das Script kann mehrfach ausgeführt werden – ein vorhandenes `Bauhaus`-Modell wird vorher ersetzt.
