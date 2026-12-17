#!/bin/sh
# Cria o config.js do site publicado a partir das variáveis da aba "Ambiente" do Easypanel.
set -e
limpar() { printf '%s' "$1" | tr -d '"\\\r\n'; }
pixel=$(printf '%s' "${PIXEL_ID:-1913980406259027}" | tr -cd '0-9')
maximo=$(printf '%s' "${DESCONTO_MAXIMO:-30}" | tr -cd '0-9')
cat > "${SAIDA:-/usr/share/nginx/html/config.js}" <<FIM
window.FUNIL = {
  descontoMaximo: ${maximo:-30},
  destino: "$(limpar "$DESTINO")",
  pixelId: "$pixel",
  licenciado: { nome: "$(limpar "$LICENCIADO_NOME")", id: "$(limpar "$LICENCIADO_ID")" }
};
FIM
