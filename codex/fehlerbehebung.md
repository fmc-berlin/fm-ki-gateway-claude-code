# Fehlerbehebung Codex

| Meldung oder Verhalten | Ursache | Abhilfe |
| --- | --- | --- |
| 401 | Key falsch oder `FM_GATEWAY_KEY` nicht gesetzt | Variable im selben Terminal prüfen, Key bei F&M erfragen |
| 400, „Die Anfrage enthält ungültige Angaben“ | Codex sendet das Werkzeug Websuche mit, das für Claude-Modelle gesperrt ist | `web_search = "disabled"` in die `config.toml` eintragen |
| 404 bei `/responses` | `base_url` ohne `/v1` | `https://gw.ai-ws.de/v1` eintragen |
| 422, Nutzungsbudget aufgebraucht | Budget des Kunden-Zugangs verbraucht | Ansprechpartner bei F&M kontaktieren |
| Modell nicht gefunden oder nicht erlaubt | Modell für Ihren Key nicht freigegeben | Liste mit `scripts/pruefen.sh` abrufen |
| Codex fragt nach ChatGPT-Anmeldung | `model_provider` nicht gesetzt oder falsche Datei | `codex doctor` ausführen, Konfiguration prüfen |

Mit `codex doctor` prüft Codex Konfiguration, Anmeldung und Laufzeit.
