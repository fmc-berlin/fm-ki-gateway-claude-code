# Direkte API-Aufrufe

Das Gateway bietet zwei Schnittstellen unter derselben Adresse und mit demselben Key.

## Anthropic-Format (`/v1/messages`)

Das nutzt Claude Code.

```sh
curl -s https://gw.ai-ws.de/v1/messages \
  -H "Authorization: Bearer $FM_GATEWAY_KEY" \
  -H "content-type: application/json" \
  -H "anthropic-version: 2023-06-01" \
  -d '{"model":"claude-sonnet-5-5","max_tokens":64,
       "messages":[{"role":"user","content":"Antworte nur mit: ok"}]}'
```

## OpenAI-Format (`/v1/chat/completions`)

Für Werkzeuge, die den OpenAI-Standard sprechen:

```sh
curl -s https://gw.ai-ws.de/v1/chat/completions \
  -H "Authorization: Bearer $FM_GATEWAY_KEY" \
  -H "content-type: application/json" \
  -d '{"model":"claude-sonnet-5-5","max_tokens":64,
       "messages":[{"role":"user","content":"Antworte nur mit: ok"}]}'
```

Bei OpenAI-kompatiblen Clients lautet die Base-URL hier `https://gw.ai-ws.de/v1`, bei Claude Code dagegen ohne `/v1`.

## Modelle auflisten

```sh
curl -s https://gw.ai-ws.de/v1/models -H "Authorization: Bearer $FM_GATEWAY_KEY"
```
