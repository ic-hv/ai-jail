# Allgemeine Hinweise

## Browsing (via chrome-devtools MCP)

- Der MCP-Browser sieht den Pfad `/root/work` unter `/tmp/work`.
- Lokale Dateien `/root/work/<datei>` daher als `file:///tmp/work/<datei>` öffnen.
- Das Mapping gilt nur im Browser; im Dateisystem des Agenten lautet der Pfad weiterhin `/root/work`.
