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
- Modelle: je nach Freigabe Claude Opus 5.5, Sonnet 5.5, Haiku 5.5, Gemini 4 Neon und GPT-6.3 Astra, siehe [Modelle](claude-code/modelle.md).
- Verbindung und Key prüfen:
  ```sh
  export FM_GATEWAY_KEY="<Ihr-Virtual-Key>"
  ./scripts/pruefen.sh
  ```
- Direkte Aufrufe mit curl: [docs/api.md](docs/api.md)
- Der Key gehört nur in Ihre lokalen Benutzereinstellungen oder eine Umgebungsvariable, nicht in ein Repository und nicht in eine Projektdatei.
- Welche Modelle ein Key nutzen darf, legt F&M je Kunde fest. Erst eine Antwort zeigt, ob ein Modell freigegeben ist.

## Kontakt

Fragen zu Zugang, Freigaben und Störungen richten Sie an Ihren Ansprechpartner bei F&M Computer Systemhaus GmbH, <https://fmc.berlin>.

## Lizenz

Text und Beispiele stehen unter der MIT-Lizenz, siehe [LICENSE](LICENSE).
