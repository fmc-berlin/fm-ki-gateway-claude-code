# Codex im Terminal

## Aufbau

Codex liest `~/.codex/config.toml`. Die Kommandozeile und die IDE-Erweiterung nutzen dieselbe Datei. Der Anbieter wird über `model_provider` ausgewählt und unter `[model_providers.<id>]` beschrieben.

| Feld | Wert für das Gateway |
| --- | --- |
| `base_url` | `https://gw.ai-ws.de/v1` |
| `env_key` | Name der Variablen mit dem Virtual Key, hier `FM_GATEWAY_KEY` |
| `wire_api` | `responses` |
| `requires_openai_auth` | nicht setzen (Standard `false`) |

Zusätzlich steht oberhalb der Anbieter-Tabelle `web_search = "disabled"`. Ohne diese Zeile schlägt jede Anfrage mit Fehler 400 fehl, siehe [Fehlerbehebung](fehlerbehebung.md).

Die Anbieter-ID `fm_gateway` ist frei wählbar. Die IDs `openai`, `ollama` und `lmstudio` sind reserviert.

## Eigene Konfiguration neben dem normalen Codex-Zugang

Wer Codex sonst mit einem ChatGPT-Konto nutzt, trennt das Gateway sauber ab. Zwei Wege:

### A. Profildatei

Eine Datei `~/.codex/fm.config.toml` mit denselben Schlüsseln wie oben, Aufruf:

```sh
codex --profile fm
```

Das Profil überschreibt nur die Werte, die in der Datei stehen. Die Tabelle `[profiles.<name>]` in der Hauptdatei wird von neueren Codex-Versionen nicht mehr gelesen.

### B. Eigenes Verzeichnis mit `CODEX_HOME`

```sh
mkdir -p ~/.codex-fm
cp examples/config.toml ~/.codex-fm/config.toml
alias codex-fm='CODEX_HOME=$HOME/.codex-fm codex'
```

Damit liegen Konfiguration, Anmeldedaten und Verlauf getrennt. Ihr normales `~/.codex` bleibt unberührt.

## Einzelne Werte per Aufruf ändern

```sh
codex -c model='"claude-haiku-5-5"' -c web_search='"disabled"' "Antworte nur mit: ok"
codex exec "Fasse README.md in drei Sätzen zusammen"
```

`codex exec` läuft ohne Rückfragen und eignet sich für Skripte. Den Key liefert dort der Secret-Speicher Ihres Systems als Umgebungsvariable.

## Windows PowerShell

```powershell
$env:FM_GATEWAY_KEY = "<Ihr-Virtual-Key>"
codex
```

## Prüfen

Ohne Codex prüft [scripts/pruefen.sh](../scripts/pruefen.sh) Schlüssel und Modelle. Die Responses-Schnittstelle prüfen Sie direkt:

```sh
curl -s https://gw.ai-ws.de/v1/responses \
  -H "Authorization: Bearer $FM_GATEWAY_KEY" -H "content-type: application/json" \
  -d '{"model":"claude-sonnet-5-5","input":"Antworte nur mit: ok","max_output_tokens":32}'
```
