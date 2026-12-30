# Kommandozeile und Dauereinstellung

Claude Code liest dieselben Variablen wie die VS-Code-Erweiterung. Es gibt drei Wege.

## A. Umgebungsvariablen in der Shell

macOS und Linux (zsh oder bash):

```sh
export ANTHROPIC_BASE_URL="https://gw.ai-ws.de"
export ANTHROPIC_AUTH_TOKEN="<Ihr-Virtual-Key>"
export ANTHROPIC_MODEL="claude-sonnet-5-6"
export ANTHROPIC_DEFAULT_SONNET_MODEL="claude-sonnet-5-6"
export ANTHROPIC_DEFAULT_OPUS_MODEL="claude-opus-5-5"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="claude-haiku-5-5"
claude
```

Windows PowerShell:

```powershell
$env:ANTHROPIC_BASE_URL = "https://gw.ai-ws.de"
$env:ANTHROPIC_AUTH_TOKEN = "<Ihr-Virtual-Key>"
$env:ANTHROPIC_MODEL = "claude-sonnet-5-6"
claude
```

Mit den Variablen allein zeigt Claude Code beim Start die Modellkatalog-Meldung. Den Block `modelPicker` aus Weg B legen Sie dafür zusätzlich in die `settings.json`.

Eine fertige Vorlage liegt in [examples/gateway.env.example](examples/gateway.env.example). Laden Sie sie mit `source`, nachdem Sie eine Kopie ohne `.example` mit Ihrem Key angelegt haben. Die Datei `.env` steht in der `.gitignore` dieses Repositories.

## B. Benutzerdatei `~/.claude/settings.json`

Der Block `env` setzt die Variablen für jede Sitzung. Der Block `modelPicker` trägt die Gateway-Modelle in die Auswahl (`/model`) ein und sorgt dafür, dass Claude Code sie kennt. Vorlage: [examples/claude-settings.json](examples/claude-settings.json).

```json
{
  "env": {
    "ANTHROPIC_BASE_URL": "https://gw.ai-ws.de",
    "ANTHROPIC_AUTH_TOKEN": "DEIN-VIRTUAL-KEY",
    "ANTHROPIC_MODEL": "claude-sonnet-5-6",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "claude-sonnet-5-6",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "claude-opus-5-5",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "claude-haiku-5-5"
  },
  "modelPicker": {
    "options": [
      { "model": "claude-sonnet-5-6", "label": "Sonnet 5.6 (F&M Gateway)", "behavesAs": "claude-sonnet-4-6" },
      { "model": "claude-opus-5-5", "label": "Opus 5.5 (F&M Gateway)" },
      { "model": "claude-haiku-5-5", "label": "Haiku 5.5 (F&M Gateway)", "behavesAs": "claude-haiku-4-5" }
    ]
  }
}
```

Die Modelle in der Vorlage sind Beispiele. Tragen Sie nur IDs ein, die für Ihren Key freigegeben sind, siehe [Welche Modelle hat Ihr Key?](../README.md#welche-modelle-hat-ihr-key).

`behavesAs` sagt Claude Code, welchem bekannten Modell sich ein Gateway-Modell gleich verhält. Ohne diese Zuordnung zeigt Claude Code bei jedem Start die Meldung „isn't described by this version's model catalog“, siehe [Fehlerbehebung](fehlerbehebung.md). An das Gateway geht weiterhin die eingetragene Modell-ID.

Legen Sie den Key nur in die Benutzerdatei im Home-Verzeichnis. In `.claude/settings.json` eines Projekts würde er mit dem Repository weitergegeben.

## C. Je Projekt oder Aufruf ohne Dauereinstellung

Variablen vor den Befehl setzen:

```sh
ANTHROPIC_BASE_URL=https://gw.ai-ws.de ANTHROPIC_AUTH_TOKEN="$FM_GATEWAY_KEY" claude -p "Antworte nur mit: ok"
```

Das eignet sich für Skripte und CI. Der Key kommt dort aus dem Secret-Speicher des Systems.

## Zwischen Gateway und Abo wechseln

Gateway-Variablen haben Vorrang vor einem gespeicherten Login. Für eine Sitzung mit dem Abo entfernen Sie sie:

```sh
unset ANTHROPIC_BASE_URL ANTHROPIC_AUTH_TOKEN ANTHROPIC_MODEL
```

Bei Weg B löschen Sie die Blöcke `env` und `modelPicker` oder trennen die Dateien über die Umgebungsvariable `CLAUDE_CONFIG_DIR`, zum Beispiel:

```sh
alias claude-gw='CLAUDE_CONFIG_DIR=$HOME/.claude-gateway claude'
```

In `~/.claude-gateway/settings.json` steht dann die Gateway-Konfiguration einschließlich `modelPicker`, in `~/.claude` bleibt das Abo unberührt. Die Modellauswahl gilt sonst auch für ein Abo und würde dort die Auswahl ersetzen.

## Prüfen

In Claude Code `/status` ausführen. Base URL und Credential-Quelle müssen auf das Gateway zeigen. Ohne Claude Code prüft [scripts/pruefen.sh](../scripts/pruefen.sh) Schlüssel und Modelle.
