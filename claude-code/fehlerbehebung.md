# Fehlerbehebung

| Symptom | Ursache | Lösung |
| --- | --- | --- |
| `401`, „Der API-Schlüssel fehlt oder ist ungültig“ | Key fehlt, falsch kopiert oder abgelaufen | Key neu eintragen, auf Leerzeichen und Zeilenumbrüche achten, bei F&M einen neuen anfragen |
| `403` zu einem Modell | Der Key darf dieses Modell nicht nutzen | [Liste für Ihren Key](../README.md#welche-modelle-hat-ihr-key) abrufen, ein Modell daraus eintragen oder bei F&M die Freigabe anfragen |
| `404` oder `405` | Base-URL mit `/v1` am Ende oder Tippfehler | `https://gw.ai-ws.de` ohne `/v1` eintragen |
| `422`, „Nutzungsbudget aufgebraucht“ | Das Budget Ihres Keys oder Teams ist verbraucht | Bei F&M nach Budget fragen. Eine einzelne Claude-Code-Anfrage kann mehrere Cent kosten |
| `429` | Anfragelimit oder Monatsbudget erreicht | Kurz warten, sonst bei F&M nach dem Budget fragen |
| `400` bei jeder Anfrage an Gemini 4 Neon | Claude Code fordert eine Zwischenspeicherung an, die Neon nicht unterstützt | `DISABLE_PROMPT_CACHING` auf `1` setzen, siehe [Modelle](modelle.md#neon-und-astra-als-zusätzliche-auswahl) |
| `400` mit Hinweis auf einen Parameter | Das Modell unterstützt eine Funktion nicht (häufig bei Gemini) | Auf ein Claude-Modell wechseln |
| `5xx` oder Zeitüberschreitung | Störung beim Modellanbieter oder im Gateway | Nach einer Minute wiederholen, anhaltend an F&M melden |
| Claude Code verlangt einen Login | `disableLoginPrompt` fehlt oder die Variablen wurden nicht geladen | Fenster neu laden, `/status` prüfen |
| `/status` zeigt `api.anthropic.com` | Gateway-Variablen nicht aktiv | Einstellungen im richtigen Profil prüfen, VS Code neu laden |
| Im Abo-Profil erscheint ein Gateway-Modell | Alte Sitzung oder gemeinsame Claude-Einstellungen | Neue Unterhaltung, dann ein Claude-Modell mit `/model` wählen |
| `ERR_NETWORK` oder Zertifikatsfehler | Firmenproxy greift TLS ab | Zertifikat des Proxys über `NODE_EXTRA_CA_CERTS` hinterlegen |

## Meldung „isn't described by this version's model catalog“

Claude Code kennt die Gateway-ID `claude-sonnet-5-6` oder `claude-haiku-5-5` nicht in seinem Modellkatalog und warnt. Es rechnet dann mit einem Kontextfenster von 200k Token. Die Antworten sind davon nicht betroffen.

Abhilfe: den Block `modelPicker` mit `behavesAs` in die `settings.json` aufnehmen, siehe [Kommandozeile, Weg B](cli.md) und [VS Code](vscode.md). Danach erscheint die Meldung nicht mehr, und die Modelle stehen mit Namen in der Auswahl.

Andere Wege:

- Claude Code aktualisieren. Neuere Versionen kennen mehr Modelle.
- `CLAUDE_CODE_DISABLE_UNKNOWN_MODEL_WINDOW_ENFORCEMENT=1` setzen. Das kürzt die Meldung, entfernt sie aber nicht ganz.

## Schrittweise eingrenzen

1. `./scripts/pruefen.sh` ausführen. Läuft es durch, liegt das Problem in der Claude-Code-Konfiguration.
2. Schlägt der Schlüsseltest fehl, liegt es am Key. Das Gateway antwortet dann ohne Hinweis auf interne Details.
3. Ist die Gesundheitsprüfung nicht erreichbar, prüfen Sie Firewall und Proxy. Das Gateway braucht ausgehend nur HTTPS auf Port 443 zu `gw.ai-ws.de`.

## Mit Fehlernummer melden

Jede Fehlermeldung des Gateways enthält eine Fehlernummer in Klammern. Nennen Sie F&M diese Nummer, Uhrzeit und Modell. Den Key selbst schicken Sie nicht mit.
