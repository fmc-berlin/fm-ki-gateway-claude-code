# Claude Code mit dem F&M KI-Gateway

Diese Anleitung zeigt, wie Sie Claude Code (VS Code-Erweiterung und Kommandozeile) über das KI-Gateway von F&M Computer Systemhaus betreiben. Das Gateway nimmt Anfragen im Anthropic-Format an und leitet sie an die freigegebenen Modelle weiter. Zugangsdaten für Google Vertex AI oder andere Anbieter brauchen Sie lokal nicht. Die Anbindung übernimmt das Gateway auf dem Server.

- Gateway-Adresse: `https://gw.ai-ws.de`
- Zugang: ein persönlicher Virtual Key, den Sie von F&M erhalten
- Modelle: je nach Freigabe Claude Opus 5.5, Sonnet 5.5, Haiku 5.5 und Gemini-Modelle, siehe [Modelle](docs/modelle.md)

## Schnellstart in drei Schritten

1. Virtual Key bei F&M anfragen. Er gilt für Ihren Kunden-Zugang, nicht für andere Gateways.
2. Verbindung prüfen:
   ```sh
   export FM_GATEWAY_KEY="<Ihr-Virtual-Key>"
   ./scripts/pruefen.sh
   ```
3. Claude Code einrichten, je nach Arbeitsweise:
   - [VS Code mit Profilen](docs/vscode.md) (Gateway und eigenes Claude-Abo nebeneinander)
   - [Kommandozeile und Dauereinstellung](docs/cli.md)

## Inhalt

| Datei | Zweck |
| --- | --- |
| [docs/vscode.md](docs/vscode.md) | Zwei VS-Code-Profile einrichten und wechseln |
| [docs/cli.md](docs/cli.md) | Claude Code im Terminal, `settings.json`, Umgebungsvariablen, CI |
| [docs/modelle.md](docs/modelle.md) | Modell-IDs, Zuordnung zu Sonnet/Opus/Haiku, Hinweise zu Gemini |
| [docs/fehlerbehebung.md](docs/fehlerbehebung.md) | Fehlercodes und ihre Ursachen |
| [docs/api.md](docs/api.md) | Direkte Aufrufe mit curl (Messages- und Chat-Schnittstelle) |
| [examples/](examples) | Fertige Konfigurationsdateien zum Kopieren |
| [scripts/pruefen.sh](scripts/pruefen.sh) | Prüft Erreichbarkeit, Schlüssel und Modelle |

## Wichtige Regeln

- Die Base-URL lautet `https://gw.ai-ws.de` und hat kein `/v1` am Ende. Claude Code ergänzt den Pfad selbst.
- Der Virtual Key gehört nur in Ihre lokalen Benutzereinstellungen oder eine Umgebungsvariable, nicht in ein Repository und nicht in eine Projektdatei.
- Welche Modelle ein Key nutzen darf, legt F&M je Kunde fest. Ein Modell, das in der Auswahl erscheint, muss deshalb nicht freigegeben sein. Erst eine Antwort zeigt es.
- Für den Kunden-Zugang gilt das Gateway `gw.ai-ws.de`. Interne Gateways anderer Umgebungen sind nicht Teil dieser Anleitung.

## Getestet

Am 18.12.2026 mit einem Test-Key gegen `https://gw.ai-ws.de`:

- `scripts/pruefen.sh`: Gesundheitsprüfung, Schlüssel und Modellliste in Ordnung. `claude-sonnet-5-5`, `claude-opus-5-5`, `claude-haiku-5-5` und `gemini-4-argon` antworten über `/v1/messages`.
- Claude Code 2.1.280 (`claude -p`) mit den Variablen aus dieser Anleitung: Antwort „ok“ mit `claude-haiku-5-5` und mit `claude-sonnet-5-5`. Claude Code meldet dabei, dass es die Modell-IDs nicht im eigenen Katalog kennt, siehe [Fehlerbehebung](docs/fehlerbehebung.md). Das hat die Antwort nicht verhindert.

Claude Code sendet je Anfrage einen großen Systemprompt mit Werkzeugbeschreibungen. Planen Sie für Ihren Key deshalb ein Budget ein, das über wenige Cent hinausgeht.

## Stand

Geschrieben für Claude Code mit Modellen der Reihe 5.5 (Stand Dezember 2026). Modellnamen und Freigaben ändern sich. Maßgeblich ist die Liste, die `scripts/pruefen.sh` für Ihren Key ausgibt.

## Weiterführende Dokumentation

- [Claude Code in VS Code](https://code.claude.com/docs/en/vs-code)
- [Claude Code an ein LLM-Gateway anbinden](https://code.claude.com/docs/en/llm-gateway-connect)
- [Modellkonfiguration in Claude Code](https://code.claude.com/docs/en/model-config)
- [VS-Code-Profile](https://code.visualstudio.com/docs/configure/profiles)

## Kontakt

Fragen zu Zugang, Freigaben und Störungen richten Sie an Ihren Ansprechpartner bei F&M Computer Systemhaus GmbH, <https://fmc.berlin>.

## Lizenz

Text und Beispiele stehen unter der MIT-Lizenz, siehe [LICENSE](LICENSE).
