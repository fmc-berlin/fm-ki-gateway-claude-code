# Modelle

Das Gateway verwendet eigene Modell-IDs. Groß- und Kleinschreibung zählen.

| Modell | ID im Gateway |
| --- | --- |
| Claude Opus 5.5 | `claude-opus-5-5` |
| Claude Sonnet 5.6 | `claude-sonnet-5-6` |
| Claude Haiku 5.5 | `claude-haiku-5-5` |
| Gemini 4 Neon | `gemini-4-neon` |
| GPT-6.3 Astra (EU) | `gpt-6-3-astra-eu` |

Die Claude-Modelle laufen in der EU-Region. Die Tabelle zeigt, was es am Gateway gibt. Ihr Key darf möglicherweise nur einen Teil davon nutzen. Maßgeblich ist die Liste, die das Gateway für Ihren Key ausgibt:

```sh
curl -s https://gw.ai-ws.de/v1/models -H "Authorization: Bearer $FM_GATEWAY_KEY"
```

## Zuordnung in Claude Code

Claude Code kennt drei Stufen, die in der Modellauswahl als Sonnet, Opus und Haiku erscheinen. Jede Stufe zeigt über eine Variable auf eine Gateway-ID:

| Variable | Empfohlener Wert |
| --- | --- |
| `ANTHROPIC_DEFAULT_SONNET_MODEL` | `claude-sonnet-5-6` |
| `ANTHROPIC_DEFAULT_OPUS_MODEL` | `claude-opus-5-5` |
| `ANTHROPIC_DEFAULT_HAIKU_MODEL` | `claude-haiku-5-5` |

Claude Code nutzt die Haiku-Stufe für kleine Hilfsaufgaben. Ist Haiku für Ihren Key nicht freigegeben, tragen Sie hier `claude-sonnet-5-6` ein.

## Neon und Astra als zusätzliche Auswahl

Wenn Sie den Block `modelPicker` aus der [Kommandozeilen-Anleitung](cli.md) nutzen, tragen Sie die Modelle dort als weitere Zeilen ein:

```json
{ "model": "gemini-4-neon", "label": "Gemini 4 Neon (F&M Gateway)", "behavesAs": "claude-sonnet-4-6" },
{ "model": "gpt-6-3-astra-eu", "label": "GPT-6.3 Astra (F&M Gateway)", "behavesAs": "claude-sonnet-4-6" }
```

Ohne `modelPicker` nehmen Sie zwei weitere Variablen. Damit erscheint ein zusätzliches Modell in `/model`:

```json
{ "name": "ANTHROPIC_CUSTOM_MODEL_OPTION", "value": "gemini-4-neon" },
{ "name": "ANTHROPIC_CUSTOM_MODEL_OPTION_NAME", "value": "Gemini 4 Neon (Gateway)" }
```

Für Gemini 4 Neon müssen Sie außerdem `DISABLE_PROMPT_CACHING` auf `1` setzen. Claude Code fordert sonst eine Zwischenspeicherung an, die Neon nicht unterstützt, und jede Anfrage endet mit Fehler `400`. Die Variable gilt für alle Modelle der Sitzung:

```json
{ "name": "DISABLE_PROMPT_CACHING", "value": "1" }
```

In `~/.claude/settings.json` steht sie im Block `env` als `"DISABLE_PROMPT_CACHING": "1"`.

Nicht-Claude-Modelle verstehen nicht jede Funktion von Claude Code gleich gut, etwa Erweiterungen des Denkmodus. Fehler zeigen sich dort meist als Hinweis auf nicht unterstützte Parameter. Dann hilft Sonnet oder Opus.

## Datenschutz-Schalter

F&M kann je Kunde einen Schutz für personenbezogene Daten vorschalten. Ist er für Ihren Key aktiv, werden Anfragen vor dem Modellaufruf geprüft. Das kann Antworten leicht verändern, etwa wenn Namen oder Adressen im Prompt maskiert werden. Fragen dazu beantwortet Ihr Ansprechpartner bei F&M.
