[Übersicht](../README.md) · [Claude Code](../claude-code/README.md) · **Codex**

# Codex mit dem F&M KI-Gateway

Diese Anleitung zeigt, wie Sie OpenAI Codex (Kommandozeile und IDE-Erweiterung für VS Code) über das KI-Gateway von F&M Computer Systemhaus betreiben. Codex spricht die Responses-Schnittstelle (`/v1/responses`). Das Gateway nimmt diese Anfragen an und leitet sie an die freigegebenen Modelle weiter, auch an Claude- und Gemini-Modelle.

- Gateway-Adresse: `https://gw.ai-ws.de/v1` (hier mit `/v1`, anders als bei Claude Code)
- Zugang: derselbe persönliche Virtual Key wie bei Claude Code
- Modelle: je nach Freigabe, siehe [Modelle](../claude-code/modelle.md)

## Schnellstart

1. Virtual Key bei F&M anfragen und Verbindung prüfen:
   ```sh
   export FM_GATEWAY_KEY="<Ihr-Virtual-Key>"
   ./scripts/pruefen.sh
   ```
2. Anbieter in `~/.codex/config.toml` eintragen ([Vorlage](examples/config.toml)):
   ```toml
   model = "claude-sonnet-5-6"
   model_provider = "fm_gateway"
   web_search = "disabled"

   [model_providers.fm_gateway]
   name = "F&M KI-Gateway"
   base_url = "https://gw.ai-ws.de/v1"
   env_key = "FM_GATEWAY_KEY"
   wire_api = "responses"
   ```
3. Codex starten, die Variable `FM_GATEWAY_KEY` muss im selben Terminal gesetzt sein:
   ```sh
   codex "Antworte nur mit: ok"
   ```

## Inhalt

| Datei | Zweck |
| --- | --- |
| [cli.md](cli.md) | Konfiguration, Profile, getrennte Konfiguration mit `CODEX_HOME`, Modellwechsel |
| [vscode.md](vscode.md) | Codex-Erweiterung in VS Code mit dem Gateway nutzen |
| [fehlerbehebung.md](fehlerbehebung.md) | Fehlercodes und typische Ursachen |
| [examples/config.toml](examples/config.toml) | Fertige Konfiguration zum Kopieren |

## Wichtige Regeln

- Die Base-URL endet hier auf `/v1`. Bei Claude Code steht sie ohne `/v1`.
- Der Key gehört in eine Umgebungsvariable (`env_key`), nicht in die `config.toml` und nicht in ein Repository. Das Feld `experimental_bearer_token` sollten Sie nicht verwenden.
- `web_search = "disabled"` ist nötig. Codex hängt sonst bei jeder Anfrage das Werkzeug Websuche an, und das lehnt die Richtlinie des Gateways für Claude-Modelle mit Fehler 400 ab.
- Codex kennt aktuell nur `wire_api = "responses"`. Das Gateway muss also `/v1/responses` anbieten. Bei `gw.ai-ws.de` ist das der Fall.
- Welche Modelle Ihr Key nutzen darf, legt F&M fest. Prüfen Sie das, bevor Sie `model` setzen, auch wenn ein KI-Agent die Einrichtung übernimmt, siehe [Welche Modelle hat Ihr Key?](../README.md#welche-modelle-hat-ihr-key).

## Weiterführende Dokumentation

- [Codex: Erweiterte Konfiguration](https://learn.chatgpt.com/docs/config-file/config-advanced)
- [Codex: Konfigurationsreferenz](https://learn.chatgpt.com/docs/config-file/config-reference)

## Lizenz

Text und Beispiele stehen unter der MIT-Lizenz, siehe [LICENSE](../LICENSE).
