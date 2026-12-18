# Modelle

Das Gateway verwendet eigene Modell-IDs. Groß- und Kleinschreibung zählen.

| Modell | ID im Gateway |
| --- | --- |
| Claude Opus 5.5 | `claude-opus-5-5` |
| Claude Sonnet 5.5 | `claude-sonnet-5-5` |
| Claude Haiku 5.5 | `claude-haiku-5-5` |
| Gemini 4 Argon | `gemini-4-argon` |
| Standardmodell von F&M | `standard` |

Die Claude-Modelle laufen in der EU-Region. Welche Modelle Ihr Key nutzen darf, steht bei F&M in der Freigabe Ihres Kunden-Teams. Die tatsächliche Liste für Ihren Key liefert:

```sh
curl -s https://gw.ai-ws.de/v1/models -H "Authorization: Bearer $FM_GATEWAY_KEY"
```

Der Alias `standard` verweist auf das aktuelle Standardmodell von F&M und kann sich ändern. Für Claude Code empfehlen wir feste Claude-IDs.

## Zuordnung in Claude Code

Claude Code kennt drei Stufen, die in der Modellauswahl als Sonnet, Opus und Haiku erscheinen. Jede Stufe zeigt über eine Variable auf eine Gateway-ID:

| Variable | Empfohlener Wert |
| --- | --- |
| `ANTHROPIC_DEFAULT_SONNET_MODEL` | `claude-sonnet-5-5` |
| `ANTHROPIC_DEFAULT_OPUS_MODEL` | `claude-opus-5-5` |
| `ANTHROPIC_DEFAULT_HAIKU_MODEL` | `claude-haiku-5-5` |

Claude Code nutzt die Haiku-Stufe für kleine Hilfsaufgaben. Ist Haiku für Ihren Key nicht freigegeben, tragen Sie hier `claude-sonnet-5-5` ein.

## Gemini als zusätzliche Auswahl

Wenn Sie den Block `modelPicker` aus der [Kommandozeilen-Anleitung](cli.md) nutzen, tragen Sie Gemini dort als weitere Zeile ein, etwa `{ "model": "gemini-4-argon", "label": "Gemini 4 Argon (F&M Gateway)", "behavesAs": "claude-sonnet-4-6" }`. Ohne `modelPicker` gilt Folgendes:

Mit zwei weiteren Variablen erscheint ein Gemini-Modell in `/model`:

```json
{ "name": "ANTHROPIC_CUSTOM_MODEL_OPTION", "value": "gemini-4-argon" },
{ "name": "ANTHROPIC_CUSTOM_MODEL_OPTION_NAME", "value": "Gemini 4 Argon (Gateway)" }
```

Nicht-Claude-Modelle verstehen nicht jede Funktion von Claude Code gleich gut, etwa Erweiterungen des Denkmodus. Fehler zeigen sich dort meist als Hinweis auf nicht unterstützte Parameter. Dann hilft Sonnet oder Opus.

## Datenschutz-Schalter

F&M kann je Kunde einen Schutz für personenbezogene Daten vorschalten. Ist er für Ihren Key aktiv, werden Anfragen vor dem Modellaufruf geprüft. Das kann Antworten leicht verändern, etwa wenn Namen oder Adressen im Prompt maskiert werden. Fragen dazu beantwortet Ihr Ansprechpartner bei F&M.
