#!/usr/bin/env bash
# Prüft das F&M KI-Gateway: Erreichbarkeit, Schlüssel, Modellliste und je Modell eine Antwort.
# Aufruf: FM_GATEWAY_KEY="<Virtual-Key>" ./scripts/pruefen.sh [modell ...]
set -u
BASE="${FM_GATEWAY_URL:-https://gw.ai-ws.de}"
MODELS=("$@")
[ ${#MODELS[@]} -eq 0 ] && MODELS=(claude-sonnet-5-5 claude-opus-5-5 claude-haiku-5-5)
ok=0; fail=0

echo "Gateway: $BASE"
code=$(curl -s -o /dev/null -m 15 -w '%{http_code}' "$BASE/health/liveliness")
if [ "$code" = "200" ]; then echo "[ok]   Erreichbar (Health 200)"; else echo "[FEHL] Health liefert $code"; exit 1; fi

if [ -z "${FM_GATEWAY_KEY:-}" ]; then echo "FM_GATEWAY_KEY ist nicht gesetzt, weitere Tests übersprungen."; exit 2; fi

code=$(curl -s -o /tmp/fm_models.$$ -m 20 -w '%{http_code}' "$BASE/v1/models" -H "Authorization: Bearer $FM_GATEWAY_KEY")
if [ "$code" = "200" ]; then
  echo "[ok]   Schlüssel gültig. Freigegebene Modelle:"
  grep -o '"id":"[^"]*"' /tmp/fm_models.$$ | cut -d'"' -f4 | sed 's/^/         /'
else
  echo "[FEHL] /v1/models liefert $code (Schlüssel ungültig?)"; rm -f /tmp/fm_models.$$; exit 1
fi
rm -f /tmp/fm_models.$$

for m in "${MODELS[@]}"; do
  body=$(curl -s -m 90 -w '\n%{http_code}' "$BASE/v1/messages" \
    -H "Authorization: Bearer $FM_GATEWAY_KEY" -H "content-type: application/json" \
    -H "anthropic-version: 2023-06-01" \
    -d "{\"model\":\"$m\",\"max_tokens\":32,\"messages\":[{\"role\":\"user\",\"content\":\"Antworte nur mit: ok\"}]}")
  code=$(printf '%s' "$body" | tail -n1)
  if [ "$code" = "200" ]; then echo "[ok]   $m antwortet über /v1/messages"; ok=$((ok+1))
  else echo "[FEHL] $m: HTTP $code"; fail=$((fail+1)); fi
done
echo "Ergebnis: $ok ok, $fail Fehler"
[ $fail -eq 0 ]
