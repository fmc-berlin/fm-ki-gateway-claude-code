# VS Code: Gateway- und Abo-Profil

Mit zwei VS-Code-Profilen behalten Sie beide Zugangswege gespeichert und wechseln mit einem Befehl. Das Profil **Claude Code Gateway** nutzt Ihren Virtual Key. Das Profil **Claude Abo** nutzt Ihr Claude-Login. Wer nur das Gateway braucht, legt nur das erste Profil an.

Der Gateway-Key hat Vorrang vor einem gespeicherten Claude-Login. Im Abo-Profil müssen die Gateway-Variablen deshalb leer sein.

## Voraussetzungen

- Visual Studio Code für Windows, macOS oder Linux
- Die Erweiterung **Claude Code** von **Anthropic**
- Ihr Virtual Key von F&M
- Für das Abo-Profil ein Claude-Abo, das Claude Code einschließt

## 1. Profil anlegen

1. Zahnrad unten links, **Profile** (englisch **Profiles**).
2. **Neues Profil** (**New Profile**), Name `Claude Code Gateway`.
3. Bei **Kopieren von** (**Copy from**) **Keine** (**None**) wählen, ebenso bei allen Inhalten, vor allem Einstellungen und Erweiterungen.
4. **Erstellen** und das Profil für das aktuelle Fenster aktivieren.

Ein leeres Profil übernimmt nichts aus `Default`. Beim Kopieren eines Profils kann `claudeCode.environmentVariables` verloren gehen. Das vermeiden Sie mit einem leeren Profil.

## 2. Erweiterung installieren

Erweiterungen öffnen (Windows und Linux `Strg+Shift+X`, macOS `⌘+Shift+X`), **Claude Code** von **Anthropic** suchen und für dieses Profil installieren.

## 3. Einstellungen eintragen

1. Befehlspalette öffnen (`Strg+Shift+P` bzw. `⌘+Shift+P`).
2. **Preferences: Open User Settings (JSON)** ausführen.
3. Den Inhalt durch [examples/vscode-settings.gateway.json](examples/vscode-settings.gateway.json) ersetzen und `DEIN-VIRTUAL-KEY` austauschen.
4. Speichern und **Developer: Reload Window** ausführen.

```json
{
  "claudeCode.preferredLocation": "panel",
  "claudeCode.disableLoginPrompt": true,
  "claudeCode.environmentVariables": [
    { "name": "ANTHROPIC_BASE_URL", "value": "https://gw.ai-ws.de" },
    { "name": "ANTHROPIC_AUTH_TOKEN", "value": "DEIN-VIRTUAL-KEY" },
    { "name": "ANTHROPIC_MODEL", "value": "claude-sonnet-5-6" },
    { "name": "ANTHROPIC_DEFAULT_SONNET_MODEL", "value": "claude-sonnet-5-6" },
    { "name": "ANTHROPIC_DEFAULT_OPUS_MODEL", "value": "claude-opus-5-5" },
    { "name": "ANTHROPIC_DEFAULT_HAIKU_MODEL", "value": "claude-haiku-5-5" }
  ]
}
```

Die Modelle in der Vorlage sind Beispiele. Tragen Sie nur IDs ein, die für Ihren Key freigegeben sind, siehe [Welche Modelle hat Ihr Key?](../README.md#welche-modelle-hat-ihr-key).

Darf Ihr Key auch Gemini 4 Neon oder GPT-6.3 Astra nutzen, können Sie die Auswahl erweitern, siehe [Modelle](modelle.md#neon-und-astra-als-zusätzliche-auswahl).

Hinweise:

- `ANTHROPIC_BASE_URL` hat kein `/v1`.
- `claudeCode.environmentVariables` gehört in die Benutzereinstellungen des Profils. Wählen Sie für diese Einstellung nicht **Apply Setting to all Profiles**.
- Der Key bleibt lokal. Legen Sie ihn nicht in `.vscode/settings.json` eines Projekts ab.

| Eintrag | Wirkung |
| --- | --- |
| `disableLoginPrompt` | Die Erweiterung verlangt keinen Claude-Login |
| `ANTHROPIC_BASE_URL` | Anfragen gehen an das F&M-Gateway |
| `ANTHROPIC_AUTH_TOKEN` | Ihr Virtual Key, als Bearer-Token gesendet |
| `ANTHROPIC_MODEL` | Standardmodell neuer Sitzungen |
| `ANTHROPIC_DEFAULT_*_MODEL` | Gateway-Modell hinter den Auswahlpunkten Sonnet, Opus und Haiku |

## 4. Modelle in Claude Code bekannt machen

Claude Code kennt die Gateway-Modell-IDs nicht und zeigt sonst bei jedem Start eine Warnung. Eine Datei `settings.json` mit dem Block `modelPicker` behebt das ([examples/claude-modelle.json](examples/claude-modelle.json)).

- **Nur Gateway:** den Inhalt in `~/.claude/settings.json` (Windows: `%USERPROFILE%\.claude\settings.json`) eintragen.
- **Gateway und Abo nebeneinander:** die Datei in ein eigenes Verzeichnis legen, zum Beispiel `~/.claude-gateway/settings.json`, und im Gateway-Profil eine weitere Variable ergänzen. Verwenden Sie dort den vollständigen Pfad:
  ```json
  { "name": "CLAUDE_CONFIG_DIR", "value": "/Users/<Name>/.claude-gateway" }
  ```
  Das Abo-Profil bleibt dann unberührt, weil `~/.claude` nicht verändert wird.

## 5. Prüfen

1. Neue Unterhaltung starten und `Antworte nur mit: ok` senden.
2. Mit `/status` die **Anthropic base URL** ansehen. Sie muss `https://gw.ai-ws.de` zeigen.
3. Mit `/model` Sonnet, Opus oder Haiku wählen und je eine Antwort abwarten.

## 6. Abo-Profil (optional)

Zweites leeres Profil `Claude Abo` anlegen, Erweiterung installieren und in den Benutzereinstellungen eintragen:

```json
{
  "claudeCode.preferredLocation": "panel",
  "claudeCode.disableLoginPrompt": false,
  "claudeCode.environmentVariables": []
}
```

Danach in Claude Code **Claude.ai Subscription** wählen und im Browser anmelden. Beginnen Sie nach dem Wechsel eine neue Unterhaltung, sonst kann noch ein Gateway-Modellname in der Auswahl stehen.

## 7. Zwischen den Profilen wechseln

Befehlspalette, **Profiles: Switch Profile**, Profil wählen, neue Unterhaltung beginnen. Falls noch die alte Verbindung erscheint, hilft **Developer: Reload Window**. VS Code merkt sich das Profil je Projekt. Prüfen Sie deshalb beim Öffnen eines Projekts, welches Profil aktiv ist.
