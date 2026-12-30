# F&M KI-Gateway: Coding-Assistenten anbinden

Diese Anleitungen zeigen, wie Sie Coding-Assistenten über das KI-Gateway von F&M Computer Systemhaus betreiben. Das Gateway ist unter `https://gw.ai-ws.de` erreichbar. Zugangsdaten für Google Vertex AI oder andere Anbieter brauchen Sie lokal nicht. Die Anbindung übernimmt das Gateway auf dem Server.

## Werkzeug wählen

| | [Claude Code](claude-code/README.md) | [Codex](codex/README.md) |
| --- | --- | --- |
| Schnittstelle | Anthropic Messages (`/v1/messages`) | OpenAI Responses (`/v1/responses`) |
| Base-URL | `https://gw.ai-ws.de` | `https://gw.ai-ws.de/v1` |
| Konfiguration | Umgebungsvariablen, `settings.json`, VS-Code-Setting | `~/.codex/config.toml` |
| VS Code | [Anleitung](claude-code/vscode.md) | [Anleitung](codex/vscode.md) |
| Terminal | [Anleitung](claude-code/cli.md) | [Anleitung](codex/cli.md) |
| Fehlerbehebung | [Claude Code](claude-code/fehlerbehebung.md) | [Codex](codex/fehlerbehebung.md) |

## Gemeinsam für beide

- Zugang: ein persönlicher Virtual Key, den Sie von F&M erhalten. Er gilt für beide Werkzeuge.
- Modelle: je nach Freigabe Claude Opus 5.5, Sonnet 5.6, Haiku 5.5, Gemini 4 Neon und GPT-6.3 Astra, siehe [Modelle](claude-code/modelle.md).
- Verbindung und Key prüfen:
  ```sh
  export FM_GATEWAY_KEY="<Ihr-Virtual-Key>"
  ./scripts/pruefen.sh
  ```
- Direkte Aufrufe mit curl: [docs/api.md](docs/api.md)
- Der Key gehört nur in Ihre lokalen Benutzereinstellungen oder eine Umgebungsvariable, nicht in ein Repository und nicht in eine Projektdatei.

## Welche Modelle hat Ihr Key?

Nicht jeder Key darf jedes Modell nutzen. Die Modellnamen in unseren Vorlagen sind Beispiele. Ist ein Modell für Ihren Key nicht freigegeben, lehnt das Gateway die Anfrage ab, meist mit Fehler `403`. Rufen Sie deshalb vor dem Einrichten und vor jeder Änderung an den Modellen die Liste für Ihren Key ab:

```sh
curl -s https://gw.ai-ws.de/v1/models -H "Authorization: Bearer $FM_GATEWAY_KEY"
```

Tragen Sie nur IDs ein, die in dieser Liste stehen. Fehlt Ihnen ein Modell, fragen Sie die Freigabe bei F&M an.

### Hinweis für KI-Agenten

Wenn Sie diese Anleitung einem KI-Agenten geben, damit er die Einrichtung oder ein Update übernimmt, gilt für ihn:

1. Zuerst die Modellliste mit dem Key des Nutzers abrufen (Befehl oben).
2. Nur IDs aus dieser Liste eintragen, auch wenn in einer Vorlage andere stehen.
3. Fehlt ein Modell aus der Vorlage, den Nutzer fragen, welches freigegebene Modell stattdessen verwendet werden soll. Keine ID raten.
4. Den Key nur in die Benutzereinstellungen oder eine Umgebungsvariable schreiben, nie in eine Projektdatei.
5. Zum Schluss jedes eingetragene Modell mit `./scripts/pruefen.sh <modell-id>` testen.

## Kontakt

Fragen zu Zugang, Freigaben und Störungen richten Sie an Ihren Ansprechpartner bei F&M Computer Systemhaus GmbH, <https://fmc.berlin>.

## Lizenz

Text und Beispiele stehen unter der MIT-Lizenz, siehe [LICENSE](LICENSE).
