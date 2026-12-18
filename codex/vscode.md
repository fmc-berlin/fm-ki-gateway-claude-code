# Codex in VS Code

Die Codex-Erweiterung liest dieselbe `config.toml` wie die Kommandozeile. Sie müssen den Anbieter deshalb nur einmal einrichten.

1. Erweiterung „Codex“ von OpenAI im Marketplace installieren.
2. `~/.codex/config.toml` wie in der [Kommandozeilen-Anleitung](cli.md) anlegen. In der Erweiterung öffnen Sie sie über das Zahnrad, dann „Codex Settings“ und „Open config.toml“.
3. Die Variable `FM_GATEWAY_KEY` muss in dem Prozess gesetzt sein, der VS Code startet. Unter macOS reicht eine Variable in der Shell nicht, wenn VS Code über das Dock geöffnet wird. Starten Sie VS Code dann aus dem Terminal:
   ```sh
   export FM_GATEWAY_KEY="<Ihr-Virtual-Key>"
   code .
   ```
4. VS Code neu laden und in der Erweiterung eine Anfrage stellen.

## Gateway und ChatGPT-Konto nebeneinander

Mit einem eigenen `CODEX_HOME` (siehe [cli.md](cli.md)) trennen Sie beide Zugänge. Starten Sie VS Code für das Gateway so:

```sh
CODEX_HOME=$HOME/.codex-fm FM_GATEWAY_KEY="<Ihr-Virtual-Key>" code .
```

Zusammen mit einem VS-Code-Profil „Codex Gateway“ bleiben die Erweiterungseinstellungen ebenfalls getrennt.
